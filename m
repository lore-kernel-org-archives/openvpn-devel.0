Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3D52606A682
	for <openvpn-devel@archiver.kernel.org>; Sat,  5 Dec 2026 18:50:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=JW+QAog0;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=M4ocLOAP;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=BURv5rE0;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=fDh1Zzb4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Y8f7iy2G5LcCCMCPwWaRk5/WeARyQwjjI5muAaqtTwU=; b=JW+QAog04uw8RWkh3uP9I1lgtY
	JLTp9AgSKd0p6iiNXppX4LYqtyQYinjIQOpiFkzYtBO3SxKbrtmQpZm1lbHaJOuTA5m9DRvGSEFsd
	hSvNIRxSHd2iULCbx1pjDjnpUokhhfQeFpIXyfkxpQTTR/8rENwP5yiLqSCkPINtDRVw=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZuqN-0000000079x-1kPp;
	Sat, 05 Dec 2026 18:50:47 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xZuqL-0000000079g-40Vw
 for openvpn-devel@lists.sourceforge.net;
 Sat, 05 Dec 2026 18:50:45 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=nYKwSo6jrsSJZxztVWLkZrs+L1Rw1F/blteKCSj2tB4=; b=M4ocLOAPfRbzrRzPDq0kYLjOFr
 XINn+SYYpCiQA8JjOMFLo9eygpo2J3t4CyFDcpTfonIK8nESiRDHfQjkmolhdcMJS5u+2ZDl5ldCT
 nVNbyKKupOBvjlXr1SbKKDq5QNqUTFlkuLuD1CR3fKt+quafzvzq+aTqVoKtW9XKSl+0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=nYKwSo6jrsSJZxztVWLkZrs+L1Rw1F/blteKCSj2tB4=; b=BURv5rE07J+J84dYUrcEzYQdNK
 1VFhQI3aFnRxALXI4kKnUB07KkTtfh2KNTC4Eq0xIG3ERtzclGALr/gybY8XTsEAM/JjICIoHgb7Q
 HKnilEugAOIrFRj92ulAUFkRY4BOmGoUyyPFz241tXkPVP0koMyohr5kv22owmgRGVbE=;
Received: from mail-wr1-f52.google.com ([209.85.221.52])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZuq1-00000000383-2uDV for openvpn-devel@lists.sourceforge.net;
 Sat, 05 Dec 2026 18:50:28 +0000
Received: by mail-wr1-f52.google.com with SMTP id
 ffacd0b85a97d-498f5fa5103so1280140f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Sat, 05 Dec 2026 10:50:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796496619; x=1797101419; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=nYKwSo6jrsSJZxztVWLkZrs+L1Rw1F/blteKCSj2tB4=;
 b=fDh1Zzb4qKZqE+/DHqWM6yjuPYHuScffsHnkNtCfn0og73mZEYz4DRXN/S/5I9XaGt
 4/dnzfCF7+ZdGLHK06g6YA7X7tAJqnXxRsF+TV/5YPyTPWuGwodc3c4Us6xfxoAU00sF
 D7bEkubKL9//3S+KqSqnFRmEFVzy1ExD9V2VyANdfW16D2dTWUdTUVC5rhMry/GcebLF
 aGaM6q2TkUr3LJ0JHu7mNcXWml9ayhc6F3sJNIk5ZfQtQB9cU60DwMGS6vKD8WvWhy7c
 27SlMDuQdgY2ejkAHe18IbvMTwiP0LA2A9gCr6hhDcHIz8vB87DSHi1m/wWk0y80eNJf
 CXaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796496619; x=1797101419;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=nYKwSo6jrsSJZxztVWLkZrs+L1Rw1F/blteKCSj2tB4=;
 b=AKFi0fQ0/WZMHmxaIkal+rqi4vd/GI1MJcRWJBat2iEZqP2Sqh08t9QnHPqvF2KHjV
 FKIg99qqJ5+gaLUNABj8PFz69dFg1tgrRZexPVxuPgpXE/RfkYseGudqfNgz3Vy93EJj
 78JAIgwD2/sHgy2bkMAC/QDJv3hW2OszaTsuBG05Fl4bNzQV7yE0h4/uX8/tjRqsCmVl
 qL3FH6WYLdyitXzmaWnJrtKl9ycgoiMp5gyuokDkWmKTGuZYeIiqTRXN2QoE/AQarjqJ
 1ribfT+ZNK6G7up8EDCwFMVCkGQ+itAOV7EdNhR3lhwcjXotv9rpLnMHihRteKq/zcM1
 ZMkw==
X-Gm-Message-State: AB4q+uF9BlFGPUXsqW8HnFRMY4yhoCWMztjGaQpohCElDpD+O+bq/15+
 hIy6YrMtOq7O3ugZiKGznXyw9AVIS4TrYzF6wEaCsJ/My705P7n4oKLOpi5aIE30pARtucOEyRH
 fNTk1JDBaVf5SkDwqYgkr1FoztsswOwieDIBGW+L2MdRYHkQuOYMpVaiaTAf7wA5sEk+I0HMaVq
 qrydlDug==
X-Gm-Gg: AZFdTZcU4MmTmWprnOsQkarhhEs2ZMKGZf96Wsm6cTrWLnUaRbwzCR3/17rdYG1FczN
 A0kJY7vW36FHYHVC1VRCZXp6rXtwN2eaK/AyceKLP1TYN0BWEHhT4NzFot2BoKJoFlipspo800n
 lpNWAsw2qKT/xOHmYCzMRwKbtmCvaKLVggbkrj9hBFJWtB3mcjjuf8j3FUUxCqWgLbh177GWzzh
 7jo8sBo4+SpmlNDlXNlh6I88GnhiX15+CxObJzhXyBNue+UtI+77ymEiAuUnQj7hdWz3tkg+El8
 pgbM0ExzQZZBdfRfNwRhxoJQ7NIZ99Ri4LT9mHSgxkU/naNVKpCKvw6NU+z1dLf6rArb84ym77k
 5Bd36ZoUtMEPntwhPKRcT3UVKrkmgV1BnHITTPVhIQUO8NZyil+wXvguRwTVGFBt0f19re4UDP7
 wr6o4bJXkT5FukPVO+/TI8ENztI83cGzdYDPUojprX7ciYNdzz1/wrRD9fx/HZAV3ONHgMw28uk
 Kv7BDDp3QgxqMtbGD2o2VdaSW9gtyXqKg4c2nSwSL/qFAVJ9Nu/j1nG4r8+oVzSEf33xSDiG8cb
 7zIApjs8Z4WvQssPtBRYiR353MuPgi6q49pK69IxQK9KiTP6vcXXGdVSywNWxDxATDS+gJARZeN
 t37HeXGz29Y8cedurR1IzlX38cAqdaSitOLS3KMy0U0771//Rd0gmTzNM2QeRoPychJtLrD0eYC
 GA7VVaraiiCDhspQ==
X-Received: by 2002:a5d:42c8:0:b0:4b3:e605:1654 with SMTP id
 ffacd0b85a97d-4d1ead4fa73mr8701760f8f.52.1796496618598; 
 Sat, 05 Dec 2026 10:50:18 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d172e41e27sm11644732f8f.21.2026.12.05.10.50.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 10:50:17 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sat, 5 Dec 2026 18:50:16 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 9
X-Gerrit-Change-Id: I601454a511c9aac4f37d8629b1692266cdbd6885
X-Gerrit-Change-Number: 2154
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2154?usp=email>
X-Gerrit-Commit: b0a0b59073c0c2283cb13c422e1603f9602a2341
In-Reply-To: <gerrit.1794074511000.I601454a511c9aac4f37d8629b1692266cdbd6885@gerrit.openvpn.net>
References: <gerrit.1794074511000.I601454a511c9aac4f37d8629b1692266cdbd6885@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk0MDc0NTExMDAwLkk2MDE0NTRhNTExYzlhYWM0ZjM3ZDg2MjliMTY5MjI2NmNkYmQ2ODg1QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <a869fd4027a5cf582fa09f88fdae6f850facfdfc-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xZuq1-00000000383-2uDV
Subject: [Openvpn-devel] [M] Change in openvpn[master]: route: use the net_
 API for routes on FreeBSD and DragonFly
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
 openvpn-devel@lists.sourceforge.net, antonio@mandelbit.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============7075072375850211262=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7075072375850211262==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="GGOJHFybQPA="; charset=UTF-8

--GGOJHFybQPA=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#9) to the change originally cre=
ated by R=C4=83zvan Cojocaru=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2154?usp=3Demail )

The following approvals got outdated and were removed=
:
Code-Review+2 by Antonio Quartulli


Change subject: route: use the net_ =
API for routes on FreeBSD and DragonFly
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E

route: use the net_ API for routes on FreeBSD =
and DragonFly

Add and delete IPv4 and IPv6 routes through net_route_v4/v6_=
add/del()
on FreeBSD and DragonFly, as on Linux, instead of running route(8=
)
from route=2Ec=2E Build networking_freebsd=2Ec for DragonFly as well; -fi=
b
is only passed on FreeBSD, where --route-table is now supported=2E

A non=
-contiguous IPv4 netmask now gets an error instead of an invalid
prefix len=
gth=2E networking_freebsd=2Ec logs route commands at D_ROUTE, as
route=2Ec =
did=2E The shared error messages lose their "Linux" prefix=2E

Change-Id: I=
601454a511c9aac4f37d8629b1692266cdbd6885
Signed-off-by: Razvan Cojocaru <ra=
zvanc@mailbox=2Eorg>
Acked-by: Antonio Quartulli <antonio@mandelbit=2Ecom>
=
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2154
Message-Id: <20=
261203161057=2E11303-1-gert@greenie=2Emuc=2Ede>
URL: https://www=2Email-arc=
hive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42408=2Ehtml
Signed-o=
ff-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M doc/man-sections/vpn-ne=
twork-options=2Erst
M src/openvpn/networking=2Eh
M src/openvpn/networking_f=
reebsd=2Ec
M src/openvpn/options=2Ec
M src/openvpn/route=2Ec
5 files change=
d, 71 insertions(+), 136 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=
=2Enet:29418/openvpn refs/changes/54/2154/9

diff --git a/doc/man-sections/=
vpn-network-options=2Erst b/doc/man-sections/vpn-network-options=2Erst
inde=
x 960c6ad=2E=2Ef282982 100644
--- a/doc/man-sections/vpn-network-options=2E=
rst
+++ b/doc/man-sections/vpn-network-options=2Erst
@@ -399,7 +399,10 @@
 =
  table of the operating system, but with this option,
   a user defined ro=
uting table can be used instead=2E
 
-  (Supported on Linux only, on other =
platforms this is a no-op)=2E
+  On FreeBSD, the table id is the FIB number=
=2E Without this option, routes
+  go to the FIB OpenVPN runs in (see :code=
:`setfib(1)`)=2E
+
+  (Supported on Linux and FreeBSD only, on other platfo=
rms this is a no-op)=2E
 
 --route args
   Add route to routing table after=
 connection is established=2E Multiple
diff --git a/src/openvpn/networking=
=2Eh b/src/openvpn/networking=2Eh
index f42ef4b=2E=2E0cb5565 100644
--- a/s=
rc/openvpn/networking=2Eh
+++ b/src/openvpn/networking=2Eh
@@ -33,7 +33,7 @=
@
 #include "networking_sitnl=2Eh"
 #elif ENABLE_IPROUTE
 #include "network=
ing_iproute2=2Eh"
-#elif defined(TARGET_FREEBSD)
+#elif defined(TARGET_FREE=
BSD) || defined(TARGET_DRAGONFLY)
 typedef void *openvpn_net_ctx_t;
 typede=
f char openvpn_net_iface_t;
 #else  /* ifdef ENABLE_SITNL */
@@ -239,7 +239=
,8 @@
 
 #endif /* ENABLE_SITNL || ENABLE_IPROUTE */
 
-#if defined(ENABLE_=
SITNL) || defined(ENABLE_IPROUTE) || defined(TARGET_FREEBSD)
+#if defined(E=
NABLE_SITNL) || defined(ENABLE_IPROUTE) || defined(TARGET_FREEBSD) \
+    |=
| defined(TARGET_DRAGONFLY)
 /**
  * Add a route for an IPv4 address/networ=
k
  *
@@ -308,7 +309,7 @@
                      const struct in6_addr *gw, =
const openvpn_net_iface_t *iface, int table,
                      int metr=
ic);
 
-#endif /* ENABLE_SITNL || ENABLE_IPROUTE || TARGET_FREEBSD */
+#end=
if /* ENABLE_SITNL || ENABLE_IPROUTE || TARGET_FREEBSD || TARGET_DRAGONFLY =
*/
 
 #if defined(ENABLE_SITNL) || defined(ENABLE_IPROUTE)
 
diff --git a/s=
rc/openvpn/networking_freebsd=2Ec b/src/openvpn/networking_freebsd=2Ec
inde=
x abcc026=2E=2E1727bb5 100644
--- a/src/openvpn/networking_freebsd=2Ec
+++ =
b/src/openvpn/networking_freebsd=2Ec
@@ -6,7 +6,7 @@
 #include "run_command=
=2Eh"
 #include "networking=2Eh"
 
-#if defined(TARGET_FREEBSD)
+#if define=
d(TARGET_FREEBSD) || defined(TARGET_DRAGONFLY)
 
 static int
 net_route_v4(=
const char *op, const in_addr_t *dst, int prefixlen, const in_addr_t *gw,
@=
@ -33,14 +33,16 @@
     {
         argv_printf_cat(&argv, "-iface %s", ifac=
e);
     }
+#if defined(TARGET_FREEBSD) /* DragonFly has no multiple FIB su=
pport */
     /* without -fib, route(8) uses the FIB of the process */
    =
 if (table >=3D 0)
     {
         argv_printf_cat(&argv, "-fib %d", table)=
;
     }
+#endif
 
-    argv_msg(M_INFO, &argv);
-    bool status =3D openv=
pn_execve_check(&argv, NULL, 0, "ERROR: FreeBSD route command failed");
+  =
  argv_msg(D_ROUTE, &argv);
+    const bool status =3D openvpn_execve_check=
(&argv, NULL, 0, "ERROR: route command failed");
 
     argv_free(&argv);
 =

@@ -75,13 +77,15 @@
     {
         argv_printf_cat(&argv, "-iface %s", if=
ace);
     }
+#if defined(TARGET_FREEBSD) /* DragonFly has no multiple FIB =
support */
     if (table >=3D 0)
     {
         argv_printf_cat(&argv, "-=
fib %d", table);
     }
+#endif
 
-    argv_msg(M_INFO, &argv);
-    bool s=
tatus =3D openvpn_execve_check(&argv, NULL, 0, "ERROR: FreeBSD route comman=
d failed");
+    argv_msg(D_ROUTE, &argv);
+    const bool status =3D openv=
pn_execve_check(&argv, NULL, 0, "ERROR: route command failed");
 
     argv=
_free(&argv);
 
@@ -116,4 +120,4 @@
     return net_route_v6("delete", dst,=
 prefixlen, gw, iface, table, metric);
 }
 
-#endif /* if defined(TARGET_FR=
EEBSD) */
+#endif /* if defined(TARGET_FREEBSD) || defined(TARGET_DRAGONFLY=
) */
diff --git a/src/openvpn/options=2Ec b/src/openvpn/options=2Ec
index 1=
e0b4d8=2E=2E3491269 100644
--- a/src/openvpn/options=2Ec
+++ b/src/openvpn/=
options=2Ec
@@ -226,7 +226,7 @@
     "                    pass --ifconfig p=
arms by environment to scripts=2E\n"
     "--ifconfig-nowarn : Don't warn i=
f the --ifconfig option on this side of the\n"
     "                    co=
nnection doesn't match the remote side=2E\n"
-#ifdef TARGET_LINUX
+#if defi=
ned(TARGET_LINUX) || defined(TARGET_FREEBSD)
     "--route-table table_id :=
 Specify a custom routing table for use with --route(-ipv6)=2E\n"
     "   =
                        If not specified, the id of the default routing tab=
le will be used=2E\n"
 #endif
@@ -5301,8 +5301,8 @@
     }
     else if (st=
req(p[0], "route-table") && p[1] && !p[2])
     {
-#ifndef ENABLE_SITNL
-  =
      msg(M_WARN, "NOTE: --route-table is supported only on Linux when SITN=
L is built-in");
+#if !defined(ENABLE_SITNL) && !defined(TARGET_FREEBSD)
+ =
       msg(M_WARN, "NOTE: --route-table is supported only on FreeBSD, and o=
n Linux when SITNL is built-in");
 #endif
         VERIFY_PERMISSION(OPT_P_=
ROUTE_TABLE);
         if (!atoi_constrained(p[1], &options->route_default_=
table_id, p[0], 0, INT_MAX,
diff --git a/src/openvpn/route=2Ec b/src/openvp=
n/route=2Ec
index 0a1e65f=2E=2E5f192fb 100644
--- a/src/openvpn/route=2Ec
+=
++ b/src/openvpn/route=2Ec
@@ -103,6 +103,11 @@
 #define RTA_SUCCESS 1 /* r=
oute addition succeeded */
 #define RTA_EEXIST  2 /* route not added as it =
already exists */
 
+/* Platforms that add and delete routes through the ne=
t_ API (networking=2Eh) */
+#if defined(TARGET_LINUX) || defined(TARGET_FRE=
EBSD) || defined(TARGET_DRAGONFLY)
+#define ROUTE_NET_API
+#endif
+
 #ifnde=
f TARGET_ANDROID
 static bool
 add_bypass_address(struct route_bypass *rb, =
const in_addr_t a)
@@ -1433,7 +1438,7 @@
 
 /* Return true if the "on-link"=
 form of the route should be used=2E  This is when the gateway for
  * a ro=
ute is specified as an interface rather than an address=2E */
-#if defined(=
TARGET_LINUX) || defined(_WIN32) || defined(TARGET_DARWIN)
+#if defined(ROU=
TE_NET_API) || defined(_WIN32) || defined(TARGET_DARWIN)
 static inline boo=
l
 is_on_link(const struct route_ipv4 *r, const unsigned int flags,
       =
     const struct route_gateway_info *rgi)
@@ -1459,7 +1464,7 @@
     struc=
t argv argv =3D argv_new();
     struct gc_arena gc =3D gc_new();
 
-#if !d=
efined(TARGET_LINUX)
+#if !defined(ROUTE_NET_API)
     const char *network =
=3D print_in_addr_t(r->network, 0, &gc);
 #if !defined(TARGET_AIX)
     con=
st char *netmask =3D print_in_addr_t(r->netmask, 0, &gc);
@@ -1468,7 +1473,=
7 @@
 #endif
 
 
-#if defined(TARGET_LINUX)
+#if defined(ROUTE_NET_API)
   =
  const char *iface =3D NULL;
     int metric =3D -1;
 
@@ -1482,20 +1487,2=
9 @@
         metric =3D r->metric;
     }
 
-
-    status =3D RTA_SUCCESS;=

-    int ret =3D net_route_v4_add(ctx, &r->network, netmask_to_netbits2(r-=
>netmask), &r->gateway,
-                               iface, r->table_id,=
 metric);
-    if (ret =3D=3D -EEXIST)
+    const int netbits =3D netmask_t=
o_netbits2(r->netmask);
+    if (netbits < 0)
     {
-        msg(D_ROUTE, =
"NOTE: Linux route add command failed because route exists");
-        stat=
us =3D RTA_EEXIST;
-    }
-    else if (ret < 0)
-    {
-        msg(M_WARN=
, "ERROR: Linux route add command failed");
+        msg(M_WARN, "ERROR: ca=
nnot add route with non-contiguous netmask %s",
+            print_in_addr_=
t(r->netmask, 0, &gc));
         status =3D RTA_ERROR;
     }
+    else
+  =
  {
+        status =3D RTA_SUCCESS;
+        const int ret =3D net_route_v=
4_add(ctx, &r->network, netbits, &r->gateway, iface,
+                     =
                    r->table_id, metric);
+        if (ret =3D=3D -EEXIST)
=
+        {
+            msg(D_ROUTE, "NOTE: route add command failed becaus=
e route exists");
+            status =3D RTA_EEXIST;
+        }
+        e=
lse if (ret < 0)
+        {
+            msg(M_WARN, "ERROR: route add comm=
and failed");
+            status =3D RTA_ERROR;
+        }
+    }
 
 #elif=
 defined(TARGET_ANDROID)
     char out[128];
@@ -1597,44 +1611,6 @@
     bo=
ol ret =3D openvpn_execve_check(&argv, es, 0, "ERROR: Solaris route add com=
mand failed");
     status =3D ret ? RTA_SUCCESS : RTA_ERROR;
 
-#elif defi=
ned(TARGET_FREEBSD)
-
-    argv_printf(&argv, "%s add", ROUTE_PATH);
-
-#if=
 0
-    if (r->flags & RT_METRIC_DEFINED)
-    {
-        argv_printf_cat(&=
argv, "-rtt %d", r->metric);
-    }
-#endif
-
-    argv_printf_cat(&argv, "=
-net %s %s %s", network, gateway, netmask);
-
-    /* FIXME -- add on-link =
support for FreeBSD */
-
-    argv_msg(D_ROUTE, &argv);
-    bool ret =3D o=
penvpn_execve_check(&argv, es, 0, "ERROR: FreeBSD route add command failed"=
);
-    status =3D ret ? RTA_SUCCESS : RTA_ERROR;
-
-#elif defined(TARGET_D=
RAGONFLY)
-
-    argv_printf(&argv, "%s add", ROUTE_PATH);
-
-#if 0
-    if=
 (r->flags & RT_METRIC_DEFINED)
-    {
-        argv_printf_cat(&argv, "-rt=
t %d", r->metric);
-    }
-#endif
-
-    argv_printf_cat(&argv, "-net %s %s=
 %s", network, gateway, netmask);
-
-    /* FIXME -- add on-link support fo=
r Dragonfly */
-
-    argv_msg(D_ROUTE, &argv);
-    bool ret =3D openvpn_e=
xecve_check(&argv, es, 0, "ERROR: DragonFly route add command failed");
-  =
  status =3D ret ? RTA_SUCCESS : RTA_ERROR;
-
 #elif defined(TARGET_DARWIN)=

 
     argv_printf(&argv, "%s add", ROUTE_PATH);
@@ -1700,10 +1676,10 @@
 =
    bool ret =3D openvpn_execve_check(&argv, es, 0, "ERROR: Haiku inet rout=
e add command failed");
     status =3D ret ? RTA_SUCCESS : RTA_ERROR;
 
-#=
else  /* if defined(TARGET_LINUX) */
+#else  /* if defined(ROUTE_NET_API) *=
/
     msg(M_FATAL,
         "Sorry, but I don't know how to do 'route' com=
mands on this operating system=2E  Try putting your routes in a --route-up =
script");
-#endif /* if defined(TARGET_LINUX) */
+#endif /* if defined(ROUT=
E_NET_API) */
 
     if (status =3D=3D RTA_SUCCESS)
     {
@@ -1777,8 +1753=
,7 @@
     const char *network =3D print_in6_addr(r6->network, 0, &gc);
   =
  const char *gateway =3D print_in6_addr(r6->gateway, 0, &gc);
 
-#if defin=
ed(TARGET_DARWIN) || defined(TARGET_FREEBSD) || defined(TARGET_DRAGONFLY) \=

-    || defined(TARGET_OPENBSD) || defined(TARGET_NETBSD)
+#if defined(TAR=
GET_DARWIN) || defined(TARGET_OPENBSD) || defined(TARGET_NETBSD)
 
     /* =
the BSD platforms cannot specify gateway and interface independently,
     =
 * but for link-local destinations, we MUST specify the interface, so
@@ -1=
830,7 +1805,7 @@
         goto done;
     }
 
-#if defined(TARGET_LINUX)
+#=
if defined(ROUTE_NET_API)
     int metric =3D -1;
     if ((r6->flags & RT_=
METRIC_DEFINED) && (r6->metric > 0))
     {
@@ -1842,12 +1817,12 @@
       =
                         device, r6->table_id, metric);
     if (ret =3D=3D=
 -EEXIST)
     {
-        msg(D_ROUTE, "NOTE: Linux route add command faile=
d because route exists");
+        msg(D_ROUTE, "NOTE: route add command fa=
iled because route exists");
         status =3D RTA_EEXIST;
     }
     el=
se if (ret < 0)
     {
-        msg(M_WARN, "ERROR: Linux route add command=
 failed");
+        msg(M_WARN, "ERROR: route add command failed");
       =
  status =3D RTA_ERROR;
     }
 
@@ -1893,23 +1868,6 @@
     bool ret =3D o=
penvpn_execve_check(&argv, es, 0, "ERROR: Solaris route add -inet6 command =
failed");
     status =3D ret ? RTA_SUCCESS : RTA_ERROR;
 
-#elif defined(T=
ARGET_FREEBSD) || defined(TARGET_DRAGONFLY)
-
-    argv_printf(&argv, "%s a=
dd -inet6 %s/%d", ROUTE_PATH, network, r6->netbits);
-
-    if (gateway_nee=
ded)
-    {
-        argv_printf_cat(&argv, "%s", gateway);
-    }
-    els=
e
-    {
-        argv_printf_cat(&argv, "-iface %s", device);
-    }
-
-  =
  argv_msg(D_ROUTE, &argv);
-    bool ret =3D openvpn_execve_check(&argv, e=
s, 0, "ERROR: *BSD route add -inet6 command failed");
-    status =3D ret ?=
 RTA_SUCCESS : RTA_ERROR;
-
 #elif defined(TARGET_DARWIN)
 
     argv_print=
f(&argv, "%s add -inet6 %s -prefixlen %d", ROUTE_PATH, network, r6->netbits=
);
@@ -1960,10 +1918,10 @@
     bool ret =3D openvpn_execve_check(&argv, es=
, 0, "ERROR: Haiku inet6 route add command failed");
     status =3D ret ? =
RTA_SUCCESS : RTA_ERROR;
 
-#else  /* if defined(TARGET_LINUX) */
+#else  /=
* if defined(ROUTE_NET_API) */
     msg(M_FATAL,
         "Sorry, but I don=
't know how to do 'route ipv6' commands on this operating system=2E  Try pu=
tting your routes in a --route-up script");
-#endif /* if defined(TARGET_LI=
NUX) */
+#endif /* if defined(ROUTE_NET_API) */
 
 done:
     if (status =
=3D=3D RTA_SUCCESS)
@@ -1986,13 +1944,13 @@
 delete_route(struct route_ipv4=
 *r, const struct tuntap *tt, unsigned int flags,
              const struc=
t route_gateway_info *rgi, const struct env_set *es, openvpn_net_ctx_t *ctx=
)
 {
-#if !defined(TARGET_LINUX)
+#if !defined(ROUTE_NET_API)
     const ch=
ar *network;
 #if !defined(TARGET_AIX)
     const char *netmask;
 #endif
  =
   const char *gateway;
-#else /* if !defined(TARGET_LINUX) */
+#else /* if=
 !defined(ROUTE_NET_API) */
     int metric;
 #endif
 
@@ -2004,7 +1962,7 @=
@
     struct gc_arena gc =3D gc_new();
     struct argv argv =3D argv_new(=
);
 
-#if !defined(TARGET_LINUX)
+#if !defined(ROUTE_NET_API)
     network =
=3D print_in_addr_t(r->network, 0, &gc);
 #if !defined(TARGET_AIX)
     net=
mask =3D print_in_addr_t(r->netmask, 0, &gc);
@@ -2013,7 +1971,7 @@
 #endif=

 
 
-#if defined(TARGET_LINUX)
+#if defined(ROUTE_NET_API)
     metric =3D=
 -1;
     if (r->flags & RT_METRIC_DEFINED)
     {
@@ -2024,7 +1982,7 @@
  =
                        r->table_id, metric)
         < 0)
     {
-        =
msg(M_WARN, "ERROR: Linux route delete command failed");
+        msg(M_WAR=
N, "ERROR: route delete command failed");
     }
 #elif defined(_WIN32)
 
@=
@ -2074,20 +2032,6 @@
     argv_msg(D_ROUTE, &argv);
     openvpn_execve_ch=
eck(&argv, es, 0, "ERROR: Solaris route delete command failed");
 
-#elif d=
efined(TARGET_FREEBSD)
-
-    argv_printf(&argv, "%s delete -net %s %s %s",=
 ROUTE_PATH, network, gateway, netmask);
-
-    argv_msg(D_ROUTE, &argv);
-=
    openvpn_execve_check(&argv, es, 0, "ERROR: FreeBSD route delete command=
 failed");
-
-#elif defined(TARGET_DRAGONFLY)
-
-    argv_printf(&argv, "%s=
 delete -net %s %s %s", ROUTE_PATH, network, gateway, netmask);
-
-    argv=
_msg(D_ROUTE, &argv);
-    openvpn_execve_check(&argv, es, 0, "ERROR: Drago=
nFly route delete command failed");
-
 #elif defined(TARGET_DARWIN)
 
     =
if (is_on_link(r, flags, rgi))
@@ -2135,10 +2079,10 @@
     argv_msg(D_ROUT=
E, &argv);
     openvpn_execve_check(&argv, es, 0, "ERROR: Haiku inet route=
 delete command failed");
 
-#else  /* if defined(TARGET_LINUX) */
+#else  =
/* if defined(ROUTE_NET_API) */
     msg(M_FATAL,
         "Sorry, but I do=
n't know how to do 'route' commands on this operating system=2E  Try puttin=
g your routes in a --route-up script");
-#endif /* if defined(TARGET_LINUX)=
 */
+#endif /* if defined(ROUTE_NET_API) */
 
     r->flags &=3D ~RT_ADDED;=

     argv_free(&argv);
@@ -2159,7 +2103,7 @@
     }
 
 #if !defined(_WIN32=
)
-#if !defined(TARGET_LINUX)
+#if !defined(ROUTE_NET_API)
     const char =
*gateway;
 #endif
 #if !defined(TARGET_SOLARIS)
@@ -2186,12 +2130,11 @@
   =
  struct argv argv =3D argv_new();
 
     network =3D print_in6_addr(r6->ne=
twork, 0, &gc);
-#if !defined(TARGET_LINUX) && !defined(_WIN32)
+#if !defin=
ed(ROUTE_NET_API) && !defined(_WIN32)
     gateway =3D print_in6_addr(r6->g=
ateway, 0, &gc);
 #endif
 
-#if defined(TARGET_DARWIN) || defined(TARGET_FR=
EEBSD) || defined(TARGET_DRAGONFLY) \
-    || defined(TARGET_OPENBSD) || de=
fined(TARGET_NETBSD)
+#if defined(TARGET_DARWIN) || defined(TARGET_OPENBSD)=
 || defined(TARGET_NETBSD)
 
     /* the BSD platforms cannot specify gatew=
ay and interface independently,
      * but for link-local destinations, we=
 MUST specify the interface, so
@@ -2209,7 +2152,7 @@
 
     msg(D_ROUTE, "=
delete_route_ipv6(%s/%u)", network, r6->netbits);
 
-#if defined(TARGET_LIN=
UX)
+#if defined(ROUTE_NET_API)
     int metric =3D -1;
     if ((r6->flags=
 & RT_METRIC_DEFINED) && (r6->metric > 0))
     {
@@ -2220,7 +2163,7 @@
   =
                       device, r6->table_id, metric)
         < 0)
     {
-=
        msg(M_WARN, "ERROR: Linux route v6 delete command failed");
+      =
  msg(M_WARN, "ERROR: route v6 delete command failed");
     }
 
 #elif def=
ined(_WIN32)
@@ -2242,22 +2185,6 @@
     argv_msg(D_ROUTE, &argv);
     ope=
nvpn_execve_check(&argv, es, 0, "ERROR: Solaris route delete -inet6 command=
 failed");
 
-#elif defined(TARGET_FREEBSD) || defined(TARGET_DRAGONFLY)
-
=
-    argv_printf(&argv, "%s delete -inet6 %s/%d", ROUTE_PATH, network, r6->=
netbits);
-
-    if (gateway_needed)
-    {
-        argv_printf_cat(&argv,=
 "%s", gateway);
-    }
-    else
-    {
-        argv_printf_cat(&argv, "-=
iface %s", device);
-    }
-
-    argv_msg(D_ROUTE, &argv);
-    openvpn_ex=
ecve_check(&argv, es, 0, "ERROR: *BSD route delete -inet6 command failed");=

-
 #elif defined(TARGET_DARWIN)
 
     argv_printf(&argv, "%s delete -inet=
6 %s -prefixlen %d", ROUTE_PATH, network, r6->netbits);
@@ -2310,10 +2237,1=
0 @@
     argv_msg(D_ROUTE, &argv);
     openvpn_execve_check(&argv, es, 0,=
 "ERROR: Haiku inet6 route delete command failed");
 
-#else  /* if defined=
(TARGET_LINUX) */
+#else  /* if defined(ROUTE_NET_API) */
     msg(M_FATAL,=

         "Sorry, but I don't know how to do 'route ipv6' commands on this =
operating system=2E  Try putting your routes in a --route-down script");
-#=
endif /* if defined(TARGET_LINUX) */
+#endif /* if defined(ROUTE_NET_API) *=
/
 
     argv_free(&argv);
     gc_free(&gc);

-- 
To view, visit https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/2154?usp=3Demail
To unsubscribe, or for h=
elp writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=
=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Project: openvpn
Gerrit-Br=
anch: master
Gerrit-Change-Id: I601454a511c9aac4f37d8629b1692266cdbd6885
Ge=
rrit-Change-Number: 2154
Gerrit-PatchSet: 9
Gerrit-Owner: R=C4=83zvan Cojoc=
aru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: Antonio Quartulli <antonio@man=
delbit=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Ge=
rrit-Reviewer: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-CC: openvpn-de=
vel <openvpn-devel@lists=2Esourceforge=2Enet>

--GGOJHFybQPA=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #9</strong> to the change originally created by R=C4=
=83zvan Cojocaru=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/2154?usp=3Demail">View Change</a></p><p>The following approvals got ou=
tdated and were removed:
Code-Review+2 by Antonio Quartulli</p><pre class=
=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-wra=
p;">route: use the net_ API for routes on FreeBSD and DragonFly<br><br>Add =
and delete IPv4 and IPv6 routes through net_route_v4/v6_add/del()<br>on Fre=
eBSD and DragonFly, as on Linux, instead of running route(8)<br>from route=
=2Ec=2E Build networking_freebsd=2Ec for DragonFly as well; -fib<br>is only=
 passed on FreeBSD, where --route-table is now supported=2E<br><br>A non-co=
ntiguous IPv4 netmask now gets an error instead of an invalid<br>prefix len=
gth=2E networking_freebsd=2Ec logs route commands at D_ROUTE, as<br>route=
=2Ec did=2E The shared error messages lose their &quot;Linux&quot; prefix=
=2E<br><br>Change-Id: I601454a511c9aac4f37d8629b1692266cdbd6885<br>Signed-o=
ff-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>Acked-by: Antonio Q=
uartulli &lt;antonio@mandelbit=2Ecom&gt;<br>Gerrit URL: https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/2154<br>Message-Id: &lt;20261203161057=2E11303-1-ge=
rt@greenie=2Emuc=2Ede&gt;<br>URL: https://www=2Email-archive=2Ecom/openvpn-=
devel@lists=2Esourceforge=2Enet/msg42408=2Ehtml<br>Signed-off-by: Gert Doer=
ing &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M doc/man-sections/vpn-networ=
k-options=2Erst<br>M src/openvpn/networking=2Eh<br>M src/openvpn/networking=
_freebsd=2Ec<br>M src/openvpn/options=2Ec<br>M src/openvpn/route=2Ec<br>5 f=
iles changed, 71 insertions(+), 136 deletions(-)<br><br></pre><pre class=3D=
"blocks" style=3D"font-family: monospace,monospace; white-space: pre-wrap;"=
>git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/54/2154/9=
</pre><pre style=3D"font-family: monospace,monospace; white-space: pre-wrap=
;"><span>diff --git a/doc/man-sections/vpn-network-options=2Erst b/doc/man-=
sections/vpn-network-options=2Erst</span><br><span>index 960c6ad=2E=2Ef2829=
82 100644</span><br><span>--- a/doc/man-sections/vpn-network-options=2Erst<=
/span><br><span>+++ b/doc/man-sections/vpn-network-options=2Erst</span><br>=
<span>@@ -399,7 +399,10 @@</span><br><span>   table of the operating system=
, but with this option,</span><br><span>   a user defined routing table can=
 be used instead=2E</span><br><span> </span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-  (Supported on Linux only, on other platforms this is a no=
-op)=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  On FreeBSD=
, the table id is the FIB number=2E Without this option, routes</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+  go to the FIB OpenVPN runs in=
 (see :code:`setfib(1)`)=2E</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  (Supporte=
d on Linux and FreeBSD only, on other platforms this is a no-op)=2E</span><=
br><span> </span><br><span> --route args</span><br><span>   Add route to ro=
uting table after connection is established=2E Multiple</span><br><span>dif=
f --git a/src/openvpn/networking=2Eh b/src/openvpn/networking=2Eh</span><br=
><span>index f42ef4b=2E=2E0cb5565 100644</span><br><span>--- a/src/openvpn/=
networking=2Eh</span><br><span>+++ b/src/openvpn/networking=2Eh</span><br><=
span>@@ -33,7 +33,7 @@</span><br><span> #include &quot;networking_sitnl=2Eh=
&quot;</span><br><span> #elif ENABLE_IPROUTE</span><br><span> #include &quo=
t;networking_iproute2=2Eh&quot;</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-#elif defined(TARGET_FREEBSD)</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+#elif defined(TARGET_FREEBSD) || defined(TARGET_DRAGONF=
LY)</span><br><span> typedef void *openvpn_net_ctx_t;</span><br><span> type=
def char openvpn_net_iface_t;</span><br><span> #else  /* ifdef ENABLE_SITNL=
 */</span><br><span>@@ -239,7 +239,8 @@</span><br><span> </span><br><span> =
#endif /* ENABLE_SITNL || ENABLE_IPROUTE */</span><br><span> </span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-#if defined(ENABLE_SITNL) || define=
d(ENABLE_IPROUTE) || defined(TARGET_FREEBSD)</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+#if defined(ENABLE_SITNL) || defined(ENABLE_IPROUT=
E) || defined(TARGET_FREEBSD) \</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    || defined(TARGET_DRAGONFLY)</span><br><span> /**</span><br=
><span>  * Add a route for an IPv4 address/network</span><br><span>  *</spa=
n><br><span>@@ -308,7 +309,7 @@</span><br><span>                      const=
 struct in6_addr *gw, const openvpn_net_iface_t *iface, int table,</span><b=
r><span>                      int metric);</span><br><span> </span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-#endif /* ENABLE_SITNL || ENABLE_IPR=
OUTE || TARGET_FREEBSD */</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+#endif /* ENABLE_SITNL || ENABLE_IPROUTE || TARGET_FREEBSD || TARGET_=
DRAGONFLY */</span><br><span> </span><br><span> #if defined(ENABLE_SITNL) |=
| defined(ENABLE_IPROUTE)</span><br><span> </span><br><span>diff --git a/sr=
c/openvpn/networking_freebsd=2Ec b/src/openvpn/networking_freebsd=2Ec</span=
><br><span>index abcc026=2E=2E1727bb5 100644</span><br><span>--- a/src/open=
vpn/networking_freebsd=2Ec</span><br><span>+++ b/src/openvpn/networking_fre=
ebsd=2Ec</span><br><span>@@ -6,7 +6,7 @@</span><br><span> #include &quot;ru=
n_command=2Eh&quot;</span><br><span> #include &quot;networking=2Eh&quot;</s=
pan><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-#if de=
fined(TARGET_FREEBSD)</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+#if defined(TARGET_FREEBSD) || defined(TARGET_DRAGONFLY)</span><br><span>=
 </span><br><span> static int</span><br><span> net_route_v4(const char *op,=
 const in_addr_t *dst, int prefixlen, const in_addr_t *gw,</span><br><span>=
@@ -33,14 +33,16 @@</span><br><span>     {</span><br><span>         argv_pr=
intf_cat(&amp;argv, &quot;-iface %s&quot;, iface);</span><br><span>     }</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+#if defined(TARGET_FR=
EEBSD) /* DragonFly has no multiple FIB support */</span><br><span>     /* =
without -fib, route(8) uses the FIB of the process */</span><br><span>     =
if (table &gt;=3D 0)</span><br><span>     {</span><br><span>         argv_p=
rintf_cat(&amp;argv, &quot;-fib %d&quot;, table);</span><br><span>     }</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span=
> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-    argv_msg(M_INFO=
, &amp;argv);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    bool=
 status =3D openvpn_execve_check(&amp;argv, NULL, 0, &quot;ERROR: FreeBSD r=
oute command failed&quot;);</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    argv_msg(D_ROUTE, &amp;argv);</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    const bool status =3D openvpn_execve_check(&amp;a=
rgv, NULL, 0, &quot;ERROR: route command failed&quot;);</span><br><span> </=
span><br><span>     argv_free(&amp;argv);</span><br><span> </span><br><span=
>@@ -75,13 +77,15 @@</span><br><span>     {</span><br><span>         argv_p=
rintf_cat(&amp;argv, &quot;-iface %s&quot;, iface);</span><br><span>     }<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+#if defined(TARGET_F=
REEBSD) /* DragonFly has no multiple FIB support */</span><br><span>     if=
 (table &gt;=3D 0)</span><br><span>     {</span><br><span>         argv_pri=
ntf_cat(&amp;argv, &quot;-fib %d&quot;, table);</span><br><span>     }</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span> =
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    argv_msg(M_INFO, =
&amp;argv);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    bool s=
tatus =3D openvpn_execve_check(&amp;argv, NULL, 0, &quot;ERROR: FreeBSD rou=
te command failed&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    argv_msg(D_ROUTE, &amp;argv);</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    const bool status =3D openvpn_execve_check(&amp;arg=
v, NULL, 0, &quot;ERROR: route command failed&quot;);</span><br><span> </sp=
an><br><span>     argv_free(&amp;argv);</span><br><span> </span><br><span>@=
@ -116,4 +120,4 @@</span><br><span>     return net_route_v6(&quot;delete&qu=
ot;, dst, prefixlen, gw, iface, table, metric);</span><br><span> }</span><b=
r><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-#endif /* if=
 defined(TARGET_FREEBSD) */</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+#endif /* if defined(TARGET_FREEBSD) || defined(TARGET_DRAGONFLY) *=
/</span><br><span>diff --git a/src/openvpn/options=2Ec b/src/openvpn/option=
s=2Ec</span><br><span>index 1e0b4d8=2E=2E3491269 100644</span><br><span>---=
 a/src/openvpn/options=2Ec</span><br><span>+++ b/src/openvpn/options=2Ec</s=
pan><br><span>@@ -226,7 +226,7 @@</span><br><span>     &quot;              =
      pass --ifconfig parms by environment to scripts=2E\n&quot;</span><br>=
<span>     &quot;--ifconfig-nowarn : Don&#39;t warn if the --ifconfig optio=
n on this side of the\n&quot;</span><br><span>     &quot;                  =
  connection doesn&#39;t match the remote side=2E\n&quot;</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-#ifdef TARGET_LINUX</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+#if defined(TARGET_LINUX) || defined(TA=
RGET_FREEBSD)</span><br><span>     &quot;--route-table table_id : Specify a=
 custom routing table for use with --route(-ipv6)=2E\n&quot;</span><br><spa=
n>     &quot;                           If not specified, the id of the def=
ault routing table will be used=2E\n&quot;</span><br><span> #endif</span><b=
r><span>@@ -5301,8 +5301,8 @@</span><br><span>     }</span><br><span>     e=
lse if (streq(p[0], &quot;route-table&quot;) &amp;&amp; p[1] &amp;&amp; !p[=
2])</span><br><span>     {</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-#ifndef ENABLE_SITNL</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-        msg(M_WARN, &quot;NOTE: --route-table is supported only on Linu=
x when SITNL is built-in&quot;);</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+#if !defined(ENABLE_SITNL) &amp;&amp; !defined(TARGET_FREEBSD)=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        msg(M_WARN,=
 &quot;NOTE: --route-table is supported only on FreeBSD, and on Linux when =
SITNL is built-in&quot;);</span><br><span> #endif</span><br><span>         =
VERIFY_PERMISSION(OPT_P_ROUTE_TABLE);</span><br><span>         if (!atoi_co=
nstrained(p[1], &amp;options-&gt;route_default_table_id, p[0], 0, INT_MAX,<=
/span><br><span>diff --git a/src/openvpn/route=2Ec b/src/openvpn/route=2Ec<=
/span><br><span>index 0a1e65f=2E=2E5f192fb 100644</span><br><span>--- a/src=
/openvpn/route=2Ec</span><br><span>+++ b/src/openvpn/route=2Ec</span><br><s=
pan>@@ -103,6 +103,11 @@</span><br><span> #define RTA_SUCCESS 1 /* route ad=
dition succeeded */</span><br><span> #define RTA_EEXIST  2 /* route not add=
ed as it already exists */</span><br><span> </span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+/* Platforms that add and delete routes through th=
e net_ API (networking=2Eh) */</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+#if defined(TARGET_LINUX) || defined(TARGET_FREEBSD) || defined(=
TARGET_DRAGONFLY)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#d=
efine ROUTE_NET_API</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
#endif</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><s=
pan> #ifndef TARGET_ANDROID</span><br><span> static bool</span><br><span> a=
dd_bypass_address(struct route_bypass *rb, const in_addr_t a)</span><br><sp=
an>@@ -1433,7 +1438,7 @@</span><br><span> </span><br><span> /* Return true =
if the &quot;on-link&quot; form of the route should be used=2E  This is whe=
n the gateway for</span><br><span>  * a route is specified as an interface =
rather than an address=2E */</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-#if defined(TARGET_LINUX) || defined(_WIN32) || defined(TARGET_DARWI=
N)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#if defined(ROUTE=
_NET_API) || defined(_WIN32) || defined(TARGET_DARWIN)</span><br><span> sta=
tic inline bool</span><br><span> is_on_link(const struct route_ipv4 *r, con=
st unsigned int flags,</span><br><span>            const struct route_gatew=
ay_info *rgi)</span><br><span>@@ -1459,7 +1464,7 @@</span><br><span>     st=
ruct argv argv =3D argv_new();</span><br><span>     struct gc_arena gc =3D =
gc_new();</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-#if !defined(TARGET_LINUX)</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+#if !defined(ROUTE_NET_API)</span><br><span>     const char *n=
etwork =3D print_in_addr_t(r-&gt;network, 0, &amp;gc);</span><br><span> #if=
 !defined(TARGET_AIX)</span><br><span>     const char *netmask =3D print_in=
_addr_t(r-&gt;netmask, 0, &amp;gc);</span><br><span>@@ -1468,7 +1473,7 @@</=
span><br><span> #endif</span><br><span> </span><br><span> </span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-#if defined(TARGET_LINUX)</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+#if defined(ROUTE_NET_API)</span=
><br><span>     const char *iface =3D NULL;</span><br><span>     int metric=
 =3D -1;</span><br><span> </span><br><span>@@ -1482,20 +1487,29 @@</span><b=
r><span>         metric =3D r-&gt;metric;</span><br><span>     }</span><br>=
<span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-    status =3D RTA_SUCCESS;</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-    int ret =3D net_route_v4_=
add(ctx, &amp;r-&gt;network, netmask_to_netbits2(r-&gt;netmask), &amp;r-&gt=
;gateway,</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            =
                   iface, r-&gt;table_id, metric);</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-    if (ret =3D=3D -EEXIST)</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    const int netbits =3D netmask_to_n=
etbits2(r-&gt;netmask);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    if (netbits &lt; 0)</span><br><span>     {</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-        msg(D_ROUTE, &quot;NOTE: Linux route a=
dd command failed because route exists&quot;);</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-        status =3D RTA_EEXIST;</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-    }</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-    else if (ret &lt; 0)</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-    {</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-        msg(M_WARN, &quot;ERROR: Linux route add command failed&quot;)=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        msg(M_WARN=
, &quot;ERROR: cannot add route with non-contiguous netmask %s&quot;,</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+            print_in_addr=
_t(r-&gt;netmask, 0, &amp;gc));</span><br><span>         status =3D RTA_ERR=
OR;</span><br><span>     }</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    else</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        status =3D=
 RTA_SUCCESS;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  const int ret =3D net_route_v4_add(ctx, &amp;r-&gt;network, netbits, &amp=
;r-&gt;gateway, iface,</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+                                         r-&gt;table_id, metric);</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+        if (ret =3D=3D -EE=
XIST)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+            msg(D_ROUTE,=
 &quot;NOTE: route add command failed because route exists&quot;);</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+            status =3D RTA_E=
EXIST;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        else if (ret &l=
t; 0)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+            msg(M_WARN, =
&quot;ERROR: route add command failed&quot;);</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+            status =3D RTA_ERROR;</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    }</span><br><span> </span><br><span> #eli=
f defined(TARGET_ANDROID)</span><br><span>     char out[128];</span><br><sp=
an>@@ -1597,44 +1611,6 @@</span><br><span>     bool ret =3D openvpn_execve_=
check(&amp;argv, es, 0, &quot;ERROR: Solaris route add command failed&quot;=
);</span><br><span>     status =3D ret ? RTA_SUCCESS : RTA_ERROR;</span><br=
><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-#elif defined=
(TARGET_FREEBSD)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-    argv_printf(&amp;argv,=
 &quot;%s add&quot;, ROUTE_PATH);</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#if 0</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-    if (r-&gt;flags &amp;=
 RT_METRIC_DEFINED)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
  {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        argv_print=
f_cat(&amp;argv, &quot;-rtt %d&quot;, r-&gt;metric);</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    }</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-#endif</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    argv_printf_cat(=
&amp;argv, &quot;-net %s %s %s&quot;, network, gateway, netmask);</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-    /* FIXME -- add on-link support for FreeBSD */</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    argv_msg(D_ROUTE, &amp;argv);</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-    bool ret =3D openvpn_execve=
_check(&amp;argv, es, 0, &quot;ERROR: FreeBSD route add command failed&quot=
;);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    status =3D ret=
 ? RTA_SUCCESS : RTA_ERROR;</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#elif defined(T=
ARGET_DRAGONFLY)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-    argv_printf(&amp;argv,=
 &quot;%s add&quot;, ROUTE_PATH);</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#if 0</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-    if (r-&gt;flags &amp;=
 RT_METRIC_DEFINED)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
  {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        argv_print=
f_cat(&amp;argv, &quot;-rtt %d&quot;, r-&gt;metric);</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    }</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-#endif</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    argv_printf_cat(=
&amp;argv, &quot;-net %s %s %s&quot;, network, gateway, netmask);</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-    /* FIXME -- add on-link support for Dragonfly */=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-    argv_msg(D_ROUTE, &amp;argv);</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-    bool ret =3D openvpn_execv=
e_check(&amp;argv, es, 0, &quot;ERROR: DragonFly route add command failed&q=
uot;);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    status =3D =
ret ? RTA_SUCCESS : RTA_ERROR;</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-</span><br><span> #elif defined(TARGET_DARWIN)</span><br><span> </=
span><br><span>     argv_printf(&amp;argv, &quot;%s add&quot;, ROUTE_PATH);=
</span><br><span>@@ -1700,10 +1676,10 @@</span><br><span>     bool ret =3D =
openvpn_execve_check(&amp;argv, es, 0, &quot;ERROR: Haiku inet route add co=
mmand failed&quot;);</span><br><span>     status =3D ret ? RTA_SUCCESS : RT=
A_ERROR;</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-#else  /* if defined(TARGET_LINUX) */</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+#else  /* if defined(ROUTE_NET_API) */</span><br><sp=
an>     msg(M_FATAL,</span><br><span>         &quot;Sorry, but I don&#39;t =
know how to do &#39;route&#39; commands on this operating system=2E  Try pu=
tting your routes in a --route-up script&quot;);</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-#endif /* if defined(TARGET_LINUX) */</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+#endif /* if defined(ROUTE_NET=
_API) */</span><br><span> </span><br><span>     if (status =3D=3D RTA_SUCCE=
SS)</span><br><span>     {</span><br><span>@@ -1777,8 +1753,7 @@</span><br>=
<span>     const char *network =3D print_in6_addr(r6-&gt;network, 0, &amp;g=
c);</span><br><span>     const char *gateway =3D print_in6_addr(r6-&gt;gate=
way, 0, &amp;gc);</span><br><span> </span><br><span style=3D"color: hsl(0, =
100%, 40%);">-#if defined(TARGET_DARWIN) || defined(TARGET_FREEBSD) || defi=
ned(TARGET_DRAGONFLY) \</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-    || defined(TARGET_OPENBSD) || defined(TARGET_NETBSD)</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+#if defined(TARGET_DARWIN) || define=
d(TARGET_OPENBSD) || defined(TARGET_NETBSD)</span><br><span> </span><br><sp=
an>     /* the BSD platforms cannot specify gateway and interface independe=
ntly,</span><br><span>      * but for link-local destinations, we MUST spec=
ify the interface, so</span><br><span>@@ -1830,7 +1805,7 @@</span><br><span=
>         goto done;</span><br><span>     }</span><br><span> </span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-#if defined(TARGET_LINUX)</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+#if defined(ROUTE_NET_API)</s=
pan><br><span>     int metric =3D -1;</span><br><span>     if ((r6-&gt;flag=
s &amp; RT_METRIC_DEFINED) &amp;&amp; (r6-&gt;metric &gt; 0))</span><br><sp=
an>     {</span><br><span>@@ -1842,12 +1817,12 @@</span><br><span>         =
                       device, r6-&gt;table_id, metric);</span><br><span>  =
   if (ret =3D=3D -EEXIST)</span><br><span>     {</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-        msg(D_ROUTE, &quot;NOTE: Linux route ad=
d command failed because route exists&quot;);</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+        msg(D_ROUTE, &quot;NOTE: route add comman=
d failed because route exists&quot;);</span><br><span>         status =3D R=
TA_EEXIST;</span><br><span>     }</span><br><span>     else if (ret &lt; 0)=
</span><br><span>     {</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-        msg(M_WARN, &quot;ERROR: Linux route add command failed&quot;);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        msg(M_WARN, &=
quot;ERROR: route add command failed&quot;);</span><br><span>         statu=
s =3D RTA_ERROR;</span><br><span>     }</span><br><span> </span><br><span>@=
@ -1893,23 +1868,6 @@</span><br><span>     bool ret =3D openvpn_execve_chec=
k(&amp;argv, es, 0, &quot;ERROR: Solaris route add -inet6 command failed&qu=
ot;);</span><br><span>     status =3D ret ? RTA_SUCCESS : RTA_ERROR;</span>=
<br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-#elif defi=
ned(TARGET_FREEBSD) || defined(TARGET_DRAGONFLY)</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-    argv_printf(&amp;argv, &quot;%s add -inet6 %s/%d&quot;, ROUTE_PAT=
H, network, r6-&gt;netbits);</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    if (gatewa=
y_needed)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    {</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-        argv_printf_cat(&amp=
;argv, &quot;%s&quot;, gateway);</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-    }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    e=
lse</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    {</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-        argv_printf_cat(&amp;argv,=
 &quot;-iface %s&quot;, device);</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-    }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-    argv_msg(D_ROUTE, &amp=
;argv);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    bool ret =
=3D openvpn_execve_check(&amp;argv, es, 0, &quot;ERROR: *BSD route add -ine=
t6 command failed&quot;);</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-    status =3D ret ? RTA_SUCCESS : RTA_ERROR;</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-</span><br><span> #elif defined(TARGET_DARWIN)<=
/span><br><span> </span><br><span>     argv_printf(&amp;argv, &quot;%s add =
-inet6 %s -prefixlen %d&quot;, ROUTE_PATH, network, r6-&gt;netbits);</span>=
<br><span>@@ -1960,10 +1918,10 @@</span><br><span>     bool ret =3D openvpn=
_execve_check(&amp;argv, es, 0, &quot;ERROR: Haiku inet6 route add command =
failed&quot;);</span><br><span>     status =3D ret ? RTA_SUCCESS : RTA_ERRO=
R;</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-#=
else  /* if defined(TARGET_LINUX) */</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+#else  /* if defined(ROUTE_NET_API) */</span><br><span>   =
  msg(M_FATAL,</span><br><span>         &quot;Sorry, but I don&#39;t know h=
ow to do &#39;route ipv6&#39; commands on this operating system=2E  Try put=
ting your routes in a --route-up script&quot;);</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-#endif /* if defined(TARGET_LINUX) */</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+#endif /* if defined(ROUTE_NET_=
API) */</span><br><span> </span><br><span> done:</span><br><span>     if (s=
tatus =3D=3D RTA_SUCCESS)</span><br><span>@@ -1986,13 +1944,13 @@</span><br=
><span> delete_route(struct route_ipv4 *r, const struct tuntap *tt, unsigne=
d int flags,</span><br><span>              const struct route_gateway_info =
*rgi, const struct env_set *es, openvpn_net_ctx_t *ctx)</span><br><span> {<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-#if !defined(TARGET_LI=
NUX)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#if !defined(RO=
UTE_NET_API)</span><br><span>     const char *network;</span><br><span> #if=
 !defined(TARGET_AIX)</span><br><span>     const char *netmask;</span><br><=
span> #endif</span><br><span>     const char *gateway;</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-#else /* if !defined(TARGET_LINUX) */</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+#else /* if !defined(ROU=
TE_NET_API) */</span><br><span>     int metric;</span><br><span> #endif</sp=
an><br><span> </span><br><span>@@ -2004,7 +1962,7 @@</span><br><span>     s=
truct gc_arena gc =3D gc_new();</span><br><span>     struct argv argv =3D a=
rgv_new();</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-#if !defined(TARGET_LINUX)</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+#if !defined(ROUTE_NET_API)</span><br><span>     network =3D =
print_in_addr_t(r-&gt;network, 0, &amp;gc);</span><br><span> #if !defined(T=
ARGET_AIX)</span><br><span>     netmask =3D print_in_addr_t(r-&gt;netmask, =
0, &amp;gc);</span><br><span>@@ -2013,7 +1971,7 @@</span><br><span> #endif<=
/span><br><span> </span><br><span> </span><br><span style=3D"color: hsl(0, =
100%, 40%);">-#if defined(TARGET_LINUX)</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+#if defined(ROUTE_NET_API)</span><br><span>     metric =
=3D -1;</span><br><span>     if (r-&gt;flags &amp; RT_METRIC_DEFINED)</span=
><br><span>     {</span><br><span>@@ -2024,7 +1982,7 @@</span><br><span>   =
                       r-&gt;table_id, metric)</span><br><span>         &lt=
; 0)</span><br><span>     {</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-        msg(M_WARN, &quot;ERROR: Linux route delete command failed&qu=
ot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        msg(M_=
WARN, &quot;ERROR: route delete command failed&quot;);</span><br><span>    =
 }</span><br><span> #elif defined(_WIN32)</span><br><span> </span><br><span=
>@@ -2074,20 +2032,6 @@</span><br><span>     argv_msg(D_ROUTE, &amp;argv);<=
/span><br><span>     openvpn_execve_check(&amp;argv, es, 0, &quot;ERROR: So=
laris route delete command failed&quot;);</span><br><span> </span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-#elif defined(TARGET_FREEBSD)</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-    argv_printf(&amp;argv, &quot;%s delete -net %s=
 %s %s&quot;, ROUTE_PATH, network, gateway, netmask);</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-    argv_msg(D_ROUTE, &amp;argv);</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-    openvpn_execve_check(&amp;argv, es, 0, &quot;ERR=
OR: FreeBSD route delete command failed&quot;);</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-#elif defined(TARGET_DRAGONFLY)</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    ar=
gv_printf(&amp;argv, &quot;%s delete -net %s %s %s&quot;, ROUTE_PATH, netwo=
rk, gateway, netmask);</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    argv_msg(D_ROUTE=
, &amp;argv);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    open=
vpn_execve_check(&amp;argv, es, 0, &quot;ERROR: DragonFly route delete comm=
and failed&quot;);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</s=
pan><br><span> #elif defined(TARGET_DARWIN)</span><br><span> </span><br><sp=
an>     if (is_on_link(r, flags, rgi))</span><br><span>@@ -2135,10 +2079,10=
 @@</span><br><span>     argv_msg(D_ROUTE, &amp;argv);</span><br><span>    =
 openvpn_execve_check(&amp;argv, es, 0, &quot;ERROR: Haiku inet route delet=
e command failed&quot;);</span><br><span> </span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-#else  /* if defined(TARGET_LINUX) */</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+#else  /* if defined(ROUTE_NET_API) =
*/</span><br><span>     msg(M_FATAL,</span><br><span>         &quot;Sorry, =
but I don&#39;t know how to do &#39;route&#39; commands on this operating s=
ystem=2E  Try putting your routes in a --route-up script&quot;);</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-#endif /* if defined(TARGET_LINU=
X) */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif /* if d=
efined(ROUTE_NET_API) */</span><br><span> </span><br><span>     r-&gt;flags=
 &amp;=3D ~RT_ADDED;</span><br><span>     argv_free(&amp;argv);</span><br><=
span>@@ -2159,7 +2103,7 @@</span><br><span>     }</span><br><span> </span><=
br><span> #if !defined(_WIN32)</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-#if !defined(TARGET_LINUX)</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+#if !defined(ROUTE_NET_API)</span><br><span>     const char=
 *gateway;</span><br><span> #endif</span><br><span> #if !defined(TARGET_SOL=
ARIS)</span><br><span>@@ -2186,12 +2130,11 @@</span><br><span>     struct a=
rgv argv =3D argv_new();</span><br><span> </span><br><span>     network =3D=
 print_in6_addr(r6-&gt;network, 0, &amp;gc);</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-#if !defined(TARGET_LINUX) &amp;&amp; !defined(_WIN3=
2)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#if !defined(ROUT=
E_NET_API) &amp;&amp; !defined(_WIN32)</span><br><span>     gateway =3D pri=
nt_in6_addr(r6-&gt;gateway, 0, &amp;gc);</span><br><span> #endif</span><br>=
<span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-#if defined(TA=
RGET_DARWIN) || defined(TARGET_FREEBSD) || defined(TARGET_DRAGONFLY) \</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-    || defined(TARGET_OPEN=
BSD) || defined(TARGET_NETBSD)</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+#if defined(TARGET_DARWIN) || defined(TARGET_OPENBSD) || defined=
(TARGET_NETBSD)</span><br><span> </span><br><span>     /* the BSD platforms=
 cannot specify gateway and interface independently,</span><br><span>      =
* but for link-local destinations, we MUST specify the interface, so</span>=
<br><span>@@ -2209,7 +2152,7 @@</span><br><span> </span><br><span>     msg(=
D_ROUTE, &quot;delete_route_ipv6(%s/%u)&quot;, network, r6-&gt;netbits);</s=
pan><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-#if de=
fined(TARGET_LINUX)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
#if defined(ROUTE_NET_API)</span><br><span>     int metric =3D -1;</span><b=
r><span>     if ((r6-&gt;flags &amp; RT_METRIC_DEFINED) &amp;&amp; (r6-&gt;=
metric &gt; 0))</span><br><span>     {</span><br><span>@@ -2220,7 +2163,7 @=
@</span><br><span>                          device, r6-&gt;table_id, metric=
)</span><br><span>         &lt; 0)</span><br><span>     {</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-        msg(M_WARN, &quot;ERROR: Linux =
route v6 delete command failed&quot;);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+        msg(M_WARN, &quot;ERROR: route v6 delete command=
 failed&quot;);</span><br><span>     }</span><br><span> </span><br><span> #=
elif defined(_WIN32)</span><br><span>@@ -2242,22 +2185,6 @@</span><br><span=
>     argv_msg(D_ROUTE, &amp;argv);</span><br><span>     openvpn_execve_che=
ck(&amp;argv, es, 0, &quot;ERROR: Solaris route delete -inet6 command faile=
d&quot;);</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-#elif defined(TARGET_FREEBSD) || defined(TARGET_DRAGONFLY)</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-    argv_printf(&amp;argv, &quot;%s delete -inet6 %s/=
%d&quot;, ROUTE_PATH, network, r6-&gt;netbits);</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-    if (gateway_needed)</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-    {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        a=
rgv_printf_cat(&amp;argv, &quot;%s&quot;, gateway);</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    }</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-    else</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-    {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        argv_=
printf_cat(&amp;argv, &quot;-iface %s&quot;, device);</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    }</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    a=
rgv_msg(D_ROUTE, &amp;argv);</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-    openvpn_execve_check(&amp;argv, es, 0, &quot;ERROR: *BSD route d=
elete -inet6 command failed&quot;);</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-</span><br><span> #elif defined(TARGET_DARWIN)</span><br><spa=
n> </span><br><span>     argv_printf(&amp;argv, &quot;%s delete -inet6 %s -=
prefixlen %d&quot;, ROUTE_PATH, network, r6-&gt;netbits);</span><br><span>@=
@ -2310,10 +2237,10 @@</span><br><span>     argv_msg(D_ROUTE, &amp;argv);</=
span><br><span>     openvpn_execve_check(&amp;argv, es, 0, &quot;ERROR: Hai=
ku inet6 route delete command failed&quot;);</span><br><span> </span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-#else  /* if defined(TARGET_LINUX)=
 */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#else  /* if def=
ined(ROUTE_NET_API) */</span><br><span>     msg(M_FATAL,</span><br><span>  =
       &quot;Sorry, but I don&#39;t know how to do &#39;route ipv6&#39; com=
mands on this operating system=2E  Try putting your routes in a --route-dow=
n script&quot;);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#endi=
f /* if defined(TARGET_LINUX) */</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+#endif /* if defined(ROUTE_NET_API) */</span><br><span> </span=
><br><span>     argv_free(&amp;argv);</span><br><span>     gc_free(&amp;gc)=
;</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2En=
et/c/openvpn/+/2154?usp=3Demail">change 2154</a>=2E To unsubscribe, or for =
help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/=
settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://=
schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"h=
ttp://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerri=
t=2Eopenvpn=2Enet/c/openvpn/+/2154?usp=3Demail"/><meta itemprop=3D"name" co=
ntent=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Me=
ssageType: newpatchset </div>
<div style=3D"display:none"> Gerrit-Project: =
openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<d=
iv style=3D"display:none"> Gerrit-Change-Id: I601454a511c9aac4f37d8629b1692=
266cdbd6885 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2154 =
</div>
<div style=3D"display:none"> Gerrit-PatchSet: 9 </div>
<div style=3D=
"display:none"> Gerrit-Owner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eor=
g&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Antonio Quartull=
i &lt;antonio@mandelbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerri=
t-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div sty=
le=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt;gert@greenie=2Emuc=
=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;=
openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>

</body></html>
--GGOJHFybQPA=--


--===============7075072375850211262==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7075072375850211262==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7075072375850211262==--

