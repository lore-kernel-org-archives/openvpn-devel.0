Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00DEE606A325
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 04:24:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=a7Uom8vL;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=ee7yeefY;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=dLy0iQAk;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=YQvYoSTD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Gnw9S84XL+m+d5DyvRUGdrBrsZPSxTlBYRMJCDyLZJc=; b=a7Uom8vL1xeaudcghXbgIUrYwa
	JiHA+pebyZPkygWx2nTbrsxA67wj6B/hEjq6//wKAsTMqVHPn9D94Mtz4VzKER9lC+zhQOzUDVYC9
	9IIdQ+yL9BRQiw9YgulG0t7vn9NkEFZFL0dgbE6UrspOvgB9Cjn6/19TmniOecTH/6sU=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xXswP-000000003nt-2uxk;
	Mon, 30 Nov 2026 04:24:37 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xXswN-000000003nk-2sIS
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 04:24:35 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=UlG0E3IZuv74VwjIhcjyOt+SluwEadwdfEN+desLYFU=; b=ee7yeefYoQK/rYn/5qeV+o8UK2
 RWdUBsiAcXBMNUlHjPjM1R8RNqH1I5WdTlybTvWHS/2P+FMxGp2aK00xTMM2/UC8QgMMRxNrfxpIW
 pWpKS52tDv3NjHzp1ni4r81RBhIfXnDmggFaZR/KYfLSXxcrtUFH5YjZbx9/8QRxILEM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=UlG0E3IZuv74VwjIhcjyOt+SluwEadwdfEN+desLYFU=; b=dLy0iQAkAgroXPBMIVY9RIBigk
 dvBtsWzR+X9iNk3m68XIRYZHrvHEQBxfFTHrtNtw2K0Cz37+mFF2Z6gJO/Erb41f/Z3CN60qHnROw
 Rqiekgyq9BkYkSZf34fISaT5lUGZ6TT/BdemvH20lfd+PU5lMk8jSiyIeOd793bOtzf4=;
Received: from mail-wm1-f43.google.com ([209.85.128.43])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xXswK-000000000N7-3D2z for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 04:24:35 +0000
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4bb5b8ef642so82758005e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 29 Nov 2026 20:24:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796012666; x=1796617466; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=UlG0E3IZuv74VwjIhcjyOt+SluwEadwdfEN+desLYFU=;
 b=YQvYoSTDFXym/cs/lF1/UyAHaRXV+qJtXt0KMuSCo05y5uId+XuALI72C4wlaS7FL0
 lzaK2sQZvSZX8z0kIHdsC0IRn1W2s6mXYlo/PyhWhL7TstesYMx+EtEoIO6QuzRe/eoK
 6U3ipbIjfThdBHEUuXD4OfEEC81hUzksOOkwkYZ/Qzw47nON69fPQurhy3M6J2YgcpOq
 6324WBegFycu6CnuB4CQb1g151E1NrEm1FjnPoF7OjhyYUGrDkhMwa3enM08ycyuIBjN
 vfklDGL91gV2rl6GZ9RkkygZPLJZTxNY4ASn2mG8+r6yWlJNre7t9cxyi2nnJ98yW2ou
 uVwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796012666; x=1796617466;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=UlG0E3IZuv74VwjIhcjyOt+SluwEadwdfEN+desLYFU=;
 b=CEjJ6lWyvugtuMAt/XRu+OlVrXtI2J6RBDs8sgwKjPl0rxrs8sEd8DY6rMMcY3xlkk
 6PPf69lqiOzD+GBXmdNkWbW+TiTm1ZTha+IbYmHooPSsQBpSM4+qW74f7V+Ye/sLzBBU
 bPN5CKjNNhaph0EghW4QgrG2T0r11jUe2PA41mCra8OTbijbP++HRFIfqXUE28e5nC6i
 vK6U4nPZ/cIVG8O9y0eXy65dV5eYA+e26pRK/OFKnTiqADB1ZKHnHAdDmbvgj9KRvifm
 L5/9zDBEHAvRHQ1WlZqkUBP1s0lGSJ98NDHRfTTyemiAqbsdIOtTaZbWhIMlVgj4eeIW
 xywQ==
X-Gm-Message-State: APuU4Z+GMKO48BTZpEUfCXFfa6osUg3ViVFWy0vju5xrx3zQ80fy/tFE
 f5Peu+nXRFwqGUB0Vo+k7K/g82VRMe2tAYHSmBuUjhhVO3tKMoiQ3ayOW5/2t0QI1J5adc9DplU
 d4XbWi2VVNdkduXmjceLNn/oFxDePrlGZSPNotlaDMQvf9HrPFgucL/xpy2KNM2mY/tC5
X-Gm-Gg: AZFdTZd1TvhCZ/1Ug78knVfLb9/gM7cckIwBwo7GtTjXgI7eOpkOVS55hKHnxy0Fevu
 ObuPFwx9ZgNbOH/Q2pRuBsHGkB4iQG50n0kyjL5jxdpdlcLSMDwhXkciE5WMWF2sgvYVKoT94ne
 ibTxOArxWwVrDPZIvn0jWw++zOsWNiiphHv2ZgwydthvQOb4UKFkKnMse8EDP/RMdWNwjDoccdq
 JqHSHm8qUOWbkCLMHTNV5/wssjXeWHmdgRgp1NjHY8GGK3WXKX5nslXIcNw97jAxKRKXSxnjfmY
 bjxJWJqYRl/UzH9yIDDVArMpnOMyWURm4zPaQF2wzRQB9xfcfhv6+AKuJ4+B6HLtsYf0UkopyZb
 w7otEYo0Tqxpy4h9xkS+Q592UFD0+Cjq/tni3tCXDua1E7NJeGexq8MzgnunnPogZIJ+6nX56qj
 gsnx77e2UTWEmtYufzMdJuaGGbtzw/HdgQq8yLHIUIwcwb4gvuUAXZRtuYhgoo2zEwz6T+cPAHE
 EsrvLGqxBshCmv/8sEjFAXjDBcuAU+Ygdhmp/F/C0GG5Fymli5P+8QZMAa3bc1fBz4ybUKFeSlv
 CumdEr/BNh2sqkLNBtwhjHPOhXlxD3WBzr4mPLnCTgoqYBAN2+TYOY4S2JAUhpe5Ax+iuR3MwSG
 +gXa1Ih+KPZnWU8WSF5zlXkIBOgTww7Goe3jkQXZzXzvn2hNletAGeaLrp0Qkasr6udb959iM2v
 XiPL80e9FbV4uN8pI=
X-Received: by 2002:a05:600c:3b0e:b0:4a1:efba:511 with SMTP id
 5b1f17b1804b1-4bb8882508emr681577875e9.35.1796012665911; 
 Sun, 29 Nov 2026 20:24:25 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb9067846esm656116605e9.4.2026.11.29.20.24.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 20:24:25 -0800 (PST)
X-Google-Original-From: "Gianmarco De Gregori (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 04:24:21 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Iebd0a97029c53e210641adecd754e31444c5b398
X-Gerrit-Change-Number: 2226
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2226?usp=email>
X-Gerrit-Commit: b41dd667a5ab80d01c805a693fefc70fb224fd8a
In-Reply-To: <gerrit.1795171307000.Iebd0a97029c53e210641adecd754e31444c5b398@gerrit.openvpn.net>
References: <gerrit.1795171307000.Iebd0a97029c53e210641adecd754e31444c5b398@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk1MTcxMzA3MDAwLkllYmQwYTk3MDI5YzUzZTIxMDY0MWFkZWNkNzU0ZTMxNDQ0YzViMzk4QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <fac6f25e6fce5dfe2e384e01bda8df28bdee8548-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xXswK-000000000N7-3D2z
Subject: [Openvpn-devel] [L] Change in openvpn[master]: Keep MPTCP subflows
 out of the tunnel
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Gianmarco De Gregori \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: gianmarco@mandelbit.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, antonio@mandelbit.com
Cc: "Gianmarco De Gregori \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============2153920172702511731=="
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2153920172702511731==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="BWq9UNt+Ffg="; charset=UTF-8

--BWq9UNt+Ffg=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Antonio Quartulli, Arne Schwabe=2E

H=
ello Antonio Quartulli, Arne Schwabe, 

I'd like you to reexamine a change=
=2E Please visit

    https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2226?usp=
=3Demail

to look at the new patch set (#2)=2E

The following approvals got=
 outdated and were removed:
Code-Review-1 by Antonio Quartulli


Change sub=
ject: Keep MPTCP subflows out of the tunnel
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

Keep MPTCP subflows out of the tunnel

With=
 --mptcp, a subflow towards an address announced by the server
(MPTCP ADD_A=
DDR) follows the routing table like any other connection=2E
When that addre=
ss is covered by routes into the tunnel, e=2Eg=2E with
--redirect-gateway, =
which only excludes the --remote address, the
subflow is routed into the tu=
nnel it belongs to=2E The server drops its
packets because of their source =
address, so whenever MPTCP schedules
data on that subflow, the whole connec=
tion stalls until the subflow's
retransmission timeout expires, and the tim=
eout doubles every time=2E

Such subflows are established right after the c=
onnection, while with
--pull the routes are added only at the end of the ha=
ndshake=2E When the
route lists are initialized, the peers reported by MPTC=
P_SUBFLOW_ADDRS
are routed like the --remote address, so the subflows never=
 enter the
tunnel=2E Addresses announced after that are not covered=2E

SOL=
_MPTCP is defined when the libc headers lack it (musl, older glibc)=2E

Cha=
nge-Id: Iebd0a97029c53e210641adecd754e31444c5b398
Signed-off-by: Gianmarco =
De Gregori <gianmarco@mandelbit=2Ecom>
---
M CMakeLists=2Etxt
M config=2Eh=
=2Ecmake=2Ein
M configure=2Eac
M doc/man-sections/link-options=2Erst
M src/=
openvpn/init=2Ec
M src/openvpn/route=2Ec
M src/openvpn/route=2Eh
M src/open=
vpn/syshead=2Eh
M tests/unit_tests/openvpn/test_route=2Ec
9 files changed, =
308 insertions(+), 30 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2Ene=
t:29418/openvpn refs/changes/26/2226/2

diff --git a/CMakeLists=2Etxt b/CMa=
keLists=2Etxt
index c6dcf65=2E=2E0a8fbb7 100644
--- a/CMakeLists=2Etxt
+++ =
b/CMakeLists=2Etxt
@@ -222,6 +222,7 @@
 if (HAVE_SYS_EPOLL_H)
     check_sy=
mbol_exists(epoll_create sys/epoll=2Eh HAVE_EPOLL_CREATE)
 endif()
+check_i=
nclude_files(linux/mptcp=2Eh HAVE_LINUX_MPTCP_H)
 check_include_files(syslo=
g=2Eh HAVE_SYSLOG_H)
 if (HAVE_SYSLOG_H)
     check_symbol_exists(openlog s=
yslog=2Eh HAVE_OPENLOG)
diff --git a/config=2Eh=2Ecmake=2Ein b/config=2Eh=
=2Ecmake=2Ein
index f7818cf=2E=2E45e0da9 100644
--- a/config=2Eh=2Ecmake=2E=
in
+++ b/config=2Eh=2Ecmake=2Ein
@@ -285,6 +285,9 @@
 /* Define to 1 if you=
 have the <sys/epoll=2Eh> header file=2E */
 #cmakedefine HAVE_SYS_EPOLL_H
=
 
+/* Define to 1 if you have the <linux/mptcp=2Eh> header file=2E */
+#cma=
kedefine HAVE_LINUX_MPTCP_H
+
 /* Define to 1 if you have the <sys/inotify=
=2Eh> header file=2E */
 #cmakedefine HAVE_SYS_INOTIFY_H
 
diff --git a/con=
figure=2Eac b/configure=2Eac
index 05fa964=2E=2E5acca3b 100644
--- a/config=
ure=2Eac
+++ b/configure=2Eac
@@ -458,6 +458,7 @@
 	syslog=2Eh pwd=2Eh grp=
=2Eh \
 	sys/sockio=2Eh sys/uio=2Eh \
 	poll=2Eh sys/epoll=2Eh err=2Eh \
+	=
linux/mptcp=2Eh \
 ])
 
 SOCKET_INCLUDES=3D"
diff --git a/doc/man-sections/=
link-options=2Erst b/doc/man-sections/link-options=2Erst
index eacb0a3=2E=
=2E0ffdc53 100644
--- a/doc/man-sections/link-options=2Erst
+++ b/doc/man-s=
ections/link-options=2Erst
@@ -156,6 +156,12 @@
   kernel (``ip mptcp endpo=
int``); without them the connection uses a
   single subflow=2E
 
+  With `=
`--pull`` (implied by ``--client``), addresses announced by the
+  server (=
MPTCP ADD_ADDR) before the routes are added are routed like the
+  ``--remo=
te`` address=2E An address announced later has to be excluded from
+  the t=
unnel manually, e=2Eg=2E with
+  ``--route address 255=2E255=2E255=2E255 ne=
t_gateway``=2E
+
   This option is only supported on Linux=2E If an MPTCP s=
ocket cannot be
   created, OpenVPN exits with an error=2E ``--mptcp`` disa=
bles data channel
   offload, and ``--mtu-disc`` has no effect on MPTCP con=
nections=2E
diff --git a/src/openvpn/init=2Ec b/src/openvpn/init=2Ec
index =
49fcaf6=2E=2Eece3021 100644
--- a/src/openvpn/init=2Ec
+++ b/src/openvpn/in=
it=2Ec
@@ -57,6 +57,10 @@
 #include "resolve=2Eh"
 #include "acc=2Eh"
 
+#i=
f defined(TARGET_LINUX) && defined(HAVE_LINUX_MPTCP_H)
+#include <linux/mpt=
cp=2Eh>
+#endif
+
 #include "memdbg=2Eh"
 
 
@@ -1697,6 +1701,62 @@
     c-=
>c1=2Etuntap_owned =3D true;
 }
 
+#if defined(TARGET_LINUX) && !defined(TA=
RGET_ANDROID) && defined(MPTCP_SUBFLOW_ADDRS)
+static void
+do_init_mptcp_s=
ubflow_routes(struct context *c)
+{
+    const struct link_socket *sock =3D=
 c->c2=2Elink_sockets[0];
+    if (!(sock->sockflags & SF_MPTCP))
+    {
+ =
       return;
+    }
+
+    /* query the number of subflows to size the bu=
ffer */
+    struct mptcp_subflow_data hdr =3D {
+        =2Esize_subflow_d=
ata =3D sizeof(hdr),
+        =2Esize_user =3D sizeof(struct mptcp_subflow_=
addrs),
+    };
+    socklen_t len =3D sizeof(hdr);
+    if (getsockopt(soc=
k->sd, SOL_MPTCP, MPTCP_SUBFLOW_ADDRS, &hdr, &len) !=3D 0
+        || hdr=
=2Esize_user !=3D sizeof(struct mptcp_subflow_addrs) || hdr=2Enum_subflows =
=3D=3D 0)
+    {
+        return;
+    }
+
+    struct
+    {
+        stru=
ct mptcp_subflow_data d;
+        struct mptcp_subflow_addrs a[];
+    } *s=
f;
+    struct gc_arena gc =3D gc_new();
+    const size_t size =3D sizeof(=
*sf) + hdr=2Enum_subflows * sizeof(sf->a[0]);
+    sf =3D gc_malloc(size, t=
rue, &gc);
+    sf->d=2Esize_subflow_data =3D sizeof(sf->d);
+    sf->d=2Es=
ize_user =3D sizeof(sf->a[0]);
+    len =3D (socklen_t)size;
+    if (getso=
ckopt(sock->sd, SOL_MPTCP, MPTCP_SUBFLOW_ADDRS, sf, &len) =3D=3D 0
+       =
 && len >=3D sizeof(sf->d))
+    {
+        const size_t n =3D (len - sizeo=
f(sf->d)) / sizeof(sf->a[0]);
+        for (size_t i =3D 0; i < n; i++)
+  =
      {
+            const struct mptcp_subflow_addrs *a =3D &sf->a[i];
+  =
          if (a->sin_remote=2Esin_family =3D=3D AF_INET && c->c1=2Eroute_li=
st)
+            {
+                route_list_add_extra_remote(c->c1=2Erou=
te_list,
+                                            ntohl(a->sin_remote=
=2Esin_addr=2Es_addr));
+            }
+            else if (a->sin6_remote=
=2Esin6_family =3D=3D AF_INET6 && c->c1=2Eroute_ipv6_list)
+            {
+=
                route_ipv6_list_add_extra_remote(c->c1=2Eroute_ipv6_list,
+=
                                                 &a->sin6_remote=2Esin6_add=
r);
+            }
+        }
+    }
+    gc_free(&gc);
+}
+#endif
+
 /*
  =
* Open tun/tap device, ifconfig, call up script, etc=2E
  */
@@ -1853,6 +19=
13,9 @@
             do_init_route_ipv6_list(&c->options, c->c1=2Eroute_ipv=
6_list,
                                     &c->c2=2Elink_sockets[0]->info=
, c->c2=2Ees, &c->net_ctx);
         }
+#if defined(TARGET_LINUX) && !defin=
ed(TARGET_ANDROID) && defined(MPTCP_SUBFLOW_ADDRS)
+        do_init_mptcp_s=
ubflow_routes(c);
+#endif
 
         /* do ifconfig */
         if (!ifconf=
ig_noexec_enabled(c) && ifconfig_order(c->c1=2Etuntap) =3D=3D IFCONFIG_BEFO=
RE_TUN_OPEN)
diff --git a/src/openvpn/route=2Ec b/src/openvpn/route=2Ec
ind=
ex 82cb7f0=2E=2Ea7d569e 100644
--- a/src/openvpn/route=2Ec
+++ b/src/openvp=
n/route=2Ec
@@ -742,6 +742,38 @@
     return false;
 }
 
+static bool
+add_=
remote_host_route_ipv6(struct route_ipv6_list *rl6, const struct in6_addr *=
host)
+{
+    if ((rl6->rgi6=2Eflags & (RGI_ADDR_DEFINED | RGI_IFACE_DEFINE=
D))
+        !=3D (RGI_ADDR_DEFINED | RGI_IFACE_DEFINED))
+    {
+        r=
eturn false;
+    }
+
+    struct route_ipv6 *r6;
+    ALLOC_OBJ_CLEAR_GC(r=
6, struct route_ipv6, &rl6->gc);
+
+    r6->network =3D *host;
+    r6->net=
bits =3D 128;
+    if (!(rl6->rgi6=2Eflags & RGI_ON_LINK))
+    {
+        =
r6->gateway =3D rl6->rgi6=2Egateway=2Eaddr_ipv6;
+    }
+    r6->metric =3D=
 1;
+    r6->table_id =3D NET_ROUTE_TABLE_DEFAULT;
+#ifdef _WIN32
+    r6->=
adapter_index =3D rl6->rgi6=2Eadapter_index;
+#else
+    r6->iface =3D rl6-=
>rgi6=2Eiface;
+#endif
+    r6->flags =3D RT_DEFINED | RT_METRIC_DEFINED;
+=

+    r6->next =3D rl6->routes_ipv6;
+    rl6->routes_ipv6 =3D r6;
+    ret=
urn true;
+}
+
 bool
 init_route_ipv6_list(struct route_ipv6_list *rl6, con=
st struct route_ipv6_option_list *opt6,
                      const char *r=
emote_endpoint, int default_metric,
@@ -840,37 +872,10 @@
     }
 
     /* =
add VPN server host route if needed */
-    if (need_remote_ipv6_route)
+  =
  if (need_remote_ipv6_route && !add_remote_host_route_ipv6(rl6, remote_hos=
t_ipv6))
     {
-        if ((rl6->rgi6=2Eflags & (RGI_ADDR_DEFINED | RGI_I=
FACE_DEFINED))
-            =3D=3D (RGI_ADDR_DEFINED | RGI_IFACE_DEFINED))
=
-        {
-            struct route_ipv6 *r6;
-            ALLOC_OBJ_CLEAR=
_GC(r6, struct route_ipv6, &rl6->gc);
-
-            r6->network =3D *remot=
e_host_ipv6;
-            r6->netbits =3D 128;
-            if (!(rl6->rgi6=
=2Eflags & RGI_ON_LINK))
-            {
-                r6->gateway =3D rl=
6->rgi6=2Egateway=2Eaddr_ipv6;
-            }
-            r6->metric =3D 1=
;
-            r6->table_id =3D NET_ROUTE_TABLE_DEFAULT;
-#ifdef _WIN32
-  =
          r6->adapter_index =3D rl6->rgi6=2Eadapter_index;
-#else
-        =
    r6->iface =3D rl6->rgi6=2Eiface;
-#endif
-            r6->flags =3D RT_=
DEFINED | RT_METRIC_DEFINED;
-
-            r6->next =3D rl6->routes_ipv6;
=
-            rl6->routes_ipv6 =3D r6;
-        }
-        else
-        {
-=
            msg(M_WARN,
-                "ROUTE6: IPv6 route overlaps with =
IPv6 remote address, but could not determine IPv6 gateway address + interfa=
ce, expect failure\n");
-        }
+        msg(M_WARN,
+            "ROUTE=
6: IPv6 route overlaps with IPv6 remote address, but could not determine IP=
v6 gateway address + interface, expect failure\n");
     }
 
     gc_free(&=
gc);
@@ -943,6 +948,65 @@
     }
 }
 
+#if defined(TARGET_LINUX) && !define=
d(TARGET_ANDROID)
+void
+route_list_add_extra_remote(struct route_list *rl,=
 in_addr_t host)
+{
+    if (!(rl->flags & RG_ENABLE)
+        || ((rl->spe=
c=2Eflags & RTSA_REMOTE_HOST) && host =3D=3D rl->spec=2Eremote_host)
+     =
   || test_local_addr(host, &rl->rgi) =3D=3D TLA_LOCAL)
+    {
+        ret=
urn;
+    }
+
+    struct gc_arena gc =3D gc_new();
+    if (add_bypass_add=
ress(&rl->spec=2Ebypass, host))
+    {
+        msg(M_INFO, "ROUTE: %s is r=
outed like the remote host", print_in_addr_t(host, 0, &gc));
+    }
+    el=
se
+    {
+        msg(M_WARN, "ROUTE: no room for bypass route to %s", pri=
nt_in_addr_t(host, 0, &gc));
+    }
+    gc_free(&gc);
+}
+
+void
+route_ip=
v6_list_add_extra_remote(struct route_ipv6_list *rl6, const struct in6_addr=
 *host)
+{
+    if ((rl6->spec_flags & RTSA_REMOTE_HOST) && IN6_ARE_ADDR_EQ=
UAL(host, &rl6->remote_host_ipv6))
+    {
+        return;
+    }
+
+    bo=
ol overlap =3D false;
+    for (const struct route_ipv6 *r6 =3D rl6->routes=
_ipv6; r6; r6 =3D r6->next)
+    {
+        if (r6->netbits =3D=3D 128 && I=
N6_ARE_ADDR_EQUAL(&r6->network, host))
+        {
+            return;
+   =
     }
+        overlap =3D overlap || ipv6_net_contains_host(&r6->network,=
 r6->netbits, host);
+    }
+    if (!overlap)
+    {
+        return;
+   =
 }
+
+    struct gc_arena gc =3D gc_new();
+    if (add_remote_host_route_i=
pv6(rl6, host))
+    {
+        msg(M_INFO, "ROUTE6: %s is routed like the =
remote host", print_in6_addr(*host, 0, &gc));
+    }
+    else
+    {
+    =
    msg(M_WARN, "ROUTE6: could not determine IPv6 gateway address + interfa=
ce for %s",
+            print_in6_addr(*host, 0, &gc));
+    }
+    gc_fre=
e(&gc);
+}
+#endif /* if defined(TARGET_LINUX) && !defined(TARGET_ANDROID) =
*/
+
 static bool
 redirect_default_route_to_vpn(struct route_list *rl, con=
st struct tuntap *tt, unsigned int flags,
                               co=
nst struct env_set *es, openvpn_net_ctx_t *ctx)
diff --git a/src/openvpn/ro=
ute=2Eh b/src/openvpn/route=2Eh
index 0d33d36=2E=2E4e585c8 100644
--- a/src=
/openvpn/route=2Eh
+++ b/src/openvpn/route=2Eh
@@ -311,6 +311,19 @@
       =
         const struct route_gateway_info *rgi, const struct env_set *es,
  =
              openvpn_net_ctx_t *ctx);
 
+#if defined(TARGET_LINUX) && !def=
ined(TARGET_ANDROID)
+/**
+ * Route @p host like the remote host: via the o=
riginal default gateway when
+ * it would otherwise be routed into the tunn=
el=2E
+ */
+void route_list_add_extra_remote(struct route_list *rl, in_addr=
_t host);
+
+/**
+ * IPv6 counterpart of route_list_add_extra_remote()=2E
+=
 */
+void route_ipv6_list_add_extra_remote(struct route_ipv6_list *rl6, con=
st struct in6_addr *host);
+#endif
+
 void add_route_to_option_list(struct =
route_option_list *l, const char *network, const char *netmask,
           =
                    const char *gateway, const char *metric, int table_id);=

 
diff --git a/src/openvpn/syshead=2Eh b/src/openvpn/syshead=2Eh
index 127=
41f1=2E=2E32ee174 100644
--- a/src/openvpn/syshead=2Eh
+++ b/src/openvpn/sy=
shead=2Eh
@@ -402,6 +402,10 @@
 #define IPPROTO_MPTCP 262
 #endif
 
+#if de=
fined(TARGET_LINUX) && !defined(SOL_MPTCP)
+#define SOL_MPTCP 284
+#endif
+=

 /*
  * Define type sa_family_t if it isn't defined in the socket headers
=
  */
diff --git a/tests/unit_tests/openvpn/test_route=2Ec b/tests/unit_test=
s/openvpn/test_route=2Ec
index 3cfee9b=2E=2Ef240a63 100644
--- a/tests/unit=
_tests/openvpn/test_route=2Ec
+++ b/tests/unit_tests/openvpn/test_route=2Ec=

@@ -166,11 +166,134 @@
     assert_clear_host_bits("2001:db8::1", 0, "::")=
;
 }
 
+#if defined(TARGET_LINUX) && !defined(TARGET_ANDROID)
+static in_ad=
dr_t
+ip4(const char *s)
+{
+    in_addr_t a;
+    assert_int_equal(inet_pt=
on(AF_INET, s, &a), 1);
+    return ntohl(a);
+}
+
+static void
+test_route=
_list_add_extra_remote(void **state)
+{
+    struct route_list rl;
+    CLE=
AR(rl);
+    rl=2Eflags =3D RG_ENABLE;
+    rl=2Espec=2Eflags =3D RTSA_REMO=
TE_HOST;
+    rl=2Espec=2Eremote_host =3D ip4("192=2E0=2E2=2E1");
+    rl=
=2Ergi=2Eflags =3D RGI_ADDR_DEFINED | RGI_NETMASK_DEFINED | RGI_IFACE_DEFIN=
ED;
+    rl=2Ergi=2Egateway=2Eaddr =3D ip4("10=2E0=2E1=2E1");
+    rl=2Ergi=
=2Egateway=2Enetmask =3D ip4("255=2E255=2E255=2E0");
+
+    /* the remote h=
ost and on-link addresses are skipped */
+    route_list_add_extra_remote(&=
rl, ip4("192=2E0=2E2=2E1"));
+    route_list_add_extra_remote(&rl, ip4("10=
=2E0=2E1=2E7"));
+    assert_int_equal(rl=2Espec=2Ebypass=2En_bypass, 0);
+=

+    /* added once */
+    route_list_add_extra_remote(&rl, ip4("198=2E51=
=2E100=2E1"));
+    route_list_add_extra_remote(&rl, ip4("198=2E51=2E100=2E=
1"));
+    assert_int_equal(rl=2Espec=2Ebypass=2En_bypass, 1);
+    assert_=
int_equal(rl=2Espec=2Ebypass=2Ebypass[0], ip4("198=2E51=2E100=2E1"));
+
+  =
  /* full bypass list */
+    for (in_addr_t a =3D ip4("198=2E51=2E100=2E2"=
); rl=2Espec=2Ebypass=2En_bypass < N_ROUTE_BYPASS; a++)
+    {
+        rou=
te_list_add_extra_remote(&rl, a);
+    }
+    route_list_add_extra_remote(&=
rl, ip4("198=2E51=2E100=2E100"));
+    assert_int_equal(rl=2Espec=2Ebypass=
=2En_bypass, N_ROUTE_BYPASS);
+    assert_int_not_equal(rl=2Espec=2Ebypass=
=2Ebypass[N_ROUTE_BYPASS - 1], ip4("198=2E51=2E100=2E100"));
+
+    /* noth=
ing without --redirect-gateway */
+    CLEAR(rl=2Espec=2Ebypass);
+    rl=
=2Eflags =3D 0;
+    route_list_add_extra_remote(&rl, ip4("198=2E51=2E100=
=2E1"));
+    assert_int_equal(rl=2Espec=2Ebypass=2En_bypass, 0);
+}
+
+sta=
tic void
+add_test_route_ipv6(struct route_ipv6_list *rl6, const char *netw=
ork, unsigned int netbits)
+{
+    struct route_ipv6 *r6;
+    ALLOC_OBJ_CL=
EAR_GC(r6, struct route_ipv6, &rl6->gc);
+    assert_int_equal(inet_pton(AF=
_INET6, network, &r6->network), 1);
+    r6->netbits =3D netbits;
+    r6->=
next =3D rl6->routes_ipv6;
+    rl6->routes_ipv6 =3D r6;
+}
+
+static int
+=
count_routes_ipv6(const struct route_ipv6_list *rl6)
+{
+    int n =3D 0;
+=
    for (const struct route_ipv6 *r6 =3D rl6->routes_ipv6; r6; r6 =3D r6->n=
ext)
+    {
+        n++;
+    }
+    return n;
+}
+
+static void
+test_rou=
te_ipv6_list_add_extra_remote(void **state)
+{
+    struct route_ipv6_list =
rl6;
+    struct in6_addr host, gateway;
+
+    CLEAR(rl6);
+    rl6=2Egc =
=3D gc_new();
+    rl6=2Espec_flags =3D RTSA_REMOTE_HOST;
+    assert_int_e=
qual(inet_pton(AF_INET6, "2001:db8:1::1", &rl6=2Eremote_host_ipv6), 1);
+  =
  rl6=2Ergi6=2Eflags =3D RGI_ADDR_DEFINED | RGI_IFACE_DEFINED;
+    assert_=
int_equal(inet_pton(AF_INET6, "fd00:1::1", &gateway), 1);
+    rl6=2Ergi6=
=2Egateway=2Eaddr_ipv6 =3D gateway;
+    strlcpy(rl6=2Ergi6=2Eiface, "eth0"=
, sizeof(rl6=2Ergi6=2Eiface));
+    add_test_route_ipv6(&rl6, "2000::", 3);=

+
+    /* the remote host is skipped */
+    route_ipv6_list_add_extra_rem=
ote(&rl6, &rl6=2Eremote_host_ipv6);
+    assert_int_equal(count_routes_ipv6=
(&rl6), 1);
+
+    /* not routed into the tunnel */
+    assert_int_equal(i=
net_pton(AF_INET6, "fd00:2::1", &host), 1);
+    route_ipv6_list_add_extra_=
remote(&rl6, &host);
+    assert_int_equal(count_routes_ipv6(&rl6), 1);
+
+=
    /* added once, as a host route via the original gateway */
+    assert_=
int_equal(inet_pton(AF_INET6, "2001:db8:2::1", &host), 1);
+    route_ipv6_=
list_add_extra_remote(&rl6, &host);
+    route_ipv6_list_add_extra_remote(&=
rl6, &host);
+    assert_int_equal(count_routes_ipv6(&rl6), 2);
+
+    cons=
t struct route_ipv6 *r6 =3D rl6=2Eroutes_ipv6;
+    assert_memory_equal(&r6=
->network, &host, sizeof(host));
+    assert_int_equal(r6->netbits, 128);
+=
    assert_int_equal(r6->table_id, NET_ROUTE_TABLE_DEFAULT);
+    assert_me=
mory_equal(&r6->gateway, &gateway, sizeof(gateway));
+    assert_string_equ=
al(r6->iface, "eth0");
+    assert_int_equal(r6->flags, RT_DEFINED | RT_MET=
RIC_DEFINED);
+
+    /* nothing without the original gateway */
+    rl6=2E=
rgi6=2Eflags =3D 0;
+    assert_int_equal(inet_pton(AF_INET6, "2001:db8:3::=
1", &host), 1);
+    route_ipv6_list_add_extra_remote(&rl6, &host);
+    as=
sert_int_equal(count_routes_ipv6(&rl6), 2);
+
+    gc_free(&rl6=2Egc);
+}
+=
#endif
+
 static const struct CMUnitTest route_test_list[] =3D {
     cmock=
a_unit_test(test_is_special_addr),
     cmocka_unit_test(test_netmask_to_ne=
tbits),
     cmocka_unit_test(test_netmask_to_netbits2),
     cmocka_unit_t=
est(test_route_ipv6_clear_host_bits),
+#if defined(TARGET_LINUX) && !define=
d(TARGET_ANDROID)
+    cmocka_unit_test(test_route_list_add_extra_remote),
=
+    cmocka_unit_test(test_route_ipv6_list_add_extra_remote),
+#endif
 };
 =

 int

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2226?u=
sp=3Demail
To unsubscribe, or for help writing mail filters, visit https://=
gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newpatchse=
t
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Iebd0a970=
29c53e210641adecd754e31444c5b398
Gerrit-Change-Number: 2226
Gerrit-PatchSet=
: 2
Gerrit-Owner: Gianmarco De Gregori <gianmarco@mandelbit=2Ecom>
Gerrit-R=
eviewer: Antonio Quartulli <antonio@mandelbit=2Ecom>
Gerrit-Reviewer: Arne =
Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-deve=
l@lists=2Esourceforge=2Enet>
Gerrit-Attention: Antonio Quartulli <antonio@m=
andelbit=2Ecom>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>=


--BWq9UNt+Ffg=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Antonio Quartulli, Arne Schwabe=2E </p>
<p>Gianmarco =
De Gregori <strong>uploaded patch set #2</strong> to this change=2E</p><p><=
a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2226?usp=3Demail">View=
 Change</a></p><p>The following approvals got outdated and were removed:
Co=
de-Review-1 by Antonio Quartulli</p><pre class=3D"blocks" style=3D"font-fam=
ily: monospace,monospace; white-space: pre-wrap;">Keep MPTCP subflows out o=
f the tunnel<br><br>With --mptcp, a subflow towards an address announced by=
 the server<br>(MPTCP ADD_ADDR) follows the routing table like any other co=
nnection=2E<br>When that address is covered by routes into the tunnel, e=2E=
g=2E with<br>--redirect-gateway, which only excludes the --remote address, =
the<br>subflow is routed into the tunnel it belongs to=2E The server drops =
its<br>packets because of their source address, so whenever MPTCP schedules=
<br>data on that subflow, the whole connection stalls until the subflow&#39=
;s<br>retransmission timeout expires, and the timeout doubles every time=2E=
<br><br>Such subflows are established right after the connection, while wit=
h<br>--pull the routes are added only at the end of the handshake=2E When t=
he<br>route lists are initialized, the peers reported by MPTCP_SUBFLOW_ADDR=
S<br>are routed like the --remote address, so the subflows never enter the<=
br>tunnel=2E Addresses announced after that are not covered=2E<br><br>SOL_M=
PTCP is defined when the libc headers lack it (musl, older glibc)=2E<br><br=
>Change-Id: Iebd0a97029c53e210641adecd754e31444c5b398<br>Signed-off-by: Gia=
nmarco De Gregori &lt;gianmarco@mandelbit=2Ecom&gt;<br>---<br>M CMakeLists=
=2Etxt<br>M config=2Eh=2Ecmake=2Ein<br>M configure=2Eac<br>M doc/man-sectio=
ns/link-options=2Erst<br>M src/openvpn/init=2Ec<br>M src/openvpn/route=2Ec<=
br>M src/openvpn/route=2Eh<br>M src/openvpn/syshead=2Eh<br>M tests/unit_tes=
ts/openvpn/test_route=2Ec<br>9 files changed, 308 insertions(+), 30 deletio=
ns(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: monospace,mo=
nospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:2941=
8/openvpn refs/changes/26/2226/2</pre><pre style=3D"font-family: monospace,=
monospace; white-space: pre-wrap;"><span>diff --git a/CMakeLists=2Etxt b/CM=
akeLists=2Etxt</span><br><span>index c6dcf65=2E=2E0a8fbb7 100644</span><br>=
<span>--- a/CMakeLists=2Etxt</span><br><span>+++ b/CMakeLists=2Etxt</span><=
br><span>@@ -222,6 +222,7 @@</span><br><span> if (HAVE_SYS_EPOLL_H)</span><=
br><span>     check_symbol_exists(epoll_create sys/epoll=2Eh HAVE_EPOLL_CRE=
ATE)</span><br><span> endif()</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+check_include_files(linux/mptcp=2Eh HAVE_LINUX_MPTCP_H)</span><br=
><span> check_include_files(syslog=2Eh HAVE_SYSLOG_H)</span><br><span> if (=
HAVE_SYSLOG_H)</span><br><span>     check_symbol_exists(openlog syslog=2Eh =
HAVE_OPENLOG)</span><br><span>diff --git a/config=2Eh=2Ecmake=2Ein b/config=
=2Eh=2Ecmake=2Ein</span><br><span>index f7818cf=2E=2E45e0da9 100644</span><=
br><span>--- a/config=2Eh=2Ecmake=2Ein</span><br><span>+++ b/config=2Eh=2Ec=
make=2Ein</span><br><span>@@ -285,6 +285,9 @@</span><br><span> /* Define to=
 1 if you have the &lt;sys/epoll=2Eh&gt; header file=2E */</span><br><span>=
 #cmakedefine HAVE_SYS_EPOLL_H</span><br><span> </span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+/* Define to 1 if you have the &lt;linux/mptcp=
=2Eh&gt; header file=2E */</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+#cmakedefine HAVE_LINUX_MPTCP_H</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+</span><br><span> /* Define to 1 if you have the &lt;sys=
/inotify=2Eh&gt; header file=2E */</span><br><span> #cmakedefine HAVE_SYS_I=
NOTIFY_H</span><br><span> </span><br><span>diff --git a/configure=2Eac b/co=
nfigure=2Eac</span><br><span>index 05fa964=2E=2E5acca3b 100644</span><br><s=
pan>--- a/configure=2Eac</span><br><span>+++ b/configure=2Eac</span><br><sp=
an>@@ -458,6 +458,7 @@</span><br><span> 	syslog=2Eh pwd=2Eh grp=2Eh \</span=
><br><span> 	sys/sockio=2Eh sys/uio=2Eh \</span><br><span> 	poll=2Eh sys/ep=
oll=2Eh err=2Eh \</span><br><span style=3D"color: hsl(120, 100%, 40%);">+	l=
inux/mptcp=2Eh \</span><br><span> ])</span><br><span> </span><br><span> SOC=
KET_INCLUDES=3D&quot;</span><br><span>diff --git a/doc/man-sections/link-op=
tions=2Erst b/doc/man-sections/link-options=2Erst</span><br><span>index eac=
b0a3=2E=2E0ffdc53 100644</span><br><span>--- a/doc/man-sections/link-option=
s=2Erst</span><br><span>+++ b/doc/man-sections/link-options=2Erst</span><br=
><span>@@ -156,6 +156,12 @@</span><br><span>   kernel (``ip mptcp endpoint`=
`); without them the connection uses a</span><br><span>   single subflow=2E=
</span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
 With ``--pull`` (implied by ``--client``), addresses announced by the</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+  server (MPTCP ADD_ADDR=
) before the routes are added are routed like the</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+  ``--remote`` address=2E An address announce=
d later has to be excluded from</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+  the tunnel manually, e=2Eg=2E with</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+  ``--route address 255=2E255=2E255=2E255 net_=
gateway``=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span>=
<br><span>   This option is only supported on Linux=2E If an MPTCP socket c=
annot be</span><br><span>   created, OpenVPN exits with an error=2E ``--mpt=
cp`` disables data channel</span><br><span>   offload, and ``--mtu-disc`` h=
as no effect on MPTCP connections=2E</span><br><span>diff --git a/src/openv=
pn/init=2Ec b/src/openvpn/init=2Ec</span><br><span>index 49fcaf6=2E=2Eece30=
21 100644</span><br><span>--- a/src/openvpn/init=2Ec</span><br><span>+++ b/=
src/openvpn/init=2Ec</span><br><span>@@ -57,6 +57,10 @@</span><br><span> #i=
nclude &quot;resolve=2Eh&quot;</span><br><span> #include &quot;acc=2Eh&quot=
;</span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
#if defined(TARGET_LINUX) &amp;&amp; defined(HAVE_LINUX_MPTCP_H)</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+#include &lt;linux/mptcp=2Eh&g=
t;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> #include &qu=
ot;memdbg=2Eh&quot;</span><br><span> </span><br><span> </span><br><span>@@ =
-1697,6 +1701,62 @@</span><br><span>     c-&gt;c1=2Etuntap_owned =3D true;<=
/span><br><span> }</span><br><span> </span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+#if defined(TARGET_LINUX) &amp;&amp; !defined(TARGET_ANDRO=
ID) &amp;&amp; defined(MPTCP_SUBFLOW_ADDRS)</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+static void</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+do_init_mptcp_subflow_routes(struct context *c)</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    const struct link_socket *sock =3D c-&gt;c2=
=2Elink_sockets[0];</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    if (!(sock-&gt;sockflags &amp; SF_MPTCP))</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        return;</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* query the number o=
f subflows to size the buffer */</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    struct mptcp_subflow_data hdr =3D {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        =2Esize_subflow_data =3D sizeof(h=
dr),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =2Esize=
_user =3D sizeof(struct mptcp_subflow_addrs),</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    };</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    socklen_t len =3D sizeof(hdr);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    if (getsockopt(sock-&gt;sd, SOL_MPTCP, MPTC=
P_SUBFLOW_ADDRS, &amp;hdr, &amp;len) !=3D 0</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        || hdr=2Esize_user !=3D sizeof(struct mptcp=
_subflow_addrs) || hdr=2Enum_subflows =3D=3D 0)</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+        return;</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        struct mptcp_subflow_data d;</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+        struct mptcp_subflow_=
addrs a[];</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    } *sf=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct gc_aren=
a gc =3D gc_new();</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   const size_t size =3D sizeof(*sf) + hdr=2Enum_subflows * sizeof(sf-&gt;a=
[0]);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    sf =3D gc_=
malloc(size, true, &amp;gc);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    sf-&gt;d=2Esize_subflow_data =3D sizeof(sf-&gt;d);</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    sf-&gt;d=2Esize_user =3D si=
zeof(sf-&gt;a[0]);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   len =3D (socklen_t)size;</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    if (getsockopt(sock-&gt;sd, SOL_MPTCP, MPTCP_SUBFLOW_ADDRS, sf,=
 &amp;len) =3D=3D 0</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
        &amp;&amp; len &gt;=3D sizeof(sf-&gt;d))</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        const size_t n =3D (len - sizeof(sf-&gt;d)) / sizeof=
(sf-&gt;a[0]);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   for (size_t i =3D 0; i &lt; n; i++)</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+            const struct mptcp_subflow_addrs *a =3D &amp;sf-&gt;a[=
i];</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            if (=
a-&gt;sin_remote=2Esin_family =3D=3D AF_INET &amp;&amp; c-&gt;c1=2Eroute_li=
st)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            {</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+                route_=
list_add_extra_remote(c-&gt;c1=2Eroute_list,</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+                                            ntohl(=
a-&gt;sin_remote=2Esin_addr=2Es_addr));</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+            }</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+            else if (a-&gt;sin6_remote=2Esin6_family =3D=3D A=
F_INET6 &amp;&amp; c-&gt;c1=2Eroute_ipv6_list)</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+            {</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+                route_ipv6_list_add_extra_remote(c-&gt=
;c1=2Eroute_ipv6_list,</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+                                                 &amp;a-&gt;sin6_remote=
=2Esin6_addr);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
       }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    gc_free(&amp;gc);</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+#endif</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+</span><br><span> /*</span><br><span>  * Open tun/tap device, if=
config, call up script, etc=2E</span><br><span>  */</span><br><span>@@ -185=
3,6 +1913,9 @@</span><br><span>             do_init_route_ipv6_list(&amp;c-=
&gt;options, c-&gt;c1=2Eroute_ipv6_list,</span><br><span>                  =
                   &amp;c-&gt;c2=2Elink_sockets[0]-&gt;info, c-&gt;c2=2Ees,=
 &amp;c-&gt;net_ctx);</span><br><span>         }</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+#if defined(TARGET_LINUX) &amp;&amp; !defined(=
TARGET_ANDROID) &amp;&amp; defined(MPTCP_SUBFLOW_ADDRS)</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        do_init_mptcp_subflow_routes(c)=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><=
span> </span><br><span>         /* do ifconfig */</span><br><span>         =
if (!ifconfig_noexec_enabled(c) &amp;&amp; ifconfig_order(c-&gt;c1=2Etuntap=
) =3D=3D IFCONFIG_BEFORE_TUN_OPEN)</span><br><span>diff --git a/src/openvpn=
/route=2Ec b/src/openvpn/route=2Ec</span><br><span>index 82cb7f0=2E=2Ea7d56=
9e 100644</span><br><span>--- a/src/openvpn/route=2Ec</span><br><span>+++ b=
/src/openvpn/route=2Ec</span><br><span>@@ -742,6 +742,38 @@</span><br><span=
>     return false;</span><br><span> }</span><br><span> </span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+static bool</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+add_remote_host_route_ipv6(struct route_ipv6_l=
ist *rl6, const struct in6_addr *host)</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    if ((rl6-&gt;rgi6=2Eflags &amp; (RGI_ADDR_DEFINED | RGI_IFACE_DEFINED)=
)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        !=3D (RGI_=
ADDR_DEFINED | RGI_IFACE_DEFINED))</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        return false;</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    struct route_ipv6 *r6;</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    ALLOC_OBJ_CLEAR_GC(=
r6, struct route_ipv6, &amp;rl6-&gt;gc);</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    r6-&gt;network =3D *host;</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    r6-&gt;netbits =3D 128;</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    if (!(rl6-&gt;rgi6=2Eflags &amp; RGI_ON_LINK))</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        r6-&gt;gateway =3D rl6-&gt;rgi=
6=2Egateway=2Eaddr_ipv6;</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    r6-&g=
t;metric =3D 1;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
r6-&gt;table_id =3D NET_ROUTE_TABLE_DEFAULT;</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+#ifdef _WIN32</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    r6-&gt;adapter_index =3D rl6-&gt;rgi6=2Eadapter_inde=
x;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#else</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    r6-&gt;iface =3D rl6-&gt;rg=
i6=2Eiface;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    r6-&gt;flags =3D =
RT_DEFINED | RT_METRIC_DEFINED;</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    r6-=
&gt;next =3D rl6-&gt;routes_ipv6;</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    rl6-&gt;routes_ipv6 =3D r6;</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    return true;</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+</span><br><span> bool</span><br><span> init_route_ipv6_list(struct ro=
ute_ipv6_list *rl6, const struct route_ipv6_option_list *opt6,</span><br><s=
pan>                      const char *remote_endpoint, int default_metric,<=
/span><br><span>@@ -840,37 +872,10 @@</span><br><span>     }</span><br><spa=
n> </span><br><span>     /* add VPN server host route if needed */</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-    if (need_remote_ipv6_route=
)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (need_remot=
e_ipv6_route &amp;&amp; !add_remote_host_route_ipv6(rl6, remote_host_ipv6))=
</span><br><span>     {</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-        if ((rl6-&gt;rgi6=2Eflags &amp; (RGI_ADDR_DEFINED | RGI_IFACE_DEF=
INED))</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            =3D=
=3D (RGI_ADDR_DEFINED | RGI_IFACE_DEFINED))</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-        {</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-            struct route_ipv6 *r6;</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-            ALLOC_OBJ_CLEAR_GC(r6, struct route_ipv6=
, &amp;rl6-&gt;gc);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-            r6-&gt;netw=
ork =3D *remote_host_ipv6;</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-            r6-&gt;netbits =3D 128;</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-            if (!(rl6-&gt;rgi6=2Eflags &amp; RGI_ON_LINK=
))</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            {</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-                r6-&gt;gate=
way =3D rl6-&gt;rgi6=2Egateway=2Eaddr_ipv6;</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-            }</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-            r6-&gt;metric =3D 1;</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-            r6-&gt;table_id =3D NET_ROUTE_TABLE_DE=
FAULT;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#ifdef _WIN32</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-            r6-&gt;adap=
ter_index =3D rl6-&gt;rgi6=2Eadapter_index;</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-#else</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-            r6-&gt;iface =3D rl6-&gt;rgi6=2Eiface;</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-#endif</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-            r6-&gt;flags =3D RT_DEFINED | RT_METRIC_DEF=
INED;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-            r6-&gt;next =3D rl6-&gt;r=
outes_ipv6;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-          =
  rl6-&gt;routes_ipv6 =3D r6;</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-        }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    =
    else</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        {</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-            msg(M_WARN,</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-                &quot;R=
OUTE6: IPv6 route overlaps with IPv6 remote address, but could not determin=
e IPv6 gateway address + interface, expect failure\n&quot;);</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-        }</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        msg(M_WARN,</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+            &quot;ROUTE6: IPv6 route overlaps =
with IPv6 remote address, but could not determine IPv6 gateway address + in=
terface, expect failure\n&quot;);</span><br><span>     }</span><br><span> <=
/span><br><span>     gc_free(&amp;gc);</span><br><span>@@ -943,6 +948,65 @@=
</span><br><span>     }</span><br><span> }</span><br><span> </span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+#if defined(TARGET_LINUX) &amp;&am=
p; !defined(TARGET_ANDROID)</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+route_l=
ist_add_extra_remote(struct route_list *rl, in_addr_t host)</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    if (!(rl-&gt;flags &amp; RG_ENABLE)</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        || ((rl-&gt;spec=2Eflags =
&amp; RTSA_REMOTE_HOST) &amp;&amp; host =3D=3D rl-&gt;spec=2Eremote_host)</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        || test_local=
_addr(host, &amp;rl-&gt;rgi) =3D=3D TLA_LOCAL)</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+        return;</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct gc_arena gc =
=3D gc_new();</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if=
 (add_bypass_address(&amp;rl-&gt;spec=2Ebypass, host))</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+        msg(M_INFO, &quot;ROUTE: %s is routed like the=
 remote host&quot;, print_in_addr_t(host, 0, &amp;gc));</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    else</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     msg(M_WARN, &quot;ROUTE: no room for bypass route to %s&quot;, print_i=
n_addr_t(host, 0, &amp;gc));</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    g=
c_free(&amp;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+void</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+route_ipv6_list_add_extra_remote(struct route_ipv6_list=
 *rl6, const struct in6_addr *host)</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  if ((rl6-&gt;spec_flags &amp; RTSA_REMOTE_HOST) &amp;&amp; IN6_ARE_ADDR_E=
QUAL(host, &amp;rl6-&gt;remote_host_ipv6))</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+        return;</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    bool overlap =3D false;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    for (const struc=
t route_ipv6 *r6 =3D rl6-&gt;routes_ipv6; r6; r6 =3D r6-&gt;next)</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        if (r6-&gt;netbits =3D=3D 128 &am=
p;&amp; IN6_ARE_ADDR_EQUAL(&amp;r6-&gt;network, host))</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+            return;</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        overlap =3D overlap || ipv6_net_contains_host(&amp;r=
6-&gt;network, r6-&gt;netbits, host);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    if (!overlap)</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        retu=
rn;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    struct gc_arena gc =3D gc_new();</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    if (add_remote_host_route_ip=
v6(rl6, host))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        msg(M_INFO,=
 &quot;ROUTE6: %s is routed like the remote host&quot;, print_in6_addr(*hos=
t, 0, &amp;gc));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    else</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        msg(M_WARN, &quot;ROUTE6: could n=
ot determine IPv6 gateway address + interface for %s&quot;,</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+            print_in6_addr(*host, 0=
, &amp;gc));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    gc_free(&amp;gc);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+#endif /* if defined(TARGET_LINUX) &a=
mp;&amp; !defined(TARGET_ANDROID) */</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+</span><br><span> static bool</span><br><span> redirect_de=
fault_route_to_vpn(struct route_list *rl, const struct tuntap *tt, unsigned=
 int flags,</span><br><span>                               const struct env=
_set *es, openvpn_net_ctx_t *ctx)</span><br><span>diff --git a/src/openvpn/=
route=2Eh b/src/openvpn/route=2Eh</span><br><span>index 0d33d36=2E=2E4e585c=
8 100644</span><br><span>--- a/src/openvpn/route=2Eh</span><br><span>+++ b/=
src/openvpn/route=2Eh</span><br><span>@@ -311,6 +311,19 @@</span><br><span>=
                const struct route_gateway_info *rgi, const struct env_set =
*es,</span><br><span>                openvpn_net_ctx_t *ctx);</span><br><sp=
an> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+#if defined(TAR=
GET_LINUX) &amp;&amp; !defined(TARGET_ANDROID)</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+/**</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+ * Route @p host like the remote host: via the original default =
gateway when</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * it w=
ould otherwise be routed into the tunnel=2E</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+ */</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+void route_list_add_extra_remote(struct route_list *rl, in_addr_t h=
ost);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+/**</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+ * IPv6 counterpart of route_list_add_extra_remot=
e()=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ */</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+void route_ipv6_list_add_extr=
a_remote(struct route_ipv6_list *rl6, const struct in6_addr *host);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+</span><br><span> void add_route_to_opti=
on_list(struct route_option_list *l, const char *network, const char *netma=
sk,</span><br><span>                               const char *gateway, con=
st char *metric, int table_id);</span><br><span> </span><br><span>diff --gi=
t a/src/openvpn/syshead=2Eh b/src/openvpn/syshead=2Eh</span><br><span>index=
 12741f1=2E=2E32ee174 100644</span><br><span>--- a/src/openvpn/syshead=2Eh<=
/span><br><span>+++ b/src/openvpn/syshead=2Eh</span><br><span>@@ -402,6 +40=
2,10 @@</span><br><span> #define IPPROTO_MPTCP 262</span><br><span> #endif<=
/span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+#i=
f defined(TARGET_LINUX) &amp;&amp; !defined(SOL_MPTCP)</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+#define SOL_MPTCP 284</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+</span><br><span> /*</span><br><span>  * Define typ=
e sa_family_t if it isn&#39;t defined in the socket headers</span><br><span=
>  */</span><br><span>diff --git a/tests/unit_tests/openvpn/test_route=2Ec =
b/tests/unit_tests/openvpn/test_route=2Ec</span><br><span>index 3cfee9b=2E=
=2Ef240a63 100644</span><br><span>--- a/tests/unit_tests/openvpn/test_route=
=2Ec</span><br><span>+++ b/tests/unit_tests/openvpn/test_route=2Ec</span><b=
r><span>@@ -166,11 +166,134 @@</span><br><span>     assert_clear_host_bits(=
&quot;2001:db8::1&quot;, 0, &quot;::&quot;);</span><br><span> }</span><br><=
span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+#if defined(T=
ARGET_LINUX) &amp;&amp; !defined(TARGET_ANDROID)</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+static in_addr_t</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+ip4(const char *s)</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    in_addr_t a;</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    assert_int_equal(inet_pton(AF_INET, s, &amp;a), 1);</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    return ntohl(a);</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+static void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test=
_route_list_add_extra_remote(void **state)</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    struct route_list rl;</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    CLEAR(rl);</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    rl=2Eflags =3D RG_ENABLE;</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    rl=2Espec=2Eflags =3D RTSA_REMOTE_HOST;</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    rl=2Espec=2Eremote_host =3D ip4=
(&quot;192=2E0=2E2=2E1&quot;);</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    rl=2Ergi=2Eflags =3D RGI_ADDR_DEFINED | RGI_NETMASK_DEFINED =
| RGI_IFACE_DEFINED;</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    rl=2Ergi=2Egateway=2Eaddr =3D ip4(&quot;10=2E0=2E1=2E1&quot;);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    rl=2Ergi=2Egateway=2Ene=
tmask =3D ip4(&quot;255=2E255=2E255=2E0&quot;);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    /* the remote host and on-link addresses are skipped */</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    route_list_add_extra_r=
emote(&amp;rl, ip4(&quot;192=2E0=2E2=2E1&quot;));</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    route_list_add_extra_remote(&amp;rl, ip4(=
&quot;10=2E0=2E1=2E7&quot;));</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    assert_int_equal(rl=2Espec=2Ebypass=2En_bypass, 0);</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    /* added once */</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    route_list_add_extra_remote(&amp;rl, ip4(&q=
uot;198=2E51=2E100=2E1&quot;));</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    route_list_add_extra_remote(&amp;rl, ip4(&quot;198=2E51=2E1=
00=2E1&quot;));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
assert_int_equal(rl=2Espec=2Ebypass=2En_bypass, 1);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(rl=2Espec=2Ebypass=
=2Ebypass[0], ip4(&quot;198=2E51=2E100=2E1&quot;));</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    /* full bypass list */</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    for (in_addr_t a =3D ip4(&quot;198=2E51=2E100=2E2=
&quot;); rl=2Espec=2Ebypass=2En_bypass &lt; N_ROUTE_BYPASS; a++)</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+        route_list_add_extra_remote(&amp;rl,=
 a);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    route_list_add_extra_remo=
te(&amp;rl, ip4(&quot;198=2E51=2E100=2E100&quot;));</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(rl=2Espec=2Ebypass=
=2En_bypass, N_ROUTE_BYPASS);</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    assert_int_not_equal(rl=2Espec=2Ebypass=2Ebypass[N_ROUTE_BYPA=
SS - 1], ip4(&quot;198=2E51=2E100=2E100&quot;));</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    /* nothing without --redirect-gateway */</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    CLEAR(rl=2Espec=2Ebypass);</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    rl=2Eflags =3D 0;</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    route_list_add_extra_re=
mote(&amp;rl, ip4(&quot;198=2E51=2E100=2E1&quot;));</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(rl=2Espec=2Ebypass=
=2En_bypass, 0);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+add_test_route_ipv6(struct route_ipv6_list *rl6,=
 const char *network, unsigned int netbits)</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    struct route_ipv6 *r6;</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    ALLOC_OBJ_CLEAR_GC(r6, struct route_ipv6, &amp;rl6-&gt;gc)=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equ=
al(inet_pton(AF_INET6, network, &amp;r6-&gt;network), 1);</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    r6-&gt;netbits =3D netbits;</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    r6-&gt;next =3D rl6-&=
gt;routes_ipv6;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
rl6-&gt;routes_ipv6 =3D r6;</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+static int</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+count_routes_ipv6(const struct route_i=
pv6_list *rl6)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    int n =3D 0;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    for (const struct rout=
e_ipv6 *r6 =3D rl6-&gt;routes_ipv6; r6; r6 =3D r6-&gt;next)</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+        n++;</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    return n;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+test_route_ipv6_list_add_extra_remote(void **s=
tate)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    struct route_ipv6_list rl6;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct in6_addr =
host, gateway;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    CLEAR(rl6);</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    rl6=2Egc =3D gc_new();</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    rl6=2Espec_flags =
=3D RTSA_REMOTE_HOST;</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    assert_int_equal(inet_pton(AF_INET6, &quot;2001:db8:1::1&quot;, &amp;=
rl6=2Eremote_host_ipv6), 1);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    rl6=2Ergi6=2Eflags =3D RGI_ADDR_DEFINED | RGI_IFACE_DEFINED;</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(=
inet_pton(AF_INET6, &quot;fd00:1::1&quot;, &amp;gateway), 1);</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    rl6=2Ergi6=2Egateway=2Eaddr_i=
pv6 =3D gateway;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 strlcpy(rl6=2Ergi6=2Eiface, &quot;eth0&quot;, sizeof(rl6=2Ergi6=2Eiface));=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    add_test_route_=
ipv6(&amp;rl6, &quot;2000::&quot;, 3);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    /* the remote host is skipped */</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    route_ipv6_list_add_extra_remote(&amp;rl6, &amp;rl6=2E=
remote_host_ipv6);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   assert_int_equal(count_routes_ipv6(&amp;rl6), 1);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    /* not routed into the tunnel */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(inet_pton(AF_INET6, =
&quot;fd00:2::1&quot;, &amp;host), 1);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    route_ipv6_list_add_extra_remote(&amp;rl6, &amp;host=
);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_eq=
ual(count_routes_ipv6(&amp;rl6), 1);</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  /* added once, as a host route via the original gateway */</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(inet_pton(AF_=
INET6, &quot;2001:db8:2::1&quot;, &amp;host), 1);</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    route_ipv6_list_add_extra_remote(&amp;rl6=
, &amp;host);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ro=
ute_ipv6_list_add_extra_remote(&amp;rl6, &amp;host);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(count_routes_ipv6(&a=
mp;rl6), 2);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    const struct route_ipv=
6 *r6 =3D rl6=2Eroutes_ipv6;</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    assert_memory_equal(&amp;r6-&gt;network, &amp;host, sizeof(hos=
t));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_=
equal(r6-&gt;netbits, 128);</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    assert_int_equal(r6-&gt;table_id, NET_ROUTE_TABLE_DEFAULT);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_memory_equal=
(&amp;r6-&gt;gateway, &amp;gateway, sizeof(gateway));</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_string_equal(r6-&gt;iface, &qu=
ot;eth0&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
assert_int_equal(r6-&gt;flags, RT_DEFINED | RT_METRIC_DEFINED);</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    /* nothing without the original gateway */</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    rl6=2Ergi6=2Eflags =
=3D 0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_in=
t_equal(inet_pton(AF_INET6, &quot;2001:db8:3::1&quot;, &amp;host), 1);</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    route_ipv6_list_add_=
extra_remote(&amp;rl6, &amp;host);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    assert_int_equal(count_routes_ipv6(&amp;rl6), 2);</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    gc_free(&amp;rl6=2Egc);</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+#endif</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+</span><br><span> static const struct CMUnitTest route_test_list[] =
=3D {</span><br><span>     cmocka_unit_test(test_is_special_addr),</span><b=
r><span>     cmocka_unit_test(test_netmask_to_netbits),</span><br><span>   =
  cmocka_unit_test(test_netmask_to_netbits2),</span><br><span>     cmocka_u=
nit_test(test_route_ipv6_clear_host_bits),</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+#if defined(TARGET_LINUX) &amp;&amp; !defined(TARGET=
_ANDROID)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    cmocka=
_unit_test(test_route_list_add_extra_remote),</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    cmocka_unit_test(test_route_ipv6_list_add_ext=
ra_remote),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</=
span><br><span> };</span><br><span> </span><br><span> int</span><br></pre><=
p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2226=
?usp=3Demail">change 2226</a>=2E To unsubscribe, or for help writing mail f=
ilters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demai=
l">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailM=
essage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/=
ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c=
/openvpn/+/2226?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Chang=
e"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: newpatch=
set </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div=
 style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display=
:none"> Gerrit-Change-Id: Iebd0a97029c53e210641adecd754e31444c5b398 </div>
=
<div style=3D"display:none"> Gerrit-Change-Number: 2226 </div>
<div style=
=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"display:none"> G=
errit-Owner: Gianmarco De Gregori &lt;gianmarco@mandelbit=2Ecom&gt; </div>
=
<div style=3D"display:none"> Gerrit-Reviewer: Antonio Quartulli &lt;antonio=
@mandelbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: A=
rne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display=
:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Ene=
t&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Antonio Quartul=
li &lt;antonio@mandelbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerr=
it-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</bod=
y></html>
--BWq9UNt+Ffg=--


--===============2153920172702511731==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2153920172702511731==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2153920172702511731==--

