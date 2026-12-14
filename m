Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD33D606A31D
	for <openvpn-devel@archiver.kernel.org>; Mon, 14 Dec 2026 13:16:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=IP9xdSDY;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=L2TmHb2x;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=CjNbKLoa;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=AeeB3Snl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=eM09yr/czw5LNOiggvkuEn1TtKThuIs2kaVsbvHcqCA=; b=IP9xdSDYQjkA2e9Vyk/5PkVEM4
	xKxNTZyf4lbNUxcjdUJNItTxnFRpHiaDpMmJF1hZQ2BdPAQhR9f1HCJY8xI1o6JJV61DCl6LyRYag
	ICq6jhb8qojHCWdHd7BXg6OFFtViQGoPJ13piM1D/siJ4J03mOPmMA556A7yBWQxL7Ko=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xd5ud-000000003Ba-2BA7;
	Mon, 14 Dec 2026 13:16:19 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xd5ub-000000003BU-2ILX
 for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 13:16:17 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=8LG3vhAfJgxjLAARDbTaAY9FXAkrJg6Y0xSJ62lk7lE=; b=L2TmHb2xDCkKF6Lt15XqKr2S1s
 sRKTSO9vkxMxeNtExVkOOO1UFNvYrMoyK1An4y9+5PrQk9krdvXXKFp6JjLJgHRCDIOq5Z/svzLAK
 NtGhAHtYQT1/OYf/Z6oLwhFmN1AbBeydp/5jYtswdxceVn5ggAkyCjMYI9S8IN8qCCeI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=8LG3vhAfJgxjLAARDbTaAY9FXAkrJg6Y0xSJ62lk7lE=; b=CjNbKLoaX1lPO9rtFAD/kcs2NG
 y6CCK3gTc+8Zt1fhyFd2M+rdoTkIlxjWeX0m++QGk68xJB7Kr6CdClkRUB5JVmjRcVrEyItPhTfY1
 h5gnoFCXu+gDOLP4jfAtw4kOfakiKMSk9XWmwRLRg4kzuPEEbal4UykZSzwnLIllkjMc=;
Received: from mail-wm1-f41.google.com ([209.85.128.41])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xd5uZ-000000004kC-2gjg for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 13:16:17 +0000
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4bc2a925194so27383805e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 14 Dec 2026 05:16:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797254169; x=1797858969; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=8LG3vhAfJgxjLAARDbTaAY9FXAkrJg6Y0xSJ62lk7lE=;
 b=AeeB3SnlfjTg1u6Mp4BGw+WdEybBzLJv1WchhWDrHb796oyopiJEZ3LwyWJgfW526o
 H7iJnnZ31gzZDOTi/GJeCdrImGyNQvqPXizO5+grZjuSXTbTkUXUP/4DodL9aZkgSeH4
 +jx/ZFMi3MmYtebFBp7DmTCPQ8paAiBEgqi1mTOAZg6iYa0dk486ufbz2SkiMhlOAEer
 toGvjEHC2UgvWTVgg9MQuD0ubcYQda2LLZAL8UqqpsyAlITqpyVaOy8fHW3NtAke2Ovj
 VZ7zxENIaKUgCfOSx3YsFokRzG+bW7lnzRj340BNb7npGkmSGg2sPBONpbFYAarDN/Nt
 R0wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797254169; x=1797858969;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=8LG3vhAfJgxjLAARDbTaAY9FXAkrJg6Y0xSJ62lk7lE=;
 b=U0s61pROjkKvsJYBgRY5E2yEJPYVF6nXwNLDB9mPedAKdCHGcCUMF3AhnIf2hBPTxP
 ZRTnddKv1SLUCO5ecZU0ILQ3h4vYjBcsPjPXPtzFtzByTj6RYTfqYrawxtaRbrorXhWm
 3hQycb4pNFmm28TJgZWzDsCMddnTI7QA82l6MBSdG6hdXVZ+uYItjE5hweP1kgeYJz/F
 A9TrFICV9MLt2K268R4uE+hFe/zqEPieyuNCT0muUHNHRYJcf/uc3LyESv8ObTx6Bhnx
 5TsWjBTlQeNMF4Z5o9jgq0LkTI+CZH1bzLMt6ymyU3Vnt1BWiB0h9l+YX0Z4TrrfnwZ5
 v3Bw==
X-Forwarded-Encrypted: i=1;
 AL+hErGiNIU1nv223dKNwILToKW+6NK7KKRkgP02IyLSFE3Gm8PJAtWFVIQ+zUckQ860PdRl4upV1Rx2ViUwZ8Bt@lists.sourceforge.net
X-Gm-Message-State: APuU4Z+KrrRSahOkpNeZiDzExz4WjCNFPwzL4gpu6d6nm2MdvoHZa5dI
 sqUZa654ExqKR1VHC1cvmEuaPrYRCA3/KuhnQZdBSfCKJwN+uDMtiT0guuFFEyyQZ5HG84qVgIR
 SwzogrB15RD4EaXUIYuoolmufKKW+lh5X9ae1Pw7kafyyrpDbNCkoH7ehQiZwgdHCuzBO
X-Gm-Gg: AZFdTZcP6kdRQe6UW0wIXTEniwbZl/bkj5qrg09Vt+2WWxbZPUPGKO3S4lmjwO0MWQ7
 AXRa/OPvMqD7+W1gY6juVYqmlcyVh+odweP75tStcnFmGE9ghuo+uxsl1bz2XliaGUD0/1Tvym7
 g3oktRcIzJaEIq/6ndTMwoWCJSMg/CLZDWeDCn+G/tIqfJulGeLobJZy5CgX5WYX4zr/8P9bw47
 NYANszeCUpDxH29b4bcoOAOBp/e2bGuWLNM1VGz2/FKd41/HMv+OKZdCTJIBZ8KUc/pUVGiZcI1
 C7OEmWIwKr9Fy4d4RPeqz2vvHq5Z+YoGdpxnanvW66r1F97AXATRbyn8H5whdGdOqi2s1GKUFjf
 UTMLXMNl6klV3lC/R37lBoZGKBb8CyTdB6MSY5F3NNmGXI38eltDtbZ7xLta0cP8rOlSD1NmNyb
 wvEYiTnAftLCVq69SUqdy/JA1MleVH35pJwvC600hjJzRa1/OW+448NinjNAGeP2BwBPePn3uQh
 gLgs1PK63l804I9cXcjmo16AhnAZeXlTjaAdX4de03yaMIe2PBMu9G1y6slsPkZkLO/6Hrt79Nx
 knf0NAUE86PVsHpeqDxJ0X22i3dqLbp5KuKdbu2+lgahAavhmOtCwp1QclDuC/M1vRcAd9rwB8a
 Gr7vn0PQ1ekxpMCG3rD1xlKUlNO2YO6NBBFKaY68/MhCMDYKqwTFbYsKMWRSjBZq0L7rF3Z8fJt
 zd9nC0Cp7ZoTu4ceVMKlFQjNp9Qn5W8scJ488+OQ==
X-Received: by 2002:a05:600c:4f12:b0:4bc:549a:d69 with SMTP id
 5b1f17b1804b1-4bc549a0fcemr89263295e9.8.1797254168875; 
 Mon, 14 Dec 2026 05:16:08 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd80ba344asm80896255e9.8.2026.12.14.05.16.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 05:16:08 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 14 Dec 2026 13:16:08 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 4
X-Gerrit-Change-Id: Ie9b2723486214232aad33991b267dc0ff4d1c535
X-Gerrit-Change-Number: 2150
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2150?usp=email>
X-Gerrit-Commit: b0d6694e90d89fb5fafd6c90ce2b0361711578cb
In-Reply-To: <gerrit.1794064436000.Ie9b2723486214232aad33991b267dc0ff4d1c535@gerrit.openvpn.net>
References: <gerrit.1794064436000.Ie9b2723486214232aad33991b267dc0ff4d1c535@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk0MDY0NDM2MDAwLkllOWIyNzIzNDg2MjE0MjMyYWFkMzM5OTFiMjY3ZGMwZmY0ZDFjNTM1QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <304f35f24dfd0fce97fa973691a8d500f0ca39b6-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xd5uZ-000000004kC-2gjg
Subject: [Openvpn-devel] [M] Change in openvpn[master]: route: add
 route_exec() for the per-OS route commands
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
 openvpn-devel@lists.sourceforge.net
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============8412444153902039700=="
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8412444153902039700==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="TIsrJdbRlEw="; charset=UTF-8

--TIsrJdbRlEw=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2150?usp=3Demail )

Change subject: route: add route_exec() for=
 the per-OS route commands
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E

route: add route_exec() for the per-OS route commands

The no=
n-Windows add and delete paths that run the route command all
log it, run i=
t with openvpn_execve_check() and turn the result into
RTA_SUCCESS or RTA_E=
RROR=2E Do that in one helper=2E

Change-Id: Ie9b2723486214232aad33991b267d=
c0ff4d1c535
Signed-off-by: Razvan Cojocaru <razvanc@mailbox=2Eorg>
Acked-by=
: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit URL: https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/2150
Message-Id: <20261214101050=2E27536-1-gert@greeni=
e=2Emuc=2Ede>
URL: https://lore=2Ekernel=2Eorg/openvpn-devel/20261214101050=
=2E27536-1-gert@greenie=2Emuc=2Ede
Signed-off-by: Gert Doering <gert@greeni=
e=2Emuc=2Ede>
---
M src/openvpn/route=2Ec
1 file changed, 32 insertions(+),=
 55 deletions(-)




diff --git a/src/openvpn/route=2Ec b/src/openvpn/route=
=2Ec
index 5f192fb=2E=2E9836141 100644
--- a/src/openvpn/route=2Ec
+++ b/sr=
c/openvpn/route=2Ec
@@ -1449,6 +1449,16 @@
 }
 #endif
 
+#if !defined(ROUTE=
_NET_API) && !defined(TARGET_ANDROID) && !defined(_WIN32)
+/* Log and run a=
 route command, returning RTA_SUCCESS or RTA_ERROR */
+static int
+route_ex=
ec(const struct argv *argv, const struct env_set *es, const char *error_mes=
sage)
+{
+    argv_msg(D_ROUTE, argv);
+    return openvpn_execve_check(arg=
v, es, 0, error_message) ? RTA_SUCCESS : RTA_ERROR;
+}
+#endif
+
 bool
 add=
_route(struct route_ipv4 *r, const struct tuntap *tt, unsigned int flags,
 =
          const struct route_gateway_info *rgi, /* may be NULL */
@@ -1607,=
9 +1617,7 @@
         argv_printf_cat(&argv, "%d", r->metric);
     }
 
-  =
  argv_msg(D_ROUTE, &argv);
-    bool ret =3D openvpn_execve_check(&argv, e=
s, 0, "ERROR: Solaris route add command failed");
-    status =3D ret ? RTA=
_SUCCESS : RTA_ERROR;
+    status =3D route_exec(&argv, es, "ERROR: Solaris=
 route add command failed");
 
 #elif defined(TARGET_DARWIN)
 
@@ -1634,9 +=
1642,7 @@
         argv_printf_cat(&argv, "-net %s %s %s", network, gateway=
, netmask);
     }
 
-    argv_msg(D_ROUTE, &argv);
-    bool ret =3D openv=
pn_execve_check(&argv, es, 0, "ERROR: OS X route add command failed");
-   =
 status =3D ret ? RTA_SUCCESS : RTA_ERROR;
+    status =3D route_exec(&argv=
, es, "ERROR: OS X route add command failed");
 
 #elif defined(TARGET_OPEN=
BSD) || defined(TARGET_NETBSD)
 
@@ -1653,18 +1659,14 @@
 
     /* FIXME --=
 add on-link support for OpenBSD/NetBSD */
 
-    argv_msg(D_ROUTE, &argv);=

-    bool ret =3D openvpn_execve_check(&argv, es, 0, "ERROR: OpenBSD/NetBS=
D route add command failed");
-    status =3D ret ? RTA_SUCCESS : RTA_ERROR=
;
+    status =3D route_exec(&argv, es, "ERROR: OpenBSD/NetBSD route add co=
mmand failed");
 
 #elif defined(TARGET_AIX)
 
     {
         int netbits =
=3D netmask_to_netbits2(r->netmask);
         argv_printf(&argv, "%s add -n=
et %s/%d %s", ROUTE_PATH, network, netbits, gateway);
-        argv_msg(D_R=
OUTE, &argv);
-        bool ret =3D openvpn_execve_check(&argv, es, 0, "ERR=
OR: AIX route add command failed");
-        status =3D ret ? RTA_SUCCESS :=
 RTA_ERROR;
+        status =3D route_exec(&argv, es, "ERROR: AIX route add=
 command failed");
     }
 
 #elif defined(TARGET_HAIKU)
@@ -1672,9 +1674,7=
 @@
     /* ex: route add /dev/net/ipro1000/0 0=2E0=2E0=2E0 gw 192=2E168=2E=
1=2E1 netmask 128=2E0=2E0=2E0 */
     argv_printf(&argv, "%s add %s inet %s=
 gw %s netmask %s", ROUTE_PATH, rgi->iface, network,
                 gatew=
ay, netmask);
-    argv_msg(D_ROUTE, &argv);
-    bool ret =3D openvpn_exec=
ve_check(&argv, es, 0, "ERROR: Haiku inet route add command failed");
-    =
status =3D ret ? RTA_SUCCESS : RTA_ERROR;
+    status =3D route_exec(&argv,=
 es, "ERROR: Haiku inet route add command failed");
 
 #else  /* if defined=
(ROUTE_NET_API) */
     msg(M_FATAL,
@@ -1864,9 +1864,7 @@
         argv_pr=
intf_cat(&argv, "0");
     }
 
-    argv_msg(D_ROUTE, &argv);
-    bool ret=
 =3D openvpn_execve_check(&argv, es, 0, "ERROR: Solaris route add -inet6 co=
mmand failed");
-    status =3D ret ? RTA_SUCCESS : RTA_ERROR;
+    status =
=3D route_exec(&argv, es, "ERROR: Solaris route add -inet6 command failed")=
;
 
 #elif defined(TARGET_DARWIN)
 
@@ -1881,42 +1879,32 @@
         argv_p=
rintf_cat(&argv, "-iface %s", device);
     }
 
-    argv_msg(D_ROUTE, &arg=
v);
-    bool ret =3D openvpn_execve_check(&argv, es, 0, "ERROR: MacOS X ro=
ute add -inet6 command failed");
-    status =3D ret ? RTA_SUCCESS : RTA_ER=
ROR;
+    status =3D route_exec(&argv, es, "ERROR: MacOS X route add -inet6=
 command failed");
 
 #elif defined(TARGET_OPENBSD)
 
     argv_printf(&arg=
v, "%s add -inet6 %s -prefixlen %d %s", ROUTE_PATH, network, r6->netbits,
 =
                gateway);
 
-    argv_msg(D_ROUTE, &argv);
-    bool ret =
=3D openvpn_execve_check(&argv, es, 0, "ERROR: OpenBSD route add -inet6 com=
mand failed");
-    status =3D ret ? RTA_SUCCESS : RTA_ERROR;
+    status =
=3D route_exec(&argv, es, "ERROR: OpenBSD route add -inet6 command failed")=
;
 
 #elif defined(TARGET_NETBSD)
 
     argv_printf(&argv, "%s add -inet6 =
%s/%d %s", ROUTE_PATH, network, r6->netbits, gateway);
 
-    argv_msg(D_RO=
UTE, &argv);
-    bool ret =3D openvpn_execve_check(&argv, es, 0, "ERROR: N=
etBSD route add -inet6 command failed");
-    status =3D ret ? RTA_SUCCESS =
: RTA_ERROR;
+    status =3D route_exec(&argv, es, "ERROR: NetBSD route add=
 -inet6 command failed");
 
 #elif defined(TARGET_AIX)
 
     argv_printf(&=
argv, "%s add -inet6 %s/%d %s", ROUTE_PATH, network, r6->netbits, gateway);=

-    argv_msg(D_ROUTE, &argv);
-    bool ret =3D openvpn_execve_check(&arg=
v, es, 0, "ERROR: AIX route add command failed");
-    status =3D ret ? RTA=
_SUCCESS : RTA_ERROR;
+    status =3D route_exec(&argv, es, "ERROR: AIX rou=
te add command failed");
 
 #elif defined(TARGET_HAIKU)
 
     /* ex: route=
 add /dev/net/ipro1000/0 inet6 :: gw beef::cafe prefixlen 64 */
     argv_p=
rintf(&argv, "%s add %s inet6 %s gw %s prefixlen %d", ROUTE_PATH, r6->iface=
, network,
                 gateway, r6->netbits);
-    argv_msg(D_ROUTE, &=
argv);
-    bool ret =3D openvpn_execve_check(&argv, es, 0, "ERROR: Haiku i=
net6 route add command failed");
-    status =3D ret ? RTA_SUCCESS : RTA_ER=
ROR;
+    status =3D route_exec(&argv, es, "ERROR: Haiku inet6 route add co=
mmand failed");
 
 #else  /* if defined(ROUTE_NET_API) */
     msg(M_FATAL,=

@@ -2029,8 +2017,7 @@
 
     argv_printf(&argv, "%s delete %s -netmask %s =
%s", ROUTE_PATH, network, netmask, gateway);
 
-    argv_msg(D_ROUTE, &argv=
);
-    openvpn_execve_check(&argv, es, 0, "ERROR: Solaris route delete com=
mand failed");
+    route_exec(&argv, es, "ERROR: Solaris route delete comm=
and failed");
 
 #elif defined(TARGET_DARWIN)
 
@@ -2044,15 +2031,13 @@
   =
      argv_printf(&argv, "%s delete -net %s %s %s", ROUTE_PATH, network, ga=
teway, netmask);
     }
 
-    argv_msg(D_ROUTE, &argv);
-    openvpn_execv=
e_check(&argv, es, 0, "ERROR: OS X route delete command failed");
+    rout=
e_exec(&argv, es, "ERROR: OS X route delete command failed");
 
 #elif defi=
ned(TARGET_OPENBSD) || defined(TARGET_NETBSD)
 
     argv_printf(&argv, "%s=
 delete -net %s %s -netmask %s", ROUTE_PATH, network, gateway, netmask);
 
=
-    argv_msg(D_ROUTE, &argv);
-    openvpn_execve_check(&argv, es, 0, "ERR=
OR: OpenBSD/NetBSD route delete command failed");
+    route_exec(&argv, es=
, "ERROR: OpenBSD/NetBSD route delete command failed");
 
 #elif defined(TA=
RGET_ANDROID)
     /* Avoids the unused variables warnings that all other p=
latforms use
@@ -2067,8 +2052,7 @@
     {
         int netbits =3D netmask_=
to_netbits2(r->netmask);
         argv_printf(&argv, "%s delete -net %s/%d =
%s", ROUTE_PATH, network, netbits, gateway);
-        argv_msg(D_ROUTE, &ar=
gv);
-        openvpn_execve_check(&argv, es, 0, "ERROR: AIX route delete c=
ommand failed");
+        route_exec(&argv, es, "ERROR: AIX route delete co=
mmand failed");
     }
 
 #elif defined(TARGET_HAIKU)
@@ -2076,8 +2060,7 @@=

     /* ex: route delete /dev/net/ipro1000/0 inet 192=2E168=2E0=2E0 gw 192=
=2E168=2E1=2E1 netmask 255=2E255=2E0=2E0 */
     argv_printf(&argv, "%s del=
ete %s inet %s gw %s netmask %s", ROUTE_PATH, rgi->iface, network,
        =
         gateway, netmask);
-    argv_msg(D_ROUTE, &argv);
-    openvpn_exe=
cve_check(&argv, es, 0, "ERROR: Haiku inet route delete command failed");
+=
    route_exec(&argv, es, "ERROR: Haiku inet route delete command failed");=

 
 #else  /* if defined(ROUTE_NET_API) */
     msg(M_FATAL,
@@ -2182,8 +21=
65,7 @@
 
     argv_printf(&argv, "%s delete -inet6 %s/%d %s", ROUTE_PATH, =
network, r6->netbits, gateway);
 
-    argv_msg(D_ROUTE, &argv);
-    openv=
pn_execve_check(&argv, es, 0, "ERROR: Solaris route delete -inet6 command f=
ailed");
+    route_exec(&argv, es, "ERROR: Solaris route delete -inet6 com=
mand failed");
 
 #elif defined(TARGET_DARWIN)
 
@@ -2198,29 +2180,25 @@
  =
       argv_printf_cat(&argv, "-iface %s", device);
     }
 
-    argv_msg(=
D_ROUTE, &argv);
-    openvpn_execve_check(&argv, es, 0, "ERROR: MacOS X ro=
ute delete -inet6 command failed");
+    route_exec(&argv, es, "ERROR: MacO=
S X route delete -inet6 command failed");
 
 #elif defined(TARGET_OPENBSD)
=
 
     argv_printf(&argv, "%s delete -inet6 %s -prefixlen %d %s", ROUTE_PAT=
H, network, r6->netbits,
                 gateway);
 
-    argv_msg(D_ROUTE=
, &argv);
-    openvpn_execve_check(&argv, es, 0, "ERROR: OpenBSD route del=
ete -inet6 command failed");
+    route_exec(&argv, es, "ERROR: OpenBSD rou=
te delete -inet6 command failed");
 
 #elif defined(TARGET_NETBSD)
 
     a=
rgv_printf(&argv, "%s delete -inet6 %s/%d %s", ROUTE_PATH, network, r6->net=
bits, gateway);
 
-    argv_msg(D_ROUTE, &argv);
-    openvpn_execve_check(=
&argv, es, 0, "ERROR: NetBSD route delete -inet6 command failed");
+    rou=
te_exec(&argv, es, "ERROR: NetBSD route delete -inet6 command failed");
 
 =
#elif defined(TARGET_AIX)
 
     argv_printf(&argv, "%s delete -inet6 %s/%d=
 %s", ROUTE_PATH, network, r6->netbits, gateway);
-    argv_msg(D_ROUTE, &a=
rgv);
-    openvpn_execve_check(&argv, es, 0, "ERROR: AIX route delete comm=
and failed");
+    route_exec(&argv, es, "ERROR: AIX route delete command f=
ailed");
 
 #elif defined(TARGET_ANDROID)
     msg(D_ROUTE_DEBUG, "Deleting=
 routes on Android is not possible/not "
@@ -2234,8 +2212,7 @@
     /* ex: =
route delete /dev/net/ipro1000/0 inet6 :: gw beef::cafe prefixlen 64 */
   =
  argv_printf(&argv, "%s delete %s inet6 %s gw %s prefixlen %d", ROUTE_PATH=
, r6->iface, network,
                 gateway, r6->netbits);
-    argv_msg=
(D_ROUTE, &argv);
-    openvpn_execve_check(&argv, es, 0, "ERROR: Haiku ine=
t6 route delete command failed");
+    route_exec(&argv, es, "ERROR: Haiku =
inet6 route delete command failed");
 
 #else  /* if defined(ROUTE_NET_API)=
 */
     msg(M_FATAL,

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/2150?usp=3Demail
To unsubscribe, or for help writing mail filters=
, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-Message=
Type: merged
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id=
: Ie9b2723486214232aad33991b267dc0ff4d1c535
Gerrit-Change-Number: 2150
Gerr=
it-PatchSet: 4
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
G=
errit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: =
Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-CC: openvpn-devel <openvpn-de=
vel@lists=2Esourceforge=2Enet>

--TIsrJdbRlEw=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2150?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">route: add route_exec() for the pe=
r-OS route commands<br><br>The non-Windows add and delete paths that run th=
e route command all<br>log it, run it with openvpn_execve_check() and turn =
the result into<br>RTA_SUCCESS or RTA_ERROR=2E Do that in one helper=2E<br>=
<br>Change-Id: Ie9b2723486214232aad33991b267dc0ff4d1c535<br>Signed-off-by: =
Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>Acked-by: Gert Doering &lt=
;gert@greenie=2Emuc=2Ede&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2150<br>Message-Id: &lt;20261214101050=2E27536-1-gert@greenie=
=2Emuc=2Ede&gt;<br>URL: https://lore=2Ekernel=2Eorg/openvpn-devel/202612141=
01050=2E27536-1-gert@greenie=2Emuc=2Ede<br>Signed-off-by: Gert Doering &lt;=
gert@greenie=2Emuc=2Ede&gt;<br>---<br>M src/openvpn/route=2Ec<br>1 file cha=
nged, 32 insertions(+), 55 deletions(-)<br><br></pre>
<pre style=3D"font-fa=
mily: monospace,monospace; white-space: pre-wrap;"><span>diff --git a/src/o=
penvpn/route=2Ec b/src/openvpn/route=2Ec</span><br><span>index 5f192fb=2E=
=2E9836141 100644</span><br><span>--- a/src/openvpn/route=2Ec</span><br><sp=
an>+++ b/src/openvpn/route=2Ec</span><br><span>@@ -1449,6 +1449,16 @@</span=
><br><span> }</span><br><span> #endif</span><br><span> </span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+#if !defined(ROUTE_NET_API) &amp;&amp; =
!defined(TARGET_ANDROID) &amp;&amp; !defined(_WIN32)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+/* Log and run a route command, returning=
 RTA_SUCCESS or RTA_ERROR */</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+static int</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
route_exec(const struct argv *argv, const struct env_set *es, const char *e=
rror_message)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    argv_msg(D_ROUTE, ar=
gv);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return open=
vpn_execve_check(argv, es, 0, error_message) ? RTA_SUCCESS : RTA_ERROR;</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+</span><br><span> bool</span><br><span> add_route(stru=
ct route_ipv4 *r, const struct tuntap *tt, unsigned int flags,</span><br><s=
pan>           const struct route_gateway_info *rgi, /* may be NULL */</spa=
n><br><span>@@ -1607,9 +1617,7 @@</span><br><span>         argv_printf_cat(=
&amp;argv, &quot;%d&quot;, r-&gt;metric);</span><br><span>     }</span><br>=
<span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-    argv_msg(D=
_ROUTE, &amp;argv);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
  bool ret =3D openvpn_execve_check(&amp;argv, es, 0, &quot;ERROR: Solaris =
route add command failed&quot;);</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-    status =3D ret ? RTA_SUCCESS : RTA_ERROR;</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    status =3D route_exec(&amp;argv, e=
s, &quot;ERROR: Solaris route add command failed&quot;);</span><br><span> <=
/span><br><span> #elif defined(TARGET_DARWIN)</span><br><span> </span><br><=
span>@@ -1634,9 +1642,7 @@</span><br><span>         argv_printf_cat(&amp;ar=
gv, &quot;-net %s %s %s&quot;, network, gateway, netmask);</span><br><span>=
     }</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-    argv_msg(D_ROUTE, &amp;argv);</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-    bool ret =3D openvpn_execve_check(&amp;argv, es, 0, &quo=
t;ERROR: OS X route add command failed&quot;);</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-    status =3D ret ? RTA_SUCCESS : RTA_ERROR;</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    status =3D route_exe=
c(&amp;argv, es, &quot;ERROR: OS X route add command failed&quot;);</span><=
br><span> </span><br><span> #elif defined(TARGET_OPENBSD) || defined(TARGET=
_NETBSD)</span><br><span> </span><br><span>@@ -1653,18 +1659,14 @@</span><b=
r><span> </span><br><span>     /* FIXME -- add on-link support for OpenBSD/=
NetBSD */</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-    argv_msg(D_ROUTE, &amp;argv);</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-    bool ret =3D openvpn_execve_check(&amp;argv, es, 0, &=
quot;ERROR: OpenBSD/NetBSD route add command failed&quot;);</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-    status =3D ret ? RTA_SUCCESS : RT=
A_ERROR;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    status =
=3D route_exec(&amp;argv, es, &quot;ERROR: OpenBSD/NetBSD route add command=
 failed&quot;);</span><br><span> </span><br><span> #elif defined(TARGET_AIX=
)</span><br><span> </span><br><span>     {</span><br><span>         int net=
bits =3D netmask_to_netbits2(r-&gt;netmask);</span><br><span>         argv_=
printf(&amp;argv, &quot;%s add -net %s/%d %s&quot;, ROUTE_PATH, network, ne=
tbits, gateway);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-     =
   argv_msg(D_ROUTE, &amp;argv);</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-        bool ret =3D openvpn_execve_check(&amp;argv, es, 0, &quo=
t;ERROR: AIX route add command failed&quot;);</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-        status =3D ret ? RTA_SUCCESS : RTA_ERROR;</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        status =3D ro=
ute_exec(&amp;argv, es, &quot;ERROR: AIX route add command failed&quot;);</=
span><br><span>     }</span><br><span> </span><br><span> #elif defined(TARG=
ET_HAIKU)</span><br><span>@@ -1672,9 +1674,7 @@</span><br><span>     /* ex:=
 route add /dev/net/ipro1000/0 0=2E0=2E0=2E0 gw 192=2E168=2E1=2E1 netmask 1=
28=2E0=2E0=2E0 */</span><br><span>     argv_printf(&amp;argv, &quot;%s add =
%s inet %s gw %s netmask %s&quot;, ROUTE_PATH, rgi-&gt;iface, network,</spa=
n><br><span>                 gateway, netmask);</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-    argv_msg(D_ROUTE, &amp;argv);</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-    bool ret =3D openvpn_execve_check=
(&amp;argv, es, 0, &quot;ERROR: Haiku inet route add command failed&quot;);=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    status =3D ret ? =
RTA_SUCCESS : RTA_ERROR;</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    status =3D route_exec(&amp;argv, es, &quot;ERROR: Haiku inet route=
 add command failed&quot;);</span><br><span> </span><br><span> #else  /* if=
 defined(ROUTE_NET_API) */</span><br><span>     msg(M_FATAL,</span><br><spa=
n>@@ -1864,9 +1864,7 @@</span><br><span>         argv_printf_cat(&amp;argv,=
 &quot;0&quot;);</span><br><span>     }</span><br><span> </span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-    argv_msg(D_ROUTE, &amp;argv);</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-    bool ret =3D openvpn_ex=
ecve_check(&amp;argv, es, 0, &quot;ERROR: Solaris route add -inet6 command =
failed&quot;);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    sta=
tus =3D ret ? RTA_SUCCESS : RTA_ERROR;</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    status =3D route_exec(&amp;argv, es, &quot;ERROR: So=
laris route add -inet6 command failed&quot;);</span><br><span> </span><br><=
span> #elif defined(TARGET_DARWIN)</span><br><span> </span><br><span>@@ -18=
81,42 +1879,32 @@</span><br><span>         argv_printf_cat(&amp;argv, &quot=
;-iface %s&quot;, device);</span><br><span>     }</span><br><span> </span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-    argv_msg(D_ROUTE, &amp;ar=
gv);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    bool ret =3D =
openvpn_execve_check(&amp;argv, es, 0, &quot;ERROR: MacOS X route add -inet=
6 command failed&quot;);</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-    status =3D ret ? RTA_SUCCESS : RTA_ERROR;</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    status =3D route_exec(&amp;argv, es, &quot=
;ERROR: MacOS X route add -inet6 command failed&quot;);</span><br><span> </=
span><br><span> #elif defined(TARGET_OPENBSD)</span><br><span> </span><br><=
span>     argv_printf(&amp;argv, &quot;%s add -inet6 %s -prefixlen %d %s&qu=
ot;, ROUTE_PATH, network, r6-&gt;netbits,</span><br><span>                 =
gateway);</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-    argv_msg(D_ROUTE, &amp;argv);</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-    bool ret =3D openvpn_execve_check(&amp;argv, es, 0, &=
quot;ERROR: OpenBSD route add -inet6 command failed&quot;);</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-    status =3D ret ? RTA_SUCCESS : RT=
A_ERROR;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    status =
=3D route_exec(&amp;argv, es, &quot;ERROR: OpenBSD route add -inet6 command=
 failed&quot;);</span><br><span> </span><br><span> #elif defined(TARGET_NET=
BSD)</span><br><span> </span><br><span>     argv_printf(&amp;argv, &quot;%s=
 add -inet6 %s/%d %s&quot;, ROUTE_PATH, network, r6-&gt;netbits, gateway);<=
/span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-    =
argv_msg(D_ROUTE, &amp;argv);</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-    bool ret =3D openvpn_execve_check(&amp;argv, es, 0, &quot;ERROR=
: NetBSD route add -inet6 command failed&quot;);</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-    status =3D ret ? RTA_SUCCESS : RTA_ERROR;</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    status =3D route_e=
xec(&amp;argv, es, &quot;ERROR: NetBSD route add -inet6 command failed&quot=
;);</span><br><span> </span><br><span> #elif defined(TARGET_AIX)</span><br>=
<span> </span><br><span>     argv_printf(&amp;argv, &quot;%s add -inet6 %s/=
%d %s&quot;, ROUTE_PATH, network, r6-&gt;netbits, gateway);</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-    argv_msg(D_ROUTE, &amp;argv);</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-    bool ret =3D openvpn_=
execve_check(&amp;argv, es, 0, &quot;ERROR: AIX route add command failed&qu=
ot;);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    status =3D r=
et ? RTA_SUCCESS : RTA_ERROR;</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    status =3D route_exec(&amp;argv, es, &quot;ERROR: AIX route a=
dd command failed&quot;);</span><br><span> </span><br><span> #elif defined(=
TARGET_HAIKU)</span><br><span> </span><br><span>     /* ex: route add /dev/=
net/ipro1000/0 inet6 :: gw beef::cafe prefixlen 64 */</span><br><span>     =
argv_printf(&amp;argv, &quot;%s add %s inet6 %s gw %s prefixlen %d&quot;, R=
OUTE_PATH, r6-&gt;iface, network,</span><br><span>                 gateway,=
 r6-&gt;netbits);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    =
argv_msg(D_ROUTE, &amp;argv);</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-    bool ret =3D openvpn_execve_check(&amp;argv, es, 0, &quot;ERROR=
: Haiku inet6 route add command failed&quot;);</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-    status =3D ret ? RTA_SUCCESS : RTA_ERROR;</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    status =3D route_exe=
c(&amp;argv, es, &quot;ERROR: Haiku inet6 route add command failed&quot;);<=
/span><br><span> </span><br><span> #else  /* if defined(ROUTE_NET_API) */</=
span><br><span>     msg(M_FATAL,</span><br><span>@@ -2029,8 +2017,7 @@</spa=
n><br><span> </span><br><span>     argv_printf(&amp;argv, &quot;%s delete %=
s -netmask %s %s&quot;, ROUTE_PATH, network, netmask, gateway);</span><br><=
span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-    argv_msg(D_=
ROUTE, &amp;argv);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
 openvpn_execve_check(&amp;argv, es, 0, &quot;ERROR: Solaris route delete c=
ommand failed&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    route_exec(&amp;argv, es, &quot;ERROR: Solaris route delete command f=
ailed&quot;);</span><br><span> </span><br><span> #elif defined(TARGET_DARWI=
N)</span><br><span> </span><br><span>@@ -2044,15 +2031,13 @@</span><br><spa=
n>         argv_printf(&amp;argv, &quot;%s delete -net %s %s %s&quot;, ROUT=
E_PATH, network, gateway, netmask);</span><br><span>     }</span><br><span>=
 </span><br><span style=3D"color: hsl(0, 100%, 40%);">-    argv_msg(D_ROUTE=
, &amp;argv);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    open=
vpn_execve_check(&amp;argv, es, 0, &quot;ERROR: OS X route delete command f=
ailed&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ro=
ute_exec(&amp;argv, es, &quot;ERROR: OS X route delete command failed&quot;=
);</span><br><span> </span><br><span> #elif defined(TARGET_OPENBSD) || defi=
ned(TARGET_NETBSD)</span><br><span> </span><br><span>     argv_printf(&amp;=
argv, &quot;%s delete -net %s %s -netmask %s&quot;, ROUTE_PATH, network, ga=
teway, netmask);</span><br><span> </span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-    argv_msg(D_ROUTE, &amp;argv);</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-    openvpn_execve_check(&amp;argv, es, 0, &quot;E=
RROR: OpenBSD/NetBSD route delete command failed&quot;);</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    route_exec(&amp;argv, es, &quot;ER=
ROR: OpenBSD/NetBSD route delete command failed&quot;);</span><br><span> </=
span><br><span> #elif defined(TARGET_ANDROID)</span><br><span>     /* Avoid=
s the unused variables warnings that all other platforms use</span><br><spa=
n>@@ -2067,8 +2052,7 @@</span><br><span>     {</span><br><span>         int=
 netbits =3D netmask_to_netbits2(r-&gt;netmask);</span><br><span>         a=
rgv_printf(&amp;argv, &quot;%s delete -net %s/%d %s&quot;, ROUTE_PATH, netw=
ork, netbits, gateway);</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-        argv_msg(D_ROUTE, &amp;argv);</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-        openvpn_execve_check(&amp;argv, es, 0, &quot;ERRO=
R: AIX route delete command failed&quot;);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        route_exec(&amp;argv, es, &quot;ERROR: AIX r=
oute delete command failed&quot;);</span><br><span>     }</span><br><span> =
</span><br><span> #elif defined(TARGET_HAIKU)</span><br><span>@@ -2076,8 +2=
060,7 @@</span><br><span>     /* ex: route delete /dev/net/ipro1000/0 inet =
192=2E168=2E0=2E0 gw 192=2E168=2E1=2E1 netmask 255=2E255=2E0=2E0 */</span><=
br><span>     argv_printf(&amp;argv, &quot;%s delete %s inet %s gw %s netma=
sk %s&quot;, ROUTE_PATH, rgi-&gt;iface, network,</span><br><span>          =
       gateway, netmask);</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-    argv_msg(D_ROUTE, &amp;argv);</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-    openvpn_execve_check(&amp;argv, es, 0, &quot;ERROR: Hai=
ku inet route delete command failed&quot;);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    route_exec(&amp;argv, es, &quot;ERROR: Haiku in=
et route delete command failed&quot;);</span><br><span> </span><br><span> #=
else  /* if defined(ROUTE_NET_API) */</span><br><span>     msg(M_FATAL,</sp=
an><br><span>@@ -2182,8 +2165,7 @@</span><br><span> </span><br><span>     a=
rgv_printf(&amp;argv, &quot;%s delete -inet6 %s/%d %s&quot;, ROUTE_PATH, ne=
twork, r6-&gt;netbits, gateway);</span><br><span> </span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-    argv_msg(D_ROUTE, &amp;argv);</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-    openvpn_execve_check(&amp;argv=
, es, 0, &quot;ERROR: Solaris route delete -inet6 command failed&quot;);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    route_exec(&amp;ar=
gv, es, &quot;ERROR: Solaris route delete -inet6 command failed&quot;);</sp=
an><br><span> </span><br><span> #elif defined(TARGET_DARWIN)</span><br><spa=
n> </span><br><span>@@ -2198,29 +2180,25 @@</span><br><span>         argv_p=
rintf_cat(&amp;argv, &quot;-iface %s&quot;, device);</span><br><span>     }=
</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
 argv_msg(D_ROUTE, &amp;argv);</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-    openvpn_execve_check(&amp;argv, es, 0, &quot;ERROR: MacOS X ro=
ute delete -inet6 command failed&quot;);</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    route_exec(&amp;argv, es, &quot;ERROR: MacOS X rou=
te delete -inet6 command failed&quot;);</span><br><span> </span><br><span> =
#elif defined(TARGET_OPENBSD)</span><br><span> </span><br><span>     argv_p=
rintf(&amp;argv, &quot;%s delete -inet6 %s -prefixlen %d %s&quot;, ROUTE_PA=
TH, network, r6-&gt;netbits,</span><br><span>                 gateway);</sp=
an><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-    arg=
v_msg(D_ROUTE, &amp;argv);</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-    openvpn_execve_check(&amp;argv, es, 0, &quot;ERROR: OpenBSD route =
delete -inet6 command failed&quot;);</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    route_exec(&amp;argv, es, &quot;ERROR: OpenBSD route d=
elete -inet6 command failed&quot;);</span><br><span> </span><br><span> #eli=
f defined(TARGET_NETBSD)</span><br><span> </span><br><span>     argv_printf=
(&amp;argv, &quot;%s delete -inet6 %s/%d %s&quot;, ROUTE_PATH, network, r6-=
&gt;netbits, gateway);</span><br><span> </span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-    argv_msg(D_ROUTE, &amp;argv);</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    openvpn_execve_check(&amp;argv, es, 0, =
&quot;ERROR: NetBSD route delete -inet6 command failed&quot;);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    route_exec(&amp;argv, es, &q=
uot;ERROR: NetBSD route delete -inet6 command failed&quot;);</span><br><spa=
n> </span><br><span> #elif defined(TARGET_AIX)</span><br><span> </span><br>=
<span>     argv_printf(&amp;argv, &quot;%s delete -inet6 %s/%d %s&quot;, RO=
UTE_PATH, network, r6-&gt;netbits, gateway);</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-    argv_msg(D_ROUTE, &amp;argv);</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-    openvpn_execve_check(&amp;argv, es, =
0, &quot;ERROR: AIX route delete command failed&quot;);</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    route_exec(&amp;argv, es, &quot;ERR=
OR: AIX route delete command failed&quot;);</span><br><span> </span><br><sp=
an> #elif defined(TARGET_ANDROID)</span><br><span>     msg(D_ROUTE_DEBUG, &=
quot;Deleting routes on Android is not possible/not &quot;</span><br><span>=
@@ -2234,8 +2212,7 @@</span><br><span>     /* ex: route delete /dev/net/ipr=
o1000/0 inet6 :: gw beef::cafe prefixlen 64 */</span><br><span>     argv_pr=
intf(&amp;argv, &quot;%s delete %s inet6 %s gw %s prefixlen %d&quot;, ROUTE=
_PATH, r6-&gt;iface, network,</span><br><span>                 gateway, r6-=
&gt;netbits);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    argv=
_msg(D_ROUTE, &amp;argv);</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-    openvpn_execve_check(&amp;argv, es, 0, &quot;ERROR: Haiku inet6 rou=
te delete command failed&quot;);</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    route_exec(&amp;argv, es, &quot;ERROR: Haiku inet6 route d=
elete command failed&quot;);</span><br><span> </span><br><span> #else  /* i=
f defined(ROUTE_NET_API) */</span><br><span>     msg(M_FATAL,</span><br></p=
re><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/=
2150?usp=3Demail">change 2150</a>=2E To unsubscribe, or for help writing ma=
il filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3D=
email">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/Em=
ailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2E=
org/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2En=
et/c/openvpn/+/2150?usp=3Demail"/><meta itemprop=3D"name" content=3D"View C=
hange"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: merg=
ed </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div =
style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:=
none"> Gerrit-Change-Id: Ie9b2723486214232aad33991b267dc0ff4d1c535 </div>
<=
div style=3D"display:none"> Gerrit-Change-Number: 2150 </div>
<div style=3D=
"display:none"> Gerrit-PatchSet: 4 </div>
<div style=3D"display:none"> Gerr=
it-Owner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div st=
yle=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc254=
9=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Gert Doeri=
ng &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerr=
it-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>=


</body></html>
--TIsrJdbRlEw=--


--===============8412444153902039700==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8412444153902039700==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8412444153902039700==--

