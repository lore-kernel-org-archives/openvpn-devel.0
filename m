Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C31FD606A683
	for <openvpn-devel@archiver.kernel.org>; Sat,  5 Dec 2026 18:50:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=aKeMY3p0;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=QHAoap6f;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Sj6eQH66;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=KTyJE8+5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=t1kMieoqGzDTQJqbrV+lvJOqwCtWCTexwV7Nix0uMAY=; b=aKeMY3p0YBMAM7B0q5KbcQCiEl
	3qF9DrMd4A+tCmtgBnke3gWOmRWk3slXvNqQxoEIoHUDLIEbDm95Bj+4y051bU27UVkV160JPN+0F
	/Bxg6cMWFsWIvSYalyijTDEqBB0nQQHGA5RRPIyHSVM+NHUTss4ECKrkJinfuYp9w9Ls=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZuqN-000000003Ag-23jL;
	Sat, 05 Dec 2026 18:50:47 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xZuqL-000000003AR-40x1
 for openvpn-devel@lists.sourceforge.net;
 Sat, 05 Dec 2026 18:50:45 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=VrPlD+YaPD2aP2urs90h9aAanlGLqjgsl6ThAz4IfS4=; b=QHAoap6fy7nTvuwXPDkMqHqkQp
 TDAKuEjh8G14HdxKL466u9XG6Bzt3sNPTIbkwq6T05s6Ku1XEsNhFRzL1aWb97/WF2/ToO88hY1eq
 LExIJ+jo0ySzYS5Fz2mu2gX96LnTuFL4DVTD36jMT0GXwTGHyjQuI4q2T7z1KtVR+p+U=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=VrPlD+YaPD2aP2urs90h9aAanlGLqjgsl6ThAz4IfS4=; b=Sj6eQH6690vO/X6NZXwp8KiSQq
 e5bXwnevwaChDLjGvZjmhxgsQ0KQU9Iq2N8ZKzHs+ypAQoQfnHyrM7IZJJFBWHxlcan4K0p1/NvSw
 49NwFFWxAiw+M5KtEcvs3nfCfv7I5bfEj1SXzILLnwSxEMkWA8TJ+m+s6rPC6hPK3SpQ=;
Received: from mail-wm1-f47.google.com ([209.85.128.47])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZuq2-00000000384-40t8 for openvpn-devel@lists.sourceforge.net;
 Sat, 05 Dec 2026 18:50:29 +0000
Received: by mail-wm1-f47.google.com with SMTP id
 5b1f17b1804b1-4a1fbd52ab6so14205295e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Sat, 05 Dec 2026 10:50:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796496620; x=1797101420; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=VrPlD+YaPD2aP2urs90h9aAanlGLqjgsl6ThAz4IfS4=;
 b=KTyJE8+5L5mGjk0ZPnsa6S1rJ1MJuMqxWNtXGHo03c84vW4eZC4VJUhFO9gIZNRSjQ
 1AmouwmvF00uyurcrTj68xccT0fvqcsq34ED89R9veMR1cn85Z8jisXjLcTydIQsvClS
 51Pmueq3q6pWgzq1UrNpL519YtwmcJX1Dv+rmhpiqh1TWFqbveRBpTUyww5jJfCOuOaq
 bP07sZLVEpj1htWrvQ21uZ0Rd+9jFAWkNqERaI6cFuRb7R1JuZ1uF7RreLEmLRH6rfYD
 c7X9zC4VZ7D3tvBU0fxQIsB2fDSrO/NP9O0FcyPR5N9x19xPPnBwPeZPj6BMtip86Gok
 o9vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796496620; x=1797101420;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=VrPlD+YaPD2aP2urs90h9aAanlGLqjgsl6ThAz4IfS4=;
 b=VKPvjW7KIUjtkU0ElI/SFRhMEBWRe44B98/Di3QoCbltJNyo17ochBzKknTrG1z5Fo
 83k0uFdeqyx5XSA45MQV7/t3AxFCTuHB13SUBalIaSLquruOzplyCEr2rfINbc7Hhk4E
 chjsuh8QH0BKMI0qu+tsJfZdJUqUyrdsv3mmIu5/4EH6cGLE1A68Zmz/hz4oToP7abFY
 Tr7lWfXVxCY2vHiuzlGNsLG3mdc3B99a15lZrS0DKjfeQJRGxo5x4b0Al+C8gJXHr2Km
 /kEdVf8aUr6or09Pf8TNKJ6X+f5tpibklEzYMHhcg1Svf8EfuIXkIUFKzP1LmOlgLmaq
 nLRw==
X-Forwarded-Encrypted: i=1;
 AL+hErF+cUifJRcV/w3C5v12gHMbmXb73boNLDXPA7EnFL4jCNr0KCP4eIo0WHTWOIzwrn12ZlGNh/j1lMjFHR2M@lists.sourceforge.net
X-Gm-Message-State: APuU4Z/QMG9MSVs8qkoUj/x0W0qRYUARUiuzlcsM4WoHqbwZ4YGT/Mmj
 oo64l25srd8EysGJX+7Tr4GGO9j1dGE9fUH2ucLQryooLScAn5g4dmvQFJOnc3v7k3JTLtnSErP
 6phjrGrm7g9oxUxrKcEm7cMQNpI6hACFQudtWHkHUhNCr9AFSzXFqT8mO4+qPXUHEw0GX
X-Gm-Gg: AZFdTZcPyLlmf0d3XQ1rM/zaIw6r/ZsbR+OGt1bTmhhNZ0EjqwJrgiKOxQkP+R9k1jN
 4U4gO9qVjpDFC/DZTYiis7UTcSrYx24uib0F2k0StTShBYDyRnjlxLbqehUR7NKQPABcoHx5Ah8
 9Zd2Od9zwVSyFHQjPVzUNLcyO5UGncgZHceaWcSL/ad45DcW4w2c+gHmaxltnw2mJHhE1/MM3UP
 958YeaJXgoXoMP64XyYLvKn+GZUCXAwdRhnLSW5Q/IOs3ukCuNk/PnC3bQV5hxHWNb6PRlwxWl0
 vAltFVyJf71wD4d7YVuzhFmBM0X82r+N4pX5DDWInUwbTIniOvi79o+sQTl3E48iWLKaJPpN2Xz
 E5jgFmAapwtVeZINQLtUoApeLH2h6z6AsLYZ3o94zXsOM5D0/RW8tki8idy+cMqrEW5+FRS5WhW
 30cSXSrVEMJ1rdPkm2+MzY8O6F79EqGy+1j+4y2tB71HaCJhFqYB1/fWVQ+z5Hyz56C4U4bjIpI
 9WteFb8u2zYafml/T8bioAl7u2iYE3lX3Sfam0X8GZ5nB443NCbSefv8sWk0/VtUBub1hq/s7Yq
 h0piJLpHd+u9fciyUo0OAt+FsCPKFh/2Pk++lHIHGcaLTcO658zKcgu+QjqsjmWao7RxVJ8BVSF
 McLsy+tv4RC1C7ux3S5s9yjjyd9hObJmaoydjCcLikKXpG+A416spruiPp6z53g3qA3/xQdZx8P
 rzC+Xmgimnor16MA==
X-Received: by 2002:a05:600c:a49:b0:4bb:8508:7fb3 with SMTP id
 5b1f17b1804b1-4bbeb8bf498mr111139565e9.11.1796496620024; 
 Sat, 05 Dec 2026 10:50:20 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d16e0b0c00sm10023118f8f.5.2026.12.05.10.50.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 10:50:19 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sat, 5 Dec 2026 18:50:19 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 9
X-Gerrit-Change-Id: I601454a511c9aac4f37d8629b1692266cdbd6885
X-Gerrit-Change-Number: 2154
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2154?usp=email>
X-Gerrit-Commit: b0a0b59073c0c2283cb13c422e1603f9602a2341
In-Reply-To: <gerrit.1794074511000.I601454a511c9aac4f37d8629b1692266cdbd6885@gerrit.openvpn.net>
References: <gerrit.1794074511000.I601454a511c9aac4f37d8629b1692266cdbd6885@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk0MDc0NTExMDAwLkk2MDE0NTRhNTExYzlhYWM0ZjM3ZDg2MjliMTY5MjI2NmNkYmQ2ODg1QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <a869fd4027a5cf582fa09f88fdae6f850facfdfc-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xZuq2-00000000384-40t8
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
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============4664111959511436836=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4664111959511436836==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="/wOMJekpLsk="; charset=UTF-8

--/wOMJekpLsk=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2154?usp=3Demail )

Change subject: route: use the net_ API for=
 routes on FreeBSD and DragonFly
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E

route: use the net_ API for routes on FreeBSD and Drago=
nFly

Add and delete IPv4 and IPv6 routes through net_route_v4/v6_add/del()=

on FreeBSD and DragonFly, as on Linux, instead of running route(8)
from ro=
ute=2Ec=2E Build networking_freebsd=2Ec for DragonFly as well; -fib
is only=
 passed on FreeBSD, where --route-table is now supported=2E

A non-contiguo=
us IPv4 netmask now gets an error instead of an invalid
prefix length=2E ne=
tworking_freebsd=2Ec logs route commands at D_ROUTE, as
route=2Ec did=2E Th=
e shared error messages lose their "Linux" prefix=2E

Change-Id: I601454a51=
1c9aac4f37d8629b1692266cdbd6885
Signed-off-by: Razvan Cojocaru <razvanc@mai=
lbox=2Eorg>
Acked-by: Antonio Quartulli <antonio@mandelbit=2Ecom>
Gerrit UR=
L: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2154
Message-Id: <20261203161=
057=2E11303-1-gert@greenie=2Emuc=2Ede>
URL: https://www=2Email-archive=2Eco=
m/openvpn-devel@lists=2Esourceforge=2Enet/msg42408=2Ehtml
Signed-off-by: Ge=
rt Doering <gert@greenie=2Emuc=2Ede>
---
M doc/man-sections/vpn-network-opt=
ions=2Erst
M src/openvpn/networking=2Eh
M src/openvpn/networking_freebsd=2E=
c
M src/openvpn/options=2Ec
M src/openvpn/route=2Ec
5 files changed, 71 ins=
ertions(+), 136 deletions(-)




diff --git a/doc/man-sections/vpn-network-=
options=2Erst b/doc/man-sections/vpn-network-options=2Erst
index 960c6ad=2E=
=2Ef282982 100644
--- a/doc/man-sections/vpn-network-options=2Erst
+++ b/do=
c/man-sections/vpn-network-options=2Erst
@@ -399,7 +399,10 @@
   table of t=
he operating system, but with this option,
   a user defined routing table =
can be used instead=2E
 
-  (Supported on Linux only, on other platforms th=
is is a no-op)=2E
+  On FreeBSD, the table id is the FIB number=2E Without =
this option, routes
+  go to the FIB OpenVPN runs in (see :code:`setfib(1)`=
)=2E
+
+  (Supported on Linux and FreeBSD only, on other platforms this is =
a no-op)=2E
 
 --route args
   Add route to routing table after connection =
is established=2E Multiple
diff --git a/src/openvpn/networking=2Eh b/src/op=
envpn/networking=2Eh
index f42ef4b=2E=2E0cb5565 100644
--- a/src/openvpn/ne=
tworking=2Eh
+++ b/src/openvpn/networking=2Eh
@@ -33,7 +33,7 @@
 #include "=
networking_sitnl=2Eh"
 #elif ENABLE_IPROUTE
 #include "networking_iproute2=
=2Eh"
-#elif defined(TARGET_FREEBSD)
+#elif defined(TARGET_FREEBSD) || defi=
ned(TARGET_DRAGONFLY)
 typedef void *openvpn_net_ctx_t;
 typedef char openv=
pn_net_iface_t;
 #else  /* ifdef ENABLE_SITNL */
@@ -239,7 +239,8 @@
 
 #en=
dif /* ENABLE_SITNL || ENABLE_IPROUTE */
 
-#if defined(ENABLE_SITNL) || de=
fined(ENABLE_IPROUTE) || defined(TARGET_FREEBSD)
+#if defined(ENABLE_SITNL)=
 || defined(ENABLE_IPROUTE) || defined(TARGET_FREEBSD) \
+    || defined(TA=
RGET_DRAGONFLY)
 /**
  * Add a route for an IPv4 address/network
  *
@@ -30=
8,7 +309,7 @@
                      const struct in6_addr *gw, const openvp=
n_net_iface_t *iface, int table,
                      int metric);
 
-#end=
if /* ENABLE_SITNL || ENABLE_IPROUTE || TARGET_FREEBSD */
+#endif /* ENABLE=
_SITNL || ENABLE_IPROUTE || TARGET_FREEBSD || TARGET_DRAGONFLY */
 
 #if de=
fined(ENABLE_SITNL) || defined(ENABLE_IPROUTE)
 
diff --git a/src/openvpn/n=
etworking_freebsd=2Ec b/src/openvpn/networking_freebsd=2Ec
index abcc026=2E=
=2E1727bb5 100644
--- a/src/openvpn/networking_freebsd=2Ec
+++ b/src/openvp=
n/networking_freebsd=2Ec
@@ -6,7 +6,7 @@
 #include "run_command=2Eh"
 #incl=
ude "networking=2Eh"
 
-#if defined(TARGET_FREEBSD)
+#if defined(TARGET_FRE=
EBSD) || defined(TARGET_DRAGONFLY)
 
 static int
 net_route_v4(const char *=
op, const in_addr_t *dst, int prefixlen, const in_addr_t *gw,
@@ -33,14 +33=
,16 @@
     {
         argv_printf_cat(&argv, "-iface %s", iface);
     }
+=
#if defined(TARGET_FREEBSD) /* DragonFly has no multiple FIB support */
   =
  /* without -fib, route(8) uses the FIB of the process */
     if (table >=
=3D 0)
     {
         argv_printf_cat(&argv, "-fib %d", table);
     }
+#e=
ndif
 
-    argv_msg(M_INFO, &argv);
-    bool status =3D openvpn_execve_ch=
eck(&argv, NULL, 0, "ERROR: FreeBSD route command failed");
+    argv_msg(D=
_ROUTE, &argv);
+    const bool status =3D openvpn_execve_check(&argv, NULL=
, 0, "ERROR: route command failed");
 
     argv_free(&argv);
 
@@ -75,13 +=
77,15 @@
     {
         argv_printf_cat(&argv, "-iface %s", iface);
     }=

+#if defined(TARGET_FREEBSD) /* DragonFly has no multiple FIB support */
 =
    if (table >=3D 0)
     {
         argv_printf_cat(&argv, "-fib %d", tab=
le);
     }
+#endif
 
-    argv_msg(M_INFO, &argv);
-    bool status =3D op=
envpn_execve_check(&argv, NULL, 0, "ERROR: FreeBSD route command failed");
=
+    argv_msg(D_ROUTE, &argv);
+    const bool status =3D openvpn_execve_ch=
eck(&argv, NULL, 0, "ERROR: route command failed");
 
     argv_free(&argv)=
;
 
@@ -116,4 +120,4 @@
     return net_route_v6("delete", dst, prefixlen, =
gw, iface, table, metric);
 }
 
-#endif /* if defined(TARGET_FREEBSD) */
+#=
endif /* if defined(TARGET_FREEBSD) || defined(TARGET_DRAGONFLY) */
diff --=
git a/src/openvpn/options=2Ec b/src/openvpn/options=2Ec
index 1e0b4d8=2E=2E=
3491269 100644
--- a/src/openvpn/options=2Ec
+++ b/src/openvpn/options=2Ec
=
@@ -226,7 +226,7 @@
     "                    pass --ifconfig parms by envi=
ronment to scripts=2E\n"
     "--ifconfig-nowarn : Don't warn if the --ifco=
nfig option on this side of the\n"
     "                    connection doe=
sn't match the remote side=2E\n"
-#ifdef TARGET_LINUX
+#if defined(TARGET_L=
INUX) || defined(TARGET_FREEBSD)
     "--route-table table_id : Specify a c=
ustom routing table for use with --route(-ipv6)=2E\n"
     "               =
            If not specified, the id of the default routing table will be u=
sed=2E\n"
 #endif
@@ -5301,8 +5301,8 @@
     }
     else if (streq(p[0], "r=
oute-table") && p[1] && !p[2])
     {
-#ifndef ENABLE_SITNL
-        msg(M_=
WARN, "NOTE: --route-table is supported only on Linux when SITNL is built-i=
n");
+#if !defined(ENABLE_SITNL) && !defined(TARGET_FREEBSD)
+        msg(M=
_WARN, "NOTE: --route-table is supported only on FreeBSD, and on Linux when=
 SITNL is built-in");
 #endif
         VERIFY_PERMISSION(OPT_P_ROUTE_TABLE)=
;
         if (!atoi_constrained(p[1], &options->route_default_table_id, p[=
0], 0, INT_MAX,
diff --git a/src/openvpn/route=2Ec b/src/openvpn/route=2Ec
=
index 0a1e65f=2E=2E5f192fb 100644
--- a/src/openvpn/route=2Ec
+++ b/src/ope=
nvpn/route=2Ec
@@ -103,6 +103,11 @@
 #define RTA_SUCCESS 1 /* route additio=
n succeeded */
 #define RTA_EEXIST  2 /* route not added as it already exis=
ts */
 
+/* Platforms that add and delete routes through the net_ API (netw=
orking=2Eh) */
+#if defined(TARGET_LINUX) || defined(TARGET_FREEBSD) || def=
ined(TARGET_DRAGONFLY)
+#define ROUTE_NET_API
+#endif
+
 #ifndef TARGET_AND=
ROID
 static bool
 add_bypass_address(struct route_bypass *rb, const in_add=
r_t a)
@@ -1433,7 +1438,7 @@
 
 /* Return true if the "on-link" form of the=
 route should be used=2E  This is when the gateway for
  * a route is speci=
fied as an interface rather than an address=2E */
-#if defined(TARGET_LINUX=
) || defined(_WIN32) || defined(TARGET_DARWIN)
+#if defined(ROUTE_NET_API) =
|| defined(_WIN32) || defined(TARGET_DARWIN)
 static inline bool
 is_on_lin=
k(const struct route_ipv4 *r, const unsigned int flags,
            const s=
truct route_gateway_info *rgi)
@@ -1459,7 +1464,7 @@
     struct argv argv =
=3D argv_new();
     struct gc_arena gc =3D gc_new();
 
-#if !defined(TARGE=
T_LINUX)
+#if !defined(ROUTE_NET_API)
     const char *network =3D print_in=
_addr_t(r->network, 0, &gc);
 #if !defined(TARGET_AIX)
     const char *net=
mask =3D print_in_addr_t(r->netmask, 0, &gc);
@@ -1468,7 +1473,7 @@
 #endif=

 
 
-#if defined(TARGET_LINUX)
+#if defined(ROUTE_NET_API)
     const char=
 *iface =3D NULL;
     int metric =3D -1;
 
@@ -1482,20 +1487,29 @@
       =
  metric =3D r->metric;
     }
 
-
-    status =3D RTA_SUCCESS;
-    int re=
t =3D net_route_v4_add(ctx, &r->network, netmask_to_netbits2(r->netmask), &=
r->gateway,
-                               iface, r->table_id, metric);
- =
   if (ret =3D=3D -EEXIST)
+    const int netbits =3D netmask_to_netbits2(r=
->netmask);
+    if (netbits < 0)
     {
-        msg(D_ROUTE, "NOTE: Linux=
 route add command failed because route exists");
-        status =3D RTA_E=
EXIST;
-    }
-    else if (ret < 0)
-    {
-        msg(M_WARN, "ERROR: Li=
nux route add command failed");
+        msg(M_WARN, "ERROR: cannot add rou=
te with non-contiguous netmask %s",
+            print_in_addr_t(r->netmask=
, 0, &gc));
         status =3D RTA_ERROR;
     }
+    else
+    {
+       =
 status =3D RTA_SUCCESS;
+        const int ret =3D net_route_v4_add(ctx, &=
r->network, netbits, &r->gateway, iface,
+                                 =
        r->table_id, metric);
+        if (ret =3D=3D -EEXIST)
+        {
+=
            msg(D_ROUTE, "NOTE: route add command failed because route exis=
ts");
+            status =3D RTA_EEXIST;
+        }
+        else if (ret =
< 0)
+        {
+            msg(M_WARN, "ERROR: route add command failed")=
;
+            status =3D RTA_ERROR;
+        }
+    }
 
 #elif defined(TAR=
GET_ANDROID)
     char out[128];
@@ -1597,44 +1611,6 @@
     bool ret =3D o=
penvpn_execve_check(&argv, es, 0, "ERROR: Solaris route add command failed"=
);
     status =3D ret ? RTA_SUCCESS : RTA_ERROR;
 
-#elif defined(TARGET_F=
REEBSD)
-
-    argv_printf(&argv, "%s add", ROUTE_PATH);
-
-#if 0
-    if (=
r->flags & RT_METRIC_DEFINED)
-    {
-        argv_printf_cat(&argv, "-rtt =
%d", r->metric);
-    }
-#endif
-
-    argv_printf_cat(&argv, "-net %s %s %=
s", network, gateway, netmask);
-
-    /* FIXME -- add on-link support for =
FreeBSD */
-
-    argv_msg(D_ROUTE, &argv);
-    bool ret =3D openvpn_execv=
e_check(&argv, es, 0, "ERROR: FreeBSD route add command failed");
-    stat=
us =3D ret ? RTA_SUCCESS : RTA_ERROR;
-
-#elif defined(TARGET_DRAGONFLY)
-
=
-    argv_printf(&argv, "%s add", ROUTE_PATH);
-
-#if 0
-    if (r->flags &=
 RT_METRIC_DEFINED)
-    {
-        argv_printf_cat(&argv, "-rtt %d", r->me=
tric);
-    }
-#endif
-
-    argv_printf_cat(&argv, "-net %s %s %s", networ=
k, gateway, netmask);
-
-    /* FIXME -- add on-link support for Dragonfly =
*/
-
-    argv_msg(D_ROUTE, &argv);
-    bool ret =3D openvpn_execve_check(=
&argv, es, 0, "ERROR: DragonFly route add command failed");
-    status =3D=
 ret ? RTA_SUCCESS : RTA_ERROR;
-
 #elif defined(TARGET_DARWIN)
 
     argv=
_printf(&argv, "%s add", ROUTE_PATH);
@@ -1700,10 +1676,10 @@
     bool ret=
 =3D openvpn_execve_check(&argv, es, 0, "ERROR: Haiku inet route add comman=
d failed");
     status =3D ret ? RTA_SUCCESS : RTA_ERROR;
 
-#else  /* if =
defined(TARGET_LINUX) */
+#else  /* if defined(ROUTE_NET_API) */
     msg(M=
_FATAL,
         "Sorry, but I don't know how to do 'route' commands on thi=
s operating system=2E  Try putting your routes in a --route-up script");
-#=
endif /* if defined(TARGET_LINUX) */
+#endif /* if defined(ROUTE_NET_API) *=
/
 
     if (status =3D=3D RTA_SUCCESS)
     {
@@ -1777,8 +1753,7 @@
     c=
onst char *network =3D print_in6_addr(r6->network, 0, &gc);
     const char=
 *gateway =3D print_in6_addr(r6->gateway, 0, &gc);
 
-#if defined(TARGET_DA=
RWIN) || defined(TARGET_FREEBSD) || defined(TARGET_DRAGONFLY) \
-    || def=
ined(TARGET_OPENBSD) || defined(TARGET_NETBSD)
+#if defined(TARGET_DARWIN) =
|| defined(TARGET_OPENBSD) || defined(TARGET_NETBSD)
 
     /* the BSD plat=
forms cannot specify gateway and interface independently,
      * but for l=
ink-local destinations, we MUST specify the interface, so
@@ -1830,7 +1805,=
7 @@
         goto done;
     }
 
-#if defined(TARGET_LINUX)
+#if defined(R=
OUTE_NET_API)
     int metric =3D -1;
     if ((r6->flags & RT_METRIC_DEFIN=
ED) && (r6->metric > 0))
     {
@@ -1842,12 +1817,12 @@
                   =
             device, r6->table_id, metric);
     if (ret =3D=3D -EEXIST)
  =
   {
-        msg(D_ROUTE, "NOTE: Linux route add command failed because ro=
ute exists");
+        msg(D_ROUTE, "NOTE: route add command failed because=
 route exists");
         status =3D RTA_EEXIST;
     }
     else if (ret <=
 0)
     {
-        msg(M_WARN, "ERROR: Linux route add command failed");
+=
        msg(M_WARN, "ERROR: route add command failed");
         status =3D=
 RTA_ERROR;
     }
 
@@ -1893,23 +1868,6 @@
     bool ret =3D openvpn_execv=
e_check(&argv, es, 0, "ERROR: Solaris route add -inet6 command failed");
  =
   status =3D ret ? RTA_SUCCESS : RTA_ERROR;
 
-#elif defined(TARGET_FREEBS=
D) || defined(TARGET_DRAGONFLY)
-
-    argv_printf(&argv, "%s add -inet6 %s=
/%d", ROUTE_PATH, network, r6->netbits);
-
-    if (gateway_needed)
-    {
=
-        argv_printf_cat(&argv, "%s", gateway);
-    }
-    else
-    {
-  =
      argv_printf_cat(&argv, "-iface %s", device);
-    }
-
-    argv_msg(D=
_ROUTE, &argv);
-    bool ret =3D openvpn_execve_check(&argv, es, 0, "ERROR=
: *BSD route add -inet6 command failed");
-    status =3D ret ? RTA_SUCCESS=
 : RTA_ERROR;
-
 #elif defined(TARGET_DARWIN)
 
     argv_printf(&argv, "%s=
 add -inet6 %s -prefixlen %d", ROUTE_PATH, network, r6->netbits);
@@ -1960,=
10 +1918,10 @@
     bool ret =3D openvpn_execve_check(&argv, es, 0, "ERROR:=
 Haiku inet6 route add command failed");
     status =3D ret ? RTA_SUCCESS =
: RTA_ERROR;
 
-#else  /* if defined(TARGET_LINUX) */
+#else  /* if defined=
(ROUTE_NET_API) */
     msg(M_FATAL,
         "Sorry, but I don't know how =
to do 'route ipv6' commands on this operating system=2E  Try putting your r=
outes in a --route-up script");
-#endif /* if defined(TARGET_LINUX) */
+#en=
dif /* if defined(ROUTE_NET_API) */
 
 done:
     if (status =3D=3D RTA_SUC=
CESS)
@@ -1986,13 +1944,13 @@
 delete_route(struct route_ipv4 *r, const str=
uct tuntap *tt, unsigned int flags,
              const struct route_gatewa=
y_info *rgi, const struct env_set *es, openvpn_net_ctx_t *ctx)
 {
-#if !def=
ined(TARGET_LINUX)
+#if !defined(ROUTE_NET_API)
     const char *network;
 =
#if !defined(TARGET_AIX)
     const char *netmask;
 #endif
     const char =
*gateway;
-#else /* if !defined(TARGET_LINUX) */
+#else /* if !defined(ROUT=
E_NET_API) */
     int metric;
 #endif
 
@@ -2004,7 +1962,7 @@
     struct =
gc_arena gc =3D gc_new();
     struct argv argv =3D argv_new();
 
-#if !def=
ined(TARGET_LINUX)
+#if !defined(ROUTE_NET_API)
     network =3D print_in_a=
ddr_t(r->network, 0, &gc);
 #if !defined(TARGET_AIX)
     netmask =3D print=
_in_addr_t(r->netmask, 0, &gc);
@@ -2013,7 +1971,7 @@
 #endif
 
 
-#if defi=
ned(TARGET_LINUX)
+#if defined(ROUTE_NET_API)
     metric =3D -1;
     if (=
r->flags & RT_METRIC_DEFINED)
     {
@@ -2024,7 +1982,7 @@
                =
          r->table_id, metric)
         < 0)
     {
-        msg(M_WARN, "E=
RROR: Linux route delete command failed");
+        msg(M_WARN, "ERROR: rou=
te delete command failed");
     }
 #elif defined(_WIN32)
 
@@ -2074,20 +20=
32,6 @@
     argv_msg(D_ROUTE, &argv);
     openvpn_execve_check(&argv, es,=
 0, "ERROR: Solaris route delete command failed");
 
-#elif defined(TARGET_=
FREEBSD)
-
-    argv_printf(&argv, "%s delete -net %s %s %s", ROUTE_PATH, n=
etwork, gateway, netmask);
-
-    argv_msg(D_ROUTE, &argv);
-    openvpn_ex=
ecve_check(&argv, es, 0, "ERROR: FreeBSD route delete command failed");
-
-=
#elif defined(TARGET_DRAGONFLY)
-
-    argv_printf(&argv, "%s delete -net %=
s %s %s", ROUTE_PATH, network, gateway, netmask);
-
-    argv_msg(D_ROUTE, =
&argv);
-    openvpn_execve_check(&argv, es, 0, "ERROR: DragonFly route del=
ete command failed");
-
 #elif defined(TARGET_DARWIN)
 
     if (is_on_link=
(r, flags, rgi))
@@ -2135,10 +2079,10 @@
     argv_msg(D_ROUTE, &argv);
   =
  openvpn_execve_check(&argv, es, 0, "ERROR: Haiku inet route delete comman=
d failed");
 
-#else  /* if defined(TARGET_LINUX) */
+#else  /* if defined(=
ROUTE_NET_API) */
     msg(M_FATAL,
         "Sorry, but I don't know how t=
o do 'route' commands on this operating system=2E  Try putting your routes =
in a --route-up script");
-#endif /* if defined(TARGET_LINUX) */
+#endif /*=
 if defined(ROUTE_NET_API) */
 
     r->flags &=3D ~RT_ADDED;
     argv_fre=
e(&argv);
@@ -2159,7 +2103,7 @@
     }
 
 #if !defined(_WIN32)
-#if !define=
d(TARGET_LINUX)
+#if !defined(ROUTE_NET_API)
     const char *gateway;
 #en=
dif
 #if !defined(TARGET_SOLARIS)
@@ -2186,12 +2130,11 @@
     struct argv =
argv =3D argv_new();
 
     network =3D print_in6_addr(r6->network, 0, &gc)=
;
-#if !defined(TARGET_LINUX) && !defined(_WIN32)
+#if !defined(ROUTE_NET_A=
PI) && !defined(_WIN32)
     gateway =3D print_in6_addr(r6->gateway, 0, &gc=
);
 #endif
 
-#if defined(TARGET_DARWIN) || defined(TARGET_FREEBSD) || defi=
ned(TARGET_DRAGONFLY) \
-    || defined(TARGET_OPENBSD) || defined(TARGET_N=
ETBSD)
+#if defined(TARGET_DARWIN) || defined(TARGET_OPENBSD) || defined(TA=
RGET_NETBSD)
 
     /* the BSD platforms cannot specify gateway and interfa=
ce independently,
      * but for link-local destinations, we MUST specify =
the interface, so
@@ -2209,7 +2152,7 @@
 
     msg(D_ROUTE, "delete_route_i=
pv6(%s/%u)", network, r6->netbits);
 
-#if defined(TARGET_LINUX)
+#if defin=
ed(ROUTE_NET_API)
     int metric =3D -1;
     if ((r6->flags & RT_METRIC_D=
EFINED) && (r6->metric > 0))
     {
@@ -2220,7 +2163,7 @@
                 =
         device, r6->table_id, metric)
         < 0)
     {
-        msg(M_=
WARN, "ERROR: Linux route v6 delete command failed");
+        msg(M_WARN, =
"ERROR: route v6 delete command failed");
     }
 
 #elif defined(_WIN32)
@=
@ -2242,22 +2185,6 @@
     argv_msg(D_ROUTE, &argv);
     openvpn_execve_ch=
eck(&argv, es, 0, "ERROR: Solaris route delete -inet6 command failed");
 
-=
#elif defined(TARGET_FREEBSD) || defined(TARGET_DRAGONFLY)
-
-    argv_prin=
tf(&argv, "%s delete -inet6 %s/%d", ROUTE_PATH, network, r6->netbits);
-
- =
   if (gateway_needed)
-    {
-        argv_printf_cat(&argv, "%s", gateway=
);
-    }
-    else
-    {
-        argv_printf_cat(&argv, "-iface %s", dev=
ice);
-    }
-
-    argv_msg(D_ROUTE, &argv);
-    openvpn_execve_check(&ar=
gv, es, 0, "ERROR: *BSD route delete -inet6 command failed");
-
 #elif defi=
ned(TARGET_DARWIN)
 
     argv_printf(&argv, "%s delete -inet6 %s -prefixle=
n %d", ROUTE_PATH, network, r6->netbits);
@@ -2310,10 +2237,10 @@
     argv=
_msg(D_ROUTE, &argv);
     openvpn_execve_check(&argv, es, 0, "ERROR: Haiku=
 inet6 route delete command failed");
 
-#else  /* if defined(TARGET_LINUX)=
 */
+#else  /* if defined(ROUTE_NET_API) */
     msg(M_FATAL,
         "Sor=
ry, but I don't know how to do 'route ipv6' commands on this operating syst=
em=2E  Try putting your routes in a --route-down script");
-#endif /* if de=
fined(TARGET_LINUX) */
+#endif /* if defined(ROUTE_NET_API) */
 
     argv_=
free(&argv);
     gc_free(&gc);

-- 
To view, visit https://gerrit=2Eopenvp=
n=2Enet/c/openvpn/+/2154?usp=3Demail
To unsubscribe, or for help writing ma=
il filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerr=
it-MessageType: merged
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit=
-Change-Id: I601454a511c9aac4f37d8629b1692266cdbd6885
Gerrit-Change-Number:=
 2154
Gerrit-PatchSet: 9
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbo=
x=2Eorg>
Gerrit-Reviewer: Antonio Quartulli <antonio@mandelbit=2Ecom>
Gerri=
t-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert=
 Doering <gert@greenie=2Emuc=2Ede>
Gerrit-CC: openvpn-devel <openvpn-devel@=
lists=2Esourceforge=2Enet>

--/wOMJekpLsk=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2154?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">route: use the net_ API for routes=
 on FreeBSD and DragonFly<br><br>Add and delete IPv4 and IPv6 routes throug=
h net_route_v4/v6_add/del()<br>on FreeBSD and DragonFly, as on Linux, inste=
ad of running route(8)<br>from route=2Ec=2E Build networking_freebsd=2Ec fo=
r DragonFly as well; -fib<br>is only passed on FreeBSD, where --route-table=
 is now supported=2E<br><br>A non-contiguous IPv4 netmask now gets an error=
 instead of an invalid<br>prefix length=2E networking_freebsd=2Ec logs rout=
e commands at D_ROUTE, as<br>route=2Ec did=2E The shared error messages los=
e their &quot;Linux&quot; prefix=2E<br><br>Change-Id: I601454a511c9aac4f37d=
8629b1692266cdbd6885<br>Signed-off-by: Razvan Cojocaru &lt;razvanc@mailbox=
=2Eorg&gt;<br>Acked-by: Antonio Quartulli &lt;antonio@mandelbit=2Ecom&gt;<b=
r>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2154<br>Message-Id=
: &lt;20261203161057=2E11303-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://=
www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42408=
=2Ehtml<br>Signed-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>-=
--<br>M doc/man-sections/vpn-network-options=2Erst<br>M src/openvpn/network=
ing=2Eh<br>M src/openvpn/networking_freebsd=2Ec<br>M src/openvpn/options=2E=
c<br>M src/openvpn/route=2Ec<br>5 files changed, 71 insertions(+), 136 dele=
tions(-)<br><br></pre>
<pre style=3D"font-family: monospace,monospace; whit=
e-space: pre-wrap;"><span>diff --git a/doc/man-sections/vpn-network-options=
=2Erst b/doc/man-sections/vpn-network-options=2Erst</span><br><span>index 9=
60c6ad=2E=2Ef282982 100644</span><br><span>--- a/doc/man-sections/vpn-netwo=
rk-options=2Erst</span><br><span>+++ b/doc/man-sections/vpn-network-options=
=2Erst</span><br><span>@@ -399,7 +399,10 @@</span><br><span>   table of the=
 operating system, but with this option,</span><br><span>   a user defined =
routing table can be used instead=2E</span><br><span> </span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-  (Supported on Linux only, on other platf=
orms this is a no-op)=2E</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+  On FreeBSD, the table id is the FIB number=2E Without this option, r=
outes</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  go to the FI=
B OpenVPN runs in (see :code:`setfib(1)`)=2E</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+  (Supported on Linux and FreeBSD only, on other platforms this is a =
no-op)=2E</span><br><span> </span><br><span> --route args</span><br><span> =
  Add route to routing table after connection is established=2E Multiple</s=
pan><br><span>diff --git a/src/openvpn/networking=2Eh b/src/openvpn/network=
ing=2Eh</span><br><span>index f42ef4b=2E=2E0cb5565 100644</span><br><span>-=
-- a/src/openvpn/networking=2Eh</span><br><span>+++ b/src/openvpn/networkin=
g=2Eh</span><br><span>@@ -33,7 +33,7 @@</span><br><span> #include &quot;net=
working_sitnl=2Eh&quot;</span><br><span> #elif ENABLE_IPROUTE</span><br><sp=
an> #include &quot;networking_iproute2=2Eh&quot;</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-#elif defined(TARGET_FREEBSD)</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+#elif defined(TARGET_FREEBSD) || defin=
ed(TARGET_DRAGONFLY)</span><br><span> typedef void *openvpn_net_ctx_t;</spa=
n><br><span> typedef char openvpn_net_iface_t;</span><br><span> #else  /* i=
fdef ENABLE_SITNL */</span><br><span>@@ -239,7 +239,8 @@</span><br><span> <=
/span><br><span> #endif /* ENABLE_SITNL || ENABLE_IPROUTE */</span><br><spa=
n> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-#if defined(ENABLE=
_SITNL) || defined(ENABLE_IPROUTE) || defined(TARGET_FREEBSD)</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+#if defined(ENABLE_SITNL) || defi=
ned(ENABLE_IPROUTE) || defined(TARGET_FREEBSD) \</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    || defined(TARGET_DRAGONFLY)</span><br><sp=
an> /**</span><br><span>  * Add a route for an IPv4 address/network</span><=
br><span>  *</span><br><span>@@ -308,7 +309,7 @@</span><br><span>          =
            const struct in6_addr *gw, const openvpn_net_iface_t *iface, in=
t table,</span><br><span>                      int metric);</span><br><span=
> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-#endif /* ENABLE_SI=
TNL || ENABLE_IPROUTE || TARGET_FREEBSD */</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+#endif /* ENABLE_SITNL || ENABLE_IPROUTE || TARGET_F=
REEBSD || TARGET_DRAGONFLY */</span><br><span> </span><br><span> #if define=
d(ENABLE_SITNL) || defined(ENABLE_IPROUTE)</span><br><span> </span><br><spa=
n>diff --git a/src/openvpn/networking_freebsd=2Ec b/src/openvpn/networking_=
freebsd=2Ec</span><br><span>index abcc026=2E=2E1727bb5 100644</span><br><sp=
an>--- a/src/openvpn/networking_freebsd=2Ec</span><br><span>+++ b/src/openv=
pn/networking_freebsd=2Ec</span><br><span>@@ -6,7 +6,7 @@</span><br><span> =
#include &quot;run_command=2Eh&quot;</span><br><span> #include &quot;networ=
king=2Eh&quot;</span><br><span> </span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-#if defined(TARGET_FREEBSD)</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+#if defined(TARGET_FREEBSD) || defined(TARGET_DRAGONFLY)=
</span><br><span> </span><br><span> static int</span><br><span> net_route_v=
4(const char *op, const in_addr_t *dst, int prefixlen, const in_addr_t *gw,=
</span><br><span>@@ -33,14 +33,16 @@</span><br><span>     {</span><br><span=
>         argv_printf_cat(&amp;argv, &quot;-iface %s&quot;, iface);</span><=
br><span>     }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#if =
defined(TARGET_FREEBSD) /* DragonFly has no multiple FIB support */</span><=
br><span>     /* without -fib, route(8) uses the FIB of the process */</spa=
n><br><span>     if (table &gt;=3D 0)</span><br><span>     {</span><br><spa=
n>         argv_printf_cat(&amp;argv, &quot;-fib %d&quot;, table);</span><b=
r><span>     }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endi=
f</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
  argv_msg(M_INFO, &amp;argv);</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-    bool status =3D openvpn_execve_check(&amp;argv, NULL, 0, &quot=
;ERROR: FreeBSD route command failed&quot;);</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    argv_msg(D_ROUTE, &amp;argv);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    const bool status =3D openvpn_ex=
ecve_check(&amp;argv, NULL, 0, &quot;ERROR: route command failed&quot;);</s=
pan><br><span> </span><br><span>     argv_free(&amp;argv);</span><br><span>=
 </span><br><span>@@ -75,13 +77,15 @@</span><br><span>     {</span><br><spa=
n>         argv_printf_cat(&amp;argv, &quot;-iface %s&quot;, iface);</span>=
<br><span>     }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#if=
 defined(TARGET_FREEBSD) /* DragonFly has no multiple FIB support */</span>=
<br><span>     if (table &gt;=3D 0)</span><br><span>     {</span><br><span>=
         argv_printf_cat(&amp;argv, &quot;-fib %d&quot;, table);</span><br>=
<span>     }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif<=
/span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-    =
argv_msg(M_INFO, &amp;argv);</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-    bool status =3D openvpn_execve_check(&amp;argv, NULL, 0, &quot;E=
RROR: FreeBSD route command failed&quot;);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    argv_msg(D_ROUTE, &amp;argv);</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    const bool status =3D openvpn_exec=
ve_check(&amp;argv, NULL, 0, &quot;ERROR: route command failed&quot;);</spa=
n><br><span> </span><br><span>     argv_free(&amp;argv);</span><br><span> <=
/span><br><span>@@ -116,4 +120,4 @@</span><br><span>     return net_route_v=
6(&quot;delete&quot;, dst, prefixlen, gw, iface, table, metric);</span><br>=
<span> }</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-#endif /* if defined(TARGET_FREEBSD) */</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+#endif /* if defined(TARGET_FREEBSD) || defined(TA=
RGET_DRAGONFLY) */</span><br><span>diff --git a/src/openvpn/options=2Ec b/s=
rc/openvpn/options=2Ec</span><br><span>index 1e0b4d8=2E=2E3491269 100644</s=
pan><br><span>--- a/src/openvpn/options=2Ec</span><br><span>+++ b/src/openv=
pn/options=2Ec</span><br><span>@@ -226,7 +226,7 @@</span><br><span>     &qu=
ot;                    pass --ifconfig parms by environment to scripts=2E\n=
&quot;</span><br><span>     &quot;--ifconfig-nowarn : Don&#39;t warn if the=
 --ifconfig option on this side of the\n&quot;</span><br><span>     &quot; =
                   connection doesn&#39;t match the remote side=2E\n&quot;<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-#ifdef TARGET_LINUX</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+#if defined(TARGET_LIN=
UX) || defined(TARGET_FREEBSD)</span><br><span>     &quot;--route-table tab=
le_id : Specify a custom routing table for use with --route(-ipv6)=2E\n&quo=
t;</span><br><span>     &quot;                           If not specified, =
the id of the default routing table will be used=2E\n&quot;</span><br><span=
> #endif</span><br><span>@@ -5301,8 +5301,8 @@</span><br><span>     }</span=
><br><span>     else if (streq(p[0], &quot;route-table&quot;) &amp;&amp; p[=
1] &amp;&amp; !p[2])</span><br><span>     {</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-#ifndef ENABLE_SITNL</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-        msg(M_WARN, &quot;NOTE: --route-table is suppo=
rted only on Linux when SITNL is built-in&quot;);</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+#if !defined(ENABLE_SITNL) &amp;&amp; !define=
d(TARGET_FREEBSD)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      msg(M_WARN, &quot;NOTE: --route-table is supported only on FreeBSD, a=
nd on Linux when SITNL is built-in&quot;);</span><br><span> #endif</span><b=
r><span>         VERIFY_PERMISSION(OPT_P_ROUTE_TABLE);</span><br><span>    =
     if (!atoi_constrained(p[1], &amp;options-&gt;route_default_table_id, p=
[0], 0, INT_MAX,</span><br><span>diff --git a/src/openvpn/route=2Ec b/src/o=
penvpn/route=2Ec</span><br><span>index 0a1e65f=2E=2E5f192fb 100644</span><b=
r><span>--- a/src/openvpn/route=2Ec</span><br><span>+++ b/src/openvpn/route=
=2Ec</span><br><span>@@ -103,6 +103,11 @@</span><br><span> #define RTA_SUCC=
ESS 1 /* route addition succeeded */</span><br><span> #define RTA_EEXIST  2=
 /* route not added as it already exists */</span><br><span> </span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+/* Platforms that add and delete =
routes through the net_ API (networking=2Eh) */</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+#if defined(TARGET_LINUX) || defined(TARGET_FRE=
EBSD) || defined(TARGET_DRAGONFLY)</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+#define ROUTE_NET_API</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+#endif</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+</span><br><span> #ifndef TARGET_ANDROID</span><br><span> static bool</=
span><br><span> add_bypass_address(struct route_bypass *rb, const in_addr_t=
 a)</span><br><span>@@ -1433,7 +1438,7 @@</span><br><span> </span><br><span=
> /* Return true if the &quot;on-link&quot; form of the route should be use=
d=2E  This is when the gateway for</span><br><span>  * a route is specified=
 as an interface rather than an address=2E */</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-#if defined(TARGET_LINUX) || defined(_WIN32) || def=
ined(TARGET_DARWIN)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
#if defined(ROUTE_NET_API) || defined(_WIN32) || defined(TARGET_DARWIN)</sp=
an><br><span> static inline bool</span><br><span> is_on_link(const struct r=
oute_ipv4 *r, const unsigned int flags,</span><br><span>            const s=
truct route_gateway_info *rgi)</span><br><span>@@ -1459,7 +1464,7 @@</span>=
<br><span>     struct argv argv =3D argv_new();</span><br><span>     struct=
 gc_arena gc =3D gc_new();</span><br><span> </span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-#if !defined(TARGET_LINUX)</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+#if !defined(ROUTE_NET_API)</span><br><span> =
    const char *network =3D print_in_addr_t(r-&gt;network, 0, &amp;gc);</sp=
an><br><span> #if !defined(TARGET_AIX)</span><br><span>     const char *net=
mask =3D print_in_addr_t(r-&gt;netmask, 0, &amp;gc);</span><br><span>@@ -14=
68,7 +1473,7 @@</span><br><span> #endif</span><br><span> </span><br><span> =
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#if defined(TARGET_LI=
NUX)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#if defined(ROU=
TE_NET_API)</span><br><span>     const char *iface =3D NULL;</span><br><spa=
n>     int metric =3D -1;</span><br><span> </span><br><span>@@ -1482,20 +14=
87,29 @@</span><br><span>         metric =3D r-&gt;metric;</span><br><span>=
     }</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    status =3D RTA=
_SUCCESS;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    int ret =
=3D net_route_v4_add(ctx, &amp;r-&gt;network, netmask_to_netbits2(r-&gt;net=
mask), &amp;r-&gt;gateway,</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-                               iface, r-&gt;table_id, metric);</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-    if (ret =3D=3D -EEXIST)</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const int netbits=
 =3D netmask_to_netbits2(r-&gt;netmask);</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    if (netbits &lt; 0)</span><br><span>     {</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-        msg(D_ROUTE, &quot;NO=
TE: Linux route add command failed because route exists&quot;);</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-        status =3D RTA_EEXIST;</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-    }</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-    else if (ret &lt; 0)</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-    {</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-        msg(M_WARN, &quot;ERROR: Linux route add comm=
and failed&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       msg(M_WARN, &quot;ERROR: cannot add route with non-contiguous netmas=
k %s&quot;,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
    print_in_addr_t(r-&gt;netmask, 0, &amp;gc));</span><br><span>         s=
tatus =3D RTA_ERROR;</span><br><span>     }</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    else</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       status =3D RTA_SUCCESS;</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+        const int ret =3D net_route_v4_add(ctx, &amp;r-&gt;netwo=
rk, netbits, &amp;r-&gt;gateway, iface,</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+                                         r-&gt;table_id=
, metric);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        i=
f (ret =3D=3D -EEXIST)</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
     msg(D_ROUTE, &quot;NOTE: route add command failed because route exists=
&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+           =
 status =3D RTA_EEXIST;</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  else if (ret &lt; 0)</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
     msg(M_WARN, &quot;ERROR: route add command failed&quot;);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+            status =3D RTA_ERROR=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span> </spa=
n><br><span> #elif defined(TARGET_ANDROID)</span><br><span>     char out[12=
8];</span><br><span>@@ -1597,44 +1611,6 @@</span><br><span>     bool ret =
=3D openvpn_execve_check(&amp;argv, es, 0, &quot;ERROR: Solaris route add c=
ommand failed&quot;);</span><br><span>     status =3D ret ? RTA_SUCCESS : R=
TA_ERROR;</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-#elif defined(TARGET_FREEBSD)</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    arg=
v_printf(&amp;argv, &quot;%s add&quot;, ROUTE_PATH);</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-#if 0</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    i=
f (r-&gt;flags &amp; RT_METRIC_DEFINED)</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-    {</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-        argv_printf_cat(&amp;argv, &quot;-rtt %d&quot;, r-&gt;metric);</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-    }</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-#endif</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
   argv_printf_cat(&amp;argv, &quot;-net %s %s %s&quot;, network, gateway, =
netmask);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-    /* FIXME -- add on-link suppo=
rt for FreeBSD */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-    argv_msg(D_ROUTE, &am=
p;argv);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    bool ret =
=3D openvpn_execve_check(&amp;argv, es, 0, &quot;ERROR: FreeBSD route add c=
ommand failed&quot;);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
    status =3D ret ? RTA_SUCCESS : RTA_ERROR;</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-#elif defined(TARGET_DRAGONFLY)</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    argv=
_printf(&amp;argv, &quot;%s add&quot;, ROUTE_PATH);</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-#if 0</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    i=
f (r-&gt;flags &amp; RT_METRIC_DEFINED)</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-    {</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-        argv_printf_cat(&amp;argv, &quot;-rtt %d&quot;, r-&gt;metric);</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-    }</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-#endif</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
   argv_printf_cat(&amp;argv, &quot;-net %s %s %s&quot;, network, gateway, =
netmask);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-    /* FIXME -- add on-link suppo=
rt for Dragonfly */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-    argv_msg(D_ROUTE, &=
amp;argv);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    bool re=
t =3D openvpn_execve_check(&amp;argv, es, 0, &quot;ERROR: DragonFly route a=
dd command failed&quot;);</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-    status =3D ret ? RTA_SUCCESS : RTA_ERROR;</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-</span><br><span> #elif defined(TARGET_DARWIN)<=
/span><br><span> </span><br><span>     argv_printf(&amp;argv, &quot;%s add&=
quot;, ROUTE_PATH);</span><br><span>@@ -1700,10 +1676,10 @@</span><br><span=
>     bool ret =3D openvpn_execve_check(&amp;argv, es, 0, &quot;ERROR: Haik=
u inet route add command failed&quot;);</span><br><span>     status =3D ret=
 ? RTA_SUCCESS : RTA_ERROR;</span><br><span> </span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-#else  /* if defined(TARGET_LINUX) */</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+#else  /* if defined(ROUTE_NET_AP=
I) */</span><br><span>     msg(M_FATAL,</span><br><span>         &quot;Sorr=
y, but I don&#39;t know how to do &#39;route&#39; commands on this operatin=
g system=2E  Try putting your routes in a --route-up script&quot;);</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-#endif /* if defined(TARGET_L=
INUX) */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif /* i=
f defined(ROUTE_NET_API) */</span><br><span> </span><br><span>     if (stat=
us =3D=3D RTA_SUCCESS)</span><br><span>     {</span><br><span>@@ -1777,8 +1=
753,7 @@</span><br><span>     const char *network =3D print_in6_addr(r6-&gt=
;network, 0, &amp;gc);</span><br><span>     const char *gateway =3D print_i=
n6_addr(r6-&gt;gateway, 0, &amp;gc);</span><br><span> </span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-#if defined(TARGET_DARWIN) || defined(TARG=
ET_FREEBSD) || defined(TARGET_DRAGONFLY) \</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-    || defined(TARGET_OPENBSD) || defined(TARGET_NETBS=
D)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#if defined(TARGE=
T_DARWIN) || defined(TARGET_OPENBSD) || defined(TARGET_NETBSD)</span><br><s=
pan> </span><br><span>     /* the BSD platforms cannot specify gateway and =
interface independently,</span><br><span>      * but for link-local destina=
tions, we MUST specify the interface, so</span><br><span>@@ -1830,7 +1805,7=
 @@</span><br><span>         goto done;</span><br><span>     }</span><br><s=
pan> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-#if defined(TARG=
ET_LINUX)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#if define=
d(ROUTE_NET_API)</span><br><span>     int metric =3D -1;</span><br><span>  =
   if ((r6-&gt;flags &amp; RT_METRIC_DEFINED) &amp;&amp; (r6-&gt;metric &gt=
; 0))</span><br><span>     {</span><br><span>@@ -1842,12 +1817,12 @@</span>=
<br><span>                                device, r6-&gt;table_id, metric);=
</span><br><span>     if (ret =3D=3D -EEXIST)</span><br><span>     {</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-        msg(D_ROUTE, &quot;N=
OTE: Linux route add command failed because route exists&quot;);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+        msg(D_ROUTE, &quot;NOT=
E: route add command failed because route exists&quot;);</span><br><span>  =
       status =3D RTA_EEXIST;</span><br><span>     }</span><br><span>     e=
lse if (ret &lt; 0)</span><br><span>     {</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-        msg(M_WARN, &quot;ERROR: Linux route add comma=
nd failed&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      msg(M_WARN, &quot;ERROR: route add command failed&quot;);</span><br><=
span>         status =3D RTA_ERROR;</span><br><span>     }</span><br><span>=
 </span><br><span>@@ -1893,23 +1868,6 @@</span><br><span>     bool ret =3D =
openvpn_execve_check(&amp;argv, es, 0, &quot;ERROR: Solaris route add -inet=
6 command failed&quot;);</span><br><span>     status =3D ret ? RTA_SUCCESS =
: RTA_ERROR;</span><br><span> </span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-#elif defined(TARGET_FREEBSD) || defined(TARGET_DRAGONFLY)</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-    argv_printf(&amp;argv, &quot;%s add -inet6 %s/=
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
0%);">-    bool ret =3D openvpn_execve_check(&amp;argv, es, 0, &quot;ERROR:=
 *BSD route add -inet6 command failed&quot;);</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-    status =3D ret ? RTA_SUCCESS : RTA_ERROR;</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span> #elif def=
ined(TARGET_DARWIN)</span><br><span> </span><br><span>     argv_printf(&amp=
;argv, &quot;%s add -inet6 %s -prefixlen %d&quot;, ROUTE_PATH, network, r6-=
&gt;netbits);</span><br><span>@@ -1960,10 +1918,10 @@</span><br><span>     =
bool ret =3D openvpn_execve_check(&amp;argv, es, 0, &quot;ERROR: Haiku inet=
6 route add command failed&quot;);</span><br><span>     status =3D ret ? RT=
A_SUCCESS : RTA_ERROR;</span><br><span> </span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-#else  /* if defined(TARGET_LINUX) */</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+#else  /* if defined(ROUTE_NET_API) */=
</span><br><span>     msg(M_FATAL,</span><br><span>         &quot;Sorry, bu=
t I don&#39;t know how to do &#39;route ipv6&#39; commands on this operatin=
g system=2E  Try putting your routes in a --route-up script&quot;);</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-#endif /* if defined(TARGET_L=
INUX) */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif /* i=
f defined(ROUTE_NET_API) */</span><br><span> </span><br><span> done:</span>=
<br><span>     if (status =3D=3D RTA_SUCCESS)</span><br><span>@@ -1986,13 +=
1944,13 @@</span><br><span> delete_route(struct route_ipv4 *r, const struct=
 tuntap *tt, unsigned int flags,</span><br><span>              const struct=
 route_gateway_info *rgi, const struct env_set *es, openvpn_net_ctx_t *ctx)=
</span><br><span> {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#i=
f !defined(TARGET_LINUX)</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+#if !defined(ROUTE_NET_API)</span><br><span>     const char *network;<=
/span><br><span> #if !defined(TARGET_AIX)</span><br><span>     const char *=
netmask;</span><br><span> #endif</span><br><span>     const char *gateway;<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-#else /* if !defined(T=
ARGET_LINUX) */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#els=
e /* if !defined(ROUTE_NET_API) */</span><br><span>     int metric;</span><=
br><span> #endif</span><br><span> </span><br><span>@@ -2004,7 +1962,7 @@</s=
pan><br><span>     struct gc_arena gc =3D gc_new();</span><br><span>     st=
ruct argv argv =3D argv_new();</span><br><span> </span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-#if !defined(TARGET_LINUX)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+#if !defined(ROUTE_NET_API)</span><br><sp=
an>     network =3D print_in_addr_t(r-&gt;network, 0, &amp;gc);</span><br><=
span> #if !defined(TARGET_AIX)</span><br><span>     netmask =3D print_in_ad=
dr_t(r-&gt;netmask, 0, &amp;gc);</span><br><span>@@ -2013,7 +1971,7 @@</spa=
n><br><span> #endif</span><br><span> </span><br><span> </span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-#if defined(TARGET_LINUX)</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+#if defined(ROUTE_NET_API)</span><b=
r><span>     metric =3D -1;</span><br><span>     if (r-&gt;flags &amp; RT_M=
ETRIC_DEFINED)</span><br><span>     {</span><br><span>@@ -2024,7 +1982,7 @@=
</span><br><span>                          r-&gt;table_id, metric)</span><b=
r><span>         &lt; 0)</span><br><span>     {</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-        msg(M_WARN, &quot;ERROR: Linux route dele=
te command failed&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        msg(M_WARN, &quot;ERROR: route delete command failed&quot;);<=
/span><br><span>     }</span><br><span> #elif defined(_WIN32)</span><br><sp=
an> </span><br><span>@@ -2074,20 +2032,6 @@</span><br><span>     argv_msg(D=
_ROUTE, &amp;argv);</span><br><span>     openvpn_execve_check(&amp;argv, es=
, 0, &quot;ERROR: Solaris route delete command failed&quot;);</span><br><sp=
an> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-#elif defined(TAR=
GET_FREEBSD)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-    argv_printf(&amp;argv, &qu=
ot;%s delete -net %s %s %s&quot;, ROUTE_PATH, network, gateway, netmask);</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    argv_msg(D_ROUTE, &amp;argv);</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-    openvpn_execve_check(&amp;a=
rgv, es, 0, &quot;ERROR: FreeBSD route delete command failed&quot;);</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-#elif defined(TARGET_DRAGONFLY)</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-    argv_printf(&amp;argv, &quot;%s delete -net %s %s %s&quo=
t;, ROUTE_PATH, network, gateway, netmask);</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-    argv_msg(D_ROUTE, &amp;argv);</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-    openvpn_execve_check(&amp;argv, es, 0, &quot;ERROR: Dragon=
Fly route delete command failed&quot;);</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-</span><br><span> #elif defined(TARGET_DARWIN)</span><br>=
<span> </span><br><span>     if (is_on_link(r, flags, rgi))</span><br><span=
>@@ -2135,10 +2079,10 @@</span><br><span>     argv_msg(D_ROUTE, &amp;argv);=
</span><br><span>     openvpn_execve_check(&amp;argv, es, 0, &quot;ERROR: H=
aiku inet route delete command failed&quot;);</span><br><span> </span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-#else  /* if defined(TARGET_LINUX=
) */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#else  /* if de=
fined(ROUTE_NET_API) */</span><br><span>     msg(M_FATAL,</span><br><span> =
        &quot;Sorry, but I don&#39;t know how to do &#39;route&#39; command=
s on this operating system=2E  Try putting your routes in a --route-up scri=
pt&quot;);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#endif /* i=
f defined(TARGET_LINUX) */</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+#endif /* if defined(ROUTE_NET_API) */</span><br><span> </span><br><=
span>     r-&gt;flags &amp;=3D ~RT_ADDED;</span><br><span>     argv_free(&a=
mp;argv);</span><br><span>@@ -2159,7 +2103,7 @@</span><br><span>     }</spa=
n><br><span> </span><br><span> #if !defined(_WIN32)</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-#if !defined(TARGET_LINUX)</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+#if !defined(ROUTE_NET_API)</span><b=
r><span>     const char *gateway;</span><br><span> #endif</span><br><span> =
#if !defined(TARGET_SOLARIS)</span><br><span>@@ -2186,12 +2130,11 @@</span>=
<br><span>     struct argv argv =3D argv_new();</span><br><span> </span><br=
><span>     network =3D print_in6_addr(r6-&gt;network, 0, &amp;gc);</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-#if !defined(TARGET_LINUX) &a=
mp;&amp; !defined(_WIN32)</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+#if !defined(ROUTE_NET_API) &amp;&amp; !defined(_WIN32)</span><br><sp=
an>     gateway =3D print_in6_addr(r6-&gt;gateway, 0, &amp;gc);</span><br><=
span> #endif</span><br><span> </span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-#if defined(TARGET_DARWIN) || defined(TARGET_FREEBSD) || defined(T=
ARGET_DRAGONFLY) \</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
 || defined(TARGET_OPENBSD) || defined(TARGET_NETBSD)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+#if defined(TARGET_DARWIN) || defined(TAR=
GET_OPENBSD) || defined(TARGET_NETBSD)</span><br><span> </span><br><span>  =
   /* the BSD platforms cannot specify gateway and interface independently,=
</span><br><span>      * but for link-local destinations, we MUST specify t=
he interface, so</span><br><span>@@ -2209,7 +2152,7 @@</span><br><span> </s=
pan><br><span>     msg(D_ROUTE, &quot;delete_route_ipv6(%s/%u)&quot;, netwo=
rk, r6-&gt;netbits);</span><br><span> </span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-#if defined(TARGET_LINUX)</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+#if defined(ROUTE_NET_API)</span><br><span>     int =
metric =3D -1;</span><br><span>     if ((r6-&gt;flags &amp; RT_METRIC_DEFIN=
ED) &amp;&amp; (r6-&gt;metric &gt; 0))</span><br><span>     {</span><br><sp=
an>@@ -2220,7 +2163,7 @@</span><br><span>                          device, =
r6-&gt;table_id, metric)</span><br><span>         &lt; 0)</span><br><span> =
    {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        msg(M_WA=
RN, &quot;ERROR: Linux route v6 delete command failed&quot;);</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        msg(M_WARN, &quot;ERROR: =
route v6 delete command failed&quot;);</span><br><span>     }</span><br><sp=
an> </span><br><span> #elif defined(_WIN32)</span><br><span>@@ -2242,22 +21=
85,6 @@</span><br><span>     argv_msg(D_ROUTE, &amp;argv);</span><br><span>=
     openvpn_execve_check(&amp;argv, es, 0, &quot;ERROR: Solaris route dele=
te -inet6 command failed&quot;);</span><br><span> </span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-#elif defined(TARGET_FREEBSD) || defined(TARGE=
T_DRAGONFLY)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-    argv_printf(&amp;argv, &qu=
ot;%s delete -inet6 %s/%d&quot;, ROUTE_PATH, network, r6-&gt;netbits);</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-    if (gateway_needed)</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    {</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-        argv_printf_cat(&amp;argv, &quot;%s&quot;, gateway)=
;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    }</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-    else</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-    {</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-        argv_printf_cat(&amp;argv, &quot;-iface %s&quot;, device)=
;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    }</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-    argv_msg(D_ROUTE, &amp;argv);</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    openvpn_execve_check(&amp;argv, es, 0, =
&quot;ERROR: *BSD route delete -inet6 command failed&quot;);</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-</span><br><span> #elif defined(TARG=
ET_DARWIN)</span><br><span> </span><br><span>     argv_printf(&amp;argv, &q=
uot;%s delete -inet6 %s -prefixlen %d&quot;, ROUTE_PATH, network, r6-&gt;ne=
tbits);</span><br><span>@@ -2310,10 +2237,10 @@</span><br><span>     argv_m=
sg(D_ROUTE, &amp;argv);</span><br><span>     openvpn_execve_check(&amp;argv=
, es, 0, &quot;ERROR: Haiku inet6 route delete command failed&quot;);</span=
><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-#else  /*=
 if defined(TARGET_LINUX) */</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+#else  /* if defined(ROUTE_NET_API) */</span><br><span>     msg(M_=
FATAL,</span><br><span>         &quot;Sorry, but I don&#39;t know how to do=
 &#39;route ipv6&#39; commands on this operating system=2E  Try putting you=
r routes in a --route-down script&quot;);</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-#endif /* if defined(TARGET_LINUX) */</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+#endif /* if defined(ROUTE_NET_API) *=
/</span><br><span> </span><br><span>     argv_free(&amp;argv);</span><br><s=
pan>     gc_free(&amp;gc);</span><br></pre><p>To view, visit <a href=3D"htt=
ps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2154?usp=3Demail">change 2154</a>=
=2E To unsubscribe, or for help writing mail filters, visit <a href=3D"http=
s://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div it=
emscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itempr=
op=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D=
"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2154?usp=3Demail"/=
><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=
=3D"display:none"> Gerrit-MessageType: merged </div>
<div style=3D"display:=
none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-B=
ranch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I601454=
a511c9aac4f37d8629b1692266cdbd6885 </div>
<div style=3D"display:none"> Gerr=
it-Change-Number: 2154 </div>
<div style=3D"display:none"> Gerrit-PatchSet:=
 9 </div>
<div style=3D"display:none"> Gerrit-Owner: R=C4=83zvan Cojocaru &=
lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Rev=
iewer: Antonio Quartulli &lt;antonio@mandelbit=2Ecom&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Gert Doerin=
g &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerri=
t-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
=

</body></html>
--/wOMJekpLsk=--


--===============4664111959511436836==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4664111959511436836==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4664111959511436836==--

