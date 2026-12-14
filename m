Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12C9B606A327
	for <openvpn-devel@archiver.kernel.org>; Mon, 14 Dec 2026 13:16:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=LHnrkXN5;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=B76cUBou;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=mjdZ902p;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=f3vmimIh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=srf4WjH4cZCONEocQrG6nUEbTPFarU6xDisNa7yU5J4=; b=LHnrkXN5/PXdkItTwkpNSB5YDn
	DeogjwoO4Hc6jvB/0cq/wZVwvHMEK9XotYCOenalHrYLxHbjWGWXsqbf/9bNIK90Ol/PwA379oLm5
	fbccXlOcCQ+/1Ph84UQgzQ/36p2dMvkMvznqj4bebiTbQZydYmzta5fN7cT35xxqxyXA=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xd5ub-0000000079l-2ZLN;
	Mon, 14 Dec 2026 13:16:17 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xd5ua-0000000079b-2kr5
 for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 13:16:16 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=a3AK+rsYqWzZwWlyQNDYq7PH7n0Yjl9PuEa6XZiG0HM=; b=B76cUBouxN+xtaIUtJPSrg5ykV
 mHXnMXNsMX6ZSbBOcir7p/sECc3p4JBGoJjEXAxC+Bm21YHCpO6wAJ1x/dkiehJg6NYBBDQ+1Oj15
 k1QSipoVwbhuX5sQZQn06FSIwmTAw7P2aDwfkrkQB5DabSZsGTGVUiX6Flv2y45/D4FA=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=a3AK+rsYqWzZwWlyQNDYq7PH7n0Yjl9PuEa6XZiG0HM=; b=mjdZ902pcIJDU+BefJ0uJkHApM
 1q0atJkmVI4ho7HRtcgviPmy7S5/vFUtVIRF0GLXfndZeDsDybP4hgzZ33mWwSmqo77QXLvGhXxVL
 raHBMK77HHIvRaCHbMQVw+szQUsRaqXnZmp2D7ynyjBFfQf1zk7pj8fovXEqvwoErSag=;
Received: from mail-wr1-f42.google.com ([209.85.221.42])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xd5uY-000000006wM-47L6 for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 13:16:16 +0000
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-491f34b4e0fso1372531f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 14 Dec 2026 05:16:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797254168; x=1797858968; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=a3AK+rsYqWzZwWlyQNDYq7PH7n0Yjl9PuEa6XZiG0HM=;
 b=f3vmimIh1LdSncZBBG46tTNujWuT+WWNnkSQe8IjcvgpTMKfLdE6N30Fuk1yR2ExNF
 piO4w8Pwd9SKXVrtuEEO1N4xu/MvaYKDaJz6SpXw1i1c9mZCsoIe8wNU0Q9/X6ZkIAB4
 efynKL060hdSy3n/jFa9vBfSqXIHVuORQEdotDjNioSl0Mb1aUCcmcf9GzNS1W0ElN4L
 9Hg9bYlWVe6zJ7fxjSscXymV4xAQKoJYE/CfOLazT6fualVn2qLxCQcCk9sGZYxUjOG+
 htAEwsQ9I2P8yqUBa/wwtvOtgAqXC5sglH6+XFNqHaygbJkTm8V8vxqswij1GBT+Ryxs
 sHTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797254168; x=1797858968;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=a3AK+rsYqWzZwWlyQNDYq7PH7n0Yjl9PuEa6XZiG0HM=;
 b=taBKpfyPmh+l+hXfDGpofY5z2ui5zkhx7ojjWLYb618ZXADmcsn7k8lX0Ma0VdU59b
 oi3Ol5Ml1qkaT+G0zRL0UihPOfeH8MyEhmXUjGvjB+oGgnooDxqTn5LVSkmXNjrU1hC+
 G0FK1tRr9MPQC4zzgJinSk3CUmMy8r+5xSDfdEFD5zfXmThIvaQU7Z8HEyMmwhCBzVuj
 7s6ZhprIcOyQCnTgurLLJya8SLaU1JOMd5HZW2tKbnxLmq/AUfM4wzBDx1q1U9M1cBe7
 yRz3IFTJ9WmRm9e8GeBZfNfOOBoLN707iiMwA4UWErcWbDup2+iPkVPTueO8krsXvuUO
 paAg==
X-Gm-Message-State: AB4q+uENNpWWjnnuukH++z/YjXqI9yOKaINqcSmxLtEjvNnNWu/vZWZl
 yM+X+me/Wj9ek1in6GRrTasMMUZuPV09jF+Fiifxnj3IH+c9baWdQO/ZjFwEmZTXAs/kAdZFaiA
 TQD65HsJ0Ud4t5r5aGNmA60QhIosQZklga3d8zYSbAE0fWjb1fQySRfLDn99RAVycmc1d
X-Gm-Gg: AZFdTZfCExsx8Mdqb+hbtIdht7T5ZHggfOdd3fd5l9DlESh8FsXvRX9J2V5YIe0fI3w
 kO+ckZr5dWU1/PhwPt2PsMpbot85MSfTTnuKVMNZnWLaIcMsf5n6MGOBMYH2dfv0rM8vEjm15PP
 papSqVU2pJwjGghIuOc6e2dWKW6qrRRkdQ57BGuhZ0npSM7CK4NWHU8Isb+PCePQwsyTnhBO9Rr
 SJrUr2pz9qTasI6BtUQGPZQQ9L7QqM/RBYlTVSHnsRVcdEnlctgd3iM08xTC2F0kOQiM/p1pJNm
 rnUHxvXFPEOL2RdrbI9+pO/8ISyGfcQwq8CdVdTjdZmLUp438CWvebXBFS96J2nsOU34t0MTG8a
 /dMibLD5RpWPiuSkm7CkATtR1fG0lB5sJ8xisCftMFjsFSMrLcbQrgPkceLWQAPy4mEtnDQLDmm
 efKR6Vh9sIK7Jd7zOLFXBk36e1wwPKQRN+zStMj92bscddeAU3xKELEhtYMoXCJlbyrdNWilqvY
 KctmgCf/H1/IMRWEtwvC/TGuT3zkYC56e5dkeHyAPn4cO+zyvkElPur8CSQ4okiM/a1hXPC8zHa
 FgmhWeqAHeOTIaXDLhtO1P48JD2n/y9BE4zIp4HA2jPfnM2TpcvOVFZ2+VGx/s+k+cAFuF+Rfv2
 CMt6YHZrsMBJMs3154lrgKv7hhezW+J7HL4HSVSyNp2aTdUveHLPKIE6c28q4amIybKEG4/aJSP
 XvB2XcYxDIVjox+BIxW1xrg7ighx0NIqim6i/74w==
X-Received: by 2002:a5d:54c6:0:b0:48c:7143:610c with SMTP id
 ffacd0b85a97d-4e4e7cc947emr9913012f8f.36.1797254168059; 
 Mon, 14 Dec 2026 05:16:08 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64c6d982csm10263040f8f.31.2026.12.14.05.16.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 05:16:07 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 14 Dec 2026 13:16:07 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 4
X-Gerrit-Change-Id: Ie9b2723486214232aad33991b267dc0ff4d1c535
X-Gerrit-Change-Number: 2150
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2150?usp=email>
X-Gerrit-Commit: b0d6694e90d89fb5fafd6c90ce2b0361711578cb
In-Reply-To: <gerrit.1794064436000.Ie9b2723486214232aad33991b267dc0ff4d1c535@gerrit.openvpn.net>
References: <gerrit.1794064436000.Ie9b2723486214232aad33991b267dc0ff4d1c535@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk0MDY0NDM2MDAwLkllOWIyNzIzNDg2MjE0MjMyYWFkMzM5OTFiMjY3ZGMwZmY0ZDFjNTM1QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <304f35f24dfd0fce97fa973691a8d500f0ca39b6-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xd5uY-000000006wM-47L6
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
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============3217596859168434380=="
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3217596859168434380==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="NuAbXz8uoRI="; charset=UTF-8

--NuAbXz8uoRI=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#4) to the change originally cre=
ated by R=C4=83zvan Cojocaru=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2150?usp=3Demail )

The following approvals got outdated and were removed=
:
Code-Review+2 by Gert Doering


Change subject: route: add route_exec() f=
or the per-OS route commands
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E

route: add route_exec() for the per-OS route commands

The=
 non-Windows add and delete paths that run the route command all
log it, ru=
n it with openvpn_execve_check() and turn the result into
RTA_SUCCESS or RT=
A_ERROR=2E Do that in one helper=2E

Change-Id: Ie9b2723486214232aad33991b2=
67dc0ff4d1c535
Signed-off-by: Razvan Cojocaru <razvanc@mailbox=2Eorg>
Acked=
-by: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit URL: https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/2150
Message-Id: <20261214101050=2E27536-1-gert@gre=
enie=2Emuc=2Ede>
URL: https://lore=2Ekernel=2Eorg/openvpn-devel/20261214101=
050=2E27536-1-gert@greenie=2Emuc=2Ede
Signed-off-by: Gert Doering <gert@gre=
enie=2Emuc=2Ede>
---
M src/openvpn/route=2Ec
1 file changed, 32 insertions(=
+), 55 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn=
 refs/changes/50/2150/4

diff --git a/src/openvpn/route=2Ec b/src/openvpn/r=
oute=2Ec
index 5f192fb=2E=2E9836141 100644
--- a/src/openvpn/route=2Ec
+++ =
b/src/openvpn/route=2Ec
@@ -1449,6 +1449,16 @@
 }
 #endif
 
+#if !defined(R=
OUTE_NET_API) && !defined(TARGET_ANDROID) && !defined(_WIN32)
+/* Log and r=
un a route command, returning RTA_SUCCESS or RTA_ERROR */
+static int
+rout=
e_exec(const struct argv *argv, const struct env_set *es, const char *error=
_message)
+{
+    argv_msg(D_ROUTE, argv);
+    return openvpn_execve_check=
(argv, es, 0, error_message) ? RTA_SUCCESS : RTA_ERROR;
+}
+#endif
+
 bool
=
 add_route(struct route_ipv4 *r, const struct tuntap *tt, unsigned int flag=
s,
           const struct route_gateway_info *rgi, /* may be NULL */
@@ -1=
607,9 +1617,7 @@
         argv_printf_cat(&argv, "%d", r->metric);
     }
 =

-    argv_msg(D_ROUTE, &argv);
-    bool ret =3D openvpn_execve_check(&arg=
v, es, 0, "ERROR: Solaris route add command failed");
-    status =3D ret ?=
 RTA_SUCCESS : RTA_ERROR;
+    status =3D route_exec(&argv, es, "ERROR: Sol=
aris route add command failed");
 
 #elif defined(TARGET_DARWIN)
 
@@ -1634=
,9 +1642,7 @@
         argv_printf_cat(&argv, "-net %s %s %s", network, gat=
eway, netmask);
     }
 
-    argv_msg(D_ROUTE, &argv);
-    bool ret =3D o=
penvpn_execve_check(&argv, es, 0, "ERROR: OS X route add command failed");
=
-    status =3D ret ? RTA_SUCCESS : RTA_ERROR;
+    status =3D route_exec(&=
argv, es, "ERROR: OS X route add command failed");
 
 #elif defined(TARGET_=
OPENBSD) || defined(TARGET_NETBSD)
 
@@ -1653,18 +1659,14 @@
 
     /* FIXM=
E -- add on-link support for OpenBSD/NetBSD */
 
-    argv_msg(D_ROUTE, &ar=
gv);
-    bool ret =3D openvpn_execve_check(&argv, es, 0, "ERROR: OpenBSD/N=
etBSD route add command failed");
-    status =3D ret ? RTA_SUCCESS : RTA_E=
RROR;
+    status =3D route_exec(&argv, es, "ERROR: OpenBSD/NetBSD route ad=
d command failed");
 
 #elif defined(TARGET_AIX)
 
     {
         int netb=
its =3D netmask_to_netbits2(r->netmask);
         argv_printf(&argv, "%s ad=
d -net %s/%d %s", ROUTE_PATH, network, netbits, gateway);
-        argv_msg=
(D_ROUTE, &argv);
-        bool ret =3D openvpn_execve_check(&argv, es, 0, =
"ERROR: AIX route add command failed");
-        status =3D ret ? RTA_SUCCE=
SS : RTA_ERROR;
+        status =3D route_exec(&argv, es, "ERROR: AIX route=
 add command failed");
     }
 
 #elif defined(TARGET_HAIKU)
@@ -1672,9 +16=
74,7 @@
     /* ex: route add /dev/net/ipro1000/0 0=2E0=2E0=2E0 gw 192=2E16=
8=2E1=2E1 netmask 128=2E0=2E0=2E0 */
     argv_printf(&argv, "%s add %s ine=
t %s gw %s netmask %s", ROUTE_PATH, rgi->iface, network,
                 g=
ateway, netmask);
-    argv_msg(D_ROUTE, &argv);
-    bool ret =3D openvpn_=
execve_check(&argv, es, 0, "ERROR: Haiku inet route add command failed");
-=
    status =3D ret ? RTA_SUCCESS : RTA_ERROR;
+    status =3D route_exec(&a=
rgv, es, "ERROR: Haiku inet route add command failed");
 
 #else  /* if def=
ined(ROUTE_NET_API) */
     msg(M_FATAL,
@@ -1864,9 +1864,7 @@
         arg=
v_printf_cat(&argv, "0");
     }
 
-    argv_msg(D_ROUTE, &argv);
-    bool=
 ret =3D openvpn_execve_check(&argv, es, 0, "ERROR: Solaris route add -inet=
6 command failed");
-    status =3D ret ? RTA_SUCCESS : RTA_ERROR;
+    sta=
tus =3D route_exec(&argv, es, "ERROR: Solaris route add -inet6 command fail=
ed");
 
 #elif defined(TARGET_DARWIN)
 
@@ -1881,42 +1879,32 @@
         ar=
gv_printf_cat(&argv, "-iface %s", device);
     }
 
-    argv_msg(D_ROUTE, =
&argv);
-    bool ret =3D openvpn_execve_check(&argv, es, 0, "ERROR: MacOS =
X route add -inet6 command failed");
-    status =3D ret ? RTA_SUCCESS : RT=
A_ERROR;
+    status =3D route_exec(&argv, es, "ERROR: MacOS X route add -i=
net6 command failed");
 
 #elif defined(TARGET_OPENBSD)
 
     argv_printf(=
&argv, "%s add -inet6 %s -prefixlen %d %s", ROUTE_PATH, network, r6->netbit=
s,
                 gateway);
 
-    argv_msg(D_ROUTE, &argv);
-    bool re=
t =3D openvpn_execve_check(&argv, es, 0, "ERROR: OpenBSD route add -inet6 c=
ommand failed");
-    status =3D ret ? RTA_SUCCESS : RTA_ERROR;
+    status=
 =3D route_exec(&argv, es, "ERROR: OpenBSD route add -inet6 command failed"=
);
 
 #elif defined(TARGET_NETBSD)
 
     argv_printf(&argv, "%s add -inet6=
 %s/%d %s", ROUTE_PATH, network, r6->netbits, gateway);
 
-    argv_msg(D_R=
OUTE, &argv);
-    bool ret =3D openvpn_execve_check(&argv, es, 0, "ERROR: =
NetBSD route add -inet6 command failed");
-    status =3D ret ? RTA_SUCCESS=
 : RTA_ERROR;
+    status =3D route_exec(&argv, es, "ERROR: NetBSD route ad=
d -inet6 command failed");
 
 #elif defined(TARGET_AIX)
 
     argv_printf(=
&argv, "%s add -inet6 %s/%d %s", ROUTE_PATH, network, r6->netbits, gateway)=
;
-    argv_msg(D_ROUTE, &argv);
-    bool ret =3D openvpn_execve_check(&ar=
gv, es, 0, "ERROR: AIX route add command failed");
-    status =3D ret ? RT=
A_SUCCESS : RTA_ERROR;
+    status =3D route_exec(&argv, es, "ERROR: AIX ro=
ute add command failed");
 
 #elif defined(TARGET_HAIKU)
 
     /* ex: rout=
e add /dev/net/ipro1000/0 inet6 :: gw beef::cafe prefixlen 64 */
     argv_=
printf(&argv, "%s add %s inet6 %s gw %s prefixlen %d", ROUTE_PATH, r6->ifac=
e, network,
                 gateway, r6->netbits);
-    argv_msg(D_ROUTE, =
&argv);
-    bool ret =3D openvpn_execve_check(&argv, es, 0, "ERROR: Haiku =
inet6 route add command failed");
-    status =3D ret ? RTA_SUCCESS : RTA_E=
RROR;
+    status =3D route_exec(&argv, es, "ERROR: Haiku inet6 route add c=
ommand failed");
 
 #else  /* if defined(ROUTE_NET_API) */
     msg(M_FATAL=
,
@@ -2029,8 +2017,7 @@
 
     argv_printf(&argv, "%s delete %s -netmask %s=
 %s", ROUTE_PATH, network, netmask, gateway);
 
-    argv_msg(D_ROUTE, &arg=
v);
-    openvpn_execve_check(&argv, es, 0, "ERROR: Solaris route delete co=
mmand failed");
+    route_exec(&argv, es, "ERROR: Solaris route delete com=
mand failed");
 
 #elif defined(TARGET_DARWIN)
 
@@ -2044,15 +2031,13 @@
  =
       argv_printf(&argv, "%s delete -net %s %s %s", ROUTE_PATH, network, g=
ateway, netmask);
     }
 
-    argv_msg(D_ROUTE, &argv);
-    openvpn_exec=
ve_check(&argv, es, 0, "ERROR: OS X route delete command failed");
+    rou=
te_exec(&argv, es, "ERROR: OS X route delete command failed");
 
 #elif def=
ined(TARGET_OPENBSD) || defined(TARGET_NETBSD)
 
     argv_printf(&argv, "%=
s delete -net %s %s -netmask %s", ROUTE_PATH, network, gateway, netmask);
 =

-    argv_msg(D_ROUTE, &argv);
-    openvpn_execve_check(&argv, es, 0, "ER=
ROR: OpenBSD/NetBSD route delete command failed");
+    route_exec(&argv, e=
s, "ERROR: OpenBSD/NetBSD route delete command failed");
 
 #elif defined(T=
ARGET_ANDROID)
     /* Avoids the unused variables warnings that all other =
platforms use
@@ -2067,8 +2052,7 @@
     {
         int netbits =3D netmask=
_to_netbits2(r->netmask);
         argv_printf(&argv, "%s delete -net %s/%d=
 %s", ROUTE_PATH, network, netbits, gateway);
-        argv_msg(D_ROUTE, &a=
rgv);
-        openvpn_execve_check(&argv, es, 0, "ERROR: AIX route delete =
command failed");
+        route_exec(&argv, es, "ERROR: AIX route delete c=
ommand failed");
     }
 
 #elif defined(TARGET_HAIKU)
@@ -2076,8 +2060,7 @=
@
     /* ex: route delete /dev/net/ipro1000/0 inet 192=2E168=2E0=2E0 gw 19=
2=2E168=2E1=2E1 netmask 255=2E255=2E0=2E0 */
     argv_printf(&argv, "%s de=
lete %s inet %s gw %s netmask %s", ROUTE_PATH, rgi->iface, network,
       =
          gateway, netmask);
-    argv_msg(D_ROUTE, &argv);
-    openvpn_ex=
ecve_check(&argv, es, 0, "ERROR: Haiku inet route delete command failed");
=
+    route_exec(&argv, es, "ERROR: Haiku inet route delete command failed")=
;
 
 #else  /* if defined(ROUTE_NET_API) */
     msg(M_FATAL,
@@ -2182,8 +2=
165,7 @@
 
     argv_printf(&argv, "%s delete -inet6 %s/%d %s", ROUTE_PATH,=
 network, r6->netbits, gateway);
 
-    argv_msg(D_ROUTE, &argv);
-    open=
vpn_execve_check(&argv, es, 0, "ERROR: Solaris route delete -inet6 command =
failed");
+    route_exec(&argv, es, "ERROR: Solaris route delete -inet6 co=
mmand failed");
 
 #elif defined(TARGET_DARWIN)
 
@@ -2198,29 +2180,25 @@
 =
        argv_printf_cat(&argv, "-iface %s", device);
     }
 
-    argv_msg=
(D_ROUTE, &argv);
-    openvpn_execve_check(&argv, es, 0, "ERROR: MacOS X r=
oute delete -inet6 command failed");
+    route_exec(&argv, es, "ERROR: Mac=
OS X route delete -inet6 command failed");
 
 #elif defined(TARGET_OPENBSD)=

 
     argv_printf(&argv, "%s delete -inet6 %s -prefixlen %d %s", ROUTE_PA=
TH, network, r6->netbits,
                 gateway);
 
-    argv_msg(D_ROUT=
E, &argv);
-    openvpn_execve_check(&argv, es, 0, "ERROR: OpenBSD route de=
lete -inet6 command failed");
+    route_exec(&argv, es, "ERROR: OpenBSD ro=
ute delete -inet6 command failed");
 
 #elif defined(TARGET_NETBSD)
 
     =
argv_printf(&argv, "%s delete -inet6 %s/%d %s", ROUTE_PATH, network, r6->ne=
tbits, gateway);
 
-    argv_msg(D_ROUTE, &argv);
-    openvpn_execve_check=
(&argv, es, 0, "ERROR: NetBSD route delete -inet6 command failed");
+    ro=
ute_exec(&argv, es, "ERROR: NetBSD route delete -inet6 command failed");
 
=
 #elif defined(TARGET_AIX)
 
     argv_printf(&argv, "%s delete -inet6 %s/%=
d %s", ROUTE_PATH, network, r6->netbits, gateway);
-    argv_msg(D_ROUTE, &=
argv);
-    openvpn_execve_check(&argv, es, 0, "ERROR: AIX route delete com=
mand failed");
+    route_exec(&argv, es, "ERROR: AIX route delete command =
failed");
 
 #elif defined(TARGET_ANDROID)
     msg(D_ROUTE_DEBUG, "Deletin=
g routes on Android is not possible/not "
@@ -2234,8 +2212,7 @@
     /* ex:=
 route delete /dev/net/ipro1000/0 inet6 :: gw beef::cafe prefixlen 64 */
  =
   argv_printf(&argv, "%s delete %s inet6 %s gw %s prefixlen %d", ROUTE_PAT=
H, r6->iface, network,
                 gateway, r6->netbits);
-    argv_ms=
g(D_ROUTE, &argv);
-    openvpn_execve_check(&argv, es, 0, "ERROR: Haiku in=
et6 route delete command failed");
+    route_exec(&argv, es, "ERROR: Haiku=
 inet6 route delete command failed");
 
 #else  /* if defined(ROUTE_NET_API=
) */
     msg(M_FATAL,

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c=
/openvpn/+/2150?usp=3Demail
To unsubscribe, or for help writing mail filter=
s, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-Messag=
eType: newpatchset
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Cha=
nge-Id: Ie9b2723486214232aad33991b267dc0ff4d1c535
Gerrit-Change-Number: 215=
0
Gerrit-PatchSet: 4
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2E=
org>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Revi=
ewer: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-CC: openvpn-devel <open=
vpn-devel@lists=2Esourceforge=2Enet>

--NuAbXz8uoRI=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #4</strong> to the change originally created by R=C4=
=83zvan Cojocaru=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/2150?usp=3Demail">View Change</a></p><p>The following approvals got ou=
tdated and were removed:
Code-Review+2 by Gert Doering</p><pre class=3D"blo=
cks" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">rou=
te: add route_exec() for the per-OS route commands<br><br>The non-Windows a=
dd and delete paths that run the route command all<br>log it, run it with o=
penvpn_execve_check() and turn the result into<br>RTA_SUCCESS or RTA_ERROR=
=2E Do that in one helper=2E<br><br>Change-Id: Ie9b2723486214232aad33991b26=
7dc0ff4d1c535<br>Signed-off-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&g=
t;<br>Acked-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>Gerrit URL:=
 https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2150<br>Message-Id: &lt;2026121=
4101050=2E27536-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://lore=2Ekernel=
=2Eorg/openvpn-devel/20261214101050=2E27536-1-gert@greenie=2Emuc=2Ede<br>Si=
gned-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M src/o=
penvpn/route=2Ec<br>1 file changed, 32 insertions(+), 55 deletions(-)<br><b=
r></pre><pre class=3D"blocks" style=3D"font-family: monospace,monospace; wh=
ite-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn r=
efs/changes/50/2150/4</pre><pre style=3D"font-family: monospace,monospace; =
white-space: pre-wrap;"><span>diff --git a/src/openvpn/route=2Ec b/src/open=
vpn/route=2Ec</span><br><span>index 5f192fb=2E=2E9836141 100644</span><br><=
span>--- a/src/openvpn/route=2Ec</span><br><span>+++ b/src/openvpn/route=2E=
c</span><br><span>@@ -1449,6 +1449,16 @@</span><br><span> }</span><br><span=
> #endif</span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+#if !defined(ROUTE_NET_API) &amp;&amp; !defined(TARGET_ANDROID) &amp=
;&amp; !defined(_WIN32)</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+/* Log and run a route command, returning RTA_SUCCESS or RTA_ERROR */</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+static int</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+route_exec(const struct argv *=
argv, const struct env_set *es, const char *error_message)</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    argv_msg(D_ROUTE, argv);</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    return openvpn_execve_check(argv, es, 0, =
error_message) ? RTA_SUCCESS : RTA_ERROR;</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+#endif</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><b=
r><span> bool</span><br><span> add_route(struct route_ipv4 *r, const struct=
 tuntap *tt, unsigned int flags,</span><br><span>           const struct ro=
ute_gateway_info *rgi, /* may be NULL */</span><br><span>@@ -1607,9 +1617,7=
 @@</span><br><span>         argv_printf_cat(&amp;argv, &quot;%d&quot;, r-&=
gt;metric);</span><br><span>     }</span><br><span> </span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    argv_msg(D_ROUTE, &amp;argv);</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-    bool ret =3D openvpn_execve=
_check(&amp;argv, es, 0, &quot;ERROR: Solaris route add command failed&quot=
;);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    status =3D ret=
 ? RTA_SUCCESS : RTA_ERROR;</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    status =3D route_exec(&amp;argv, es, &quot;ERROR: Solaris route=
 add command failed&quot;);</span><br><span> </span><br><span> #elif define=
d(TARGET_DARWIN)</span><br><span> </span><br><span>@@ -1634,9 +1642,7 @@</s=
pan><br><span>         argv_printf_cat(&amp;argv, &quot;-net %s %s %s&quot;=
, network, gateway, netmask);</span><br><span>     }</span><br><span> </spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-    argv_msg(D_ROUTE, &amp=
;argv);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    bool ret =
=3D openvpn_execve_check(&amp;argv, es, 0, &quot;ERROR: OS X route add comm=
and failed&quot;);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
 status =3D ret ? RTA_SUCCESS : RTA_ERROR;</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    status =3D route_exec(&amp;argv, es, &quot;ERROR=
: OS X route add command failed&quot;);</span><br><span> </span><br><span> =
#elif defined(TARGET_OPENBSD) || defined(TARGET_NETBSD)</span><br><span> </=
span><br><span>@@ -1653,18 +1659,14 @@</span><br><span> </span><br><span>  =
   /* FIXME -- add on-link support for OpenBSD/NetBSD */</span><br><span> <=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-    argv_msg(D_ROUTE, =
&amp;argv);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    bool r=
et =3D openvpn_execve_check(&amp;argv, es, 0, &quot;ERROR: OpenBSD/NetBSD r=
oute add command failed&quot;);</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-    status =3D ret ? RTA_SUCCESS : RTA_ERROR;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    status =3D route_exec(&amp;argv, es=
, &quot;ERROR: OpenBSD/NetBSD route add command failed&quot;);</span><br><s=
pan> </span><br><span> #elif defined(TARGET_AIX)</span><br><span> </span><b=
r><span>     {</span><br><span>         int netbits =3D netmask_to_netbits2=
(r-&gt;netmask);</span><br><span>         argv_printf(&amp;argv, &quot;%s a=
dd -net %s/%d %s&quot;, ROUTE_PATH, network, netbits, gateway);</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-        argv_msg(D_ROUTE, &amp;ar=
gv);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        bool ret =
=3D openvpn_execve_check(&amp;argv, es, 0, &quot;ERROR: AIX route add comma=
nd failed&quot;);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    =
    status =3D ret ? RTA_SUCCESS : RTA_ERROR;</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+        status =3D route_exec(&amp;argv, es, &quo=
t;ERROR: AIX route add command failed&quot;);</span><br><span>     }</span>=
<br><span> </span><br><span> #elif defined(TARGET_HAIKU)</span><br><span>@@=
 -1672,9 +1674,7 @@</span><br><span>     /* ex: route add /dev/net/ipro1000=
/0 0=2E0=2E0=2E0 gw 192=2E168=2E1=2E1 netmask 128=2E0=2E0=2E0 */</span><br>=
<span>     argv_printf(&amp;argv, &quot;%s add %s inet %s gw %s netmask %s&=
quot;, ROUTE_PATH, rgi-&gt;iface, network,</span><br><span>                =
 gateway, netmask);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
  argv_msg(D_ROUTE, &amp;argv);</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-    bool ret =3D openvpn_execve_check(&amp;argv, es, 0, &quot;ERR=
OR: Haiku inet route add command failed&quot;);</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-    status =3D ret ? RTA_SUCCESS : RTA_ERROR;</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    status =3D route_ex=
ec(&amp;argv, es, &quot;ERROR: Haiku inet route add command failed&quot;);<=
/span><br><span> </span><br><span> #else  /* if defined(ROUTE_NET_API) */</=
span><br><span>     msg(M_FATAL,</span><br><span>@@ -1864,9 +1864,7 @@</spa=
n><br><span>         argv_printf_cat(&amp;argv, &quot;0&quot;);</span><br><=
span>     }</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, =
40%);">-    argv_msg(D_ROUTE, &amp;argv);</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-    bool ret =3D openvpn_execve_check(&amp;argv, es, 0,=
 &quot;ERROR: Solaris route add -inet6 command failed&quot;);</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-    status =3D ret ? RTA_SUCCESS : =
RTA_ERROR;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    statu=
s =3D route_exec(&amp;argv, es, &quot;ERROR: Solaris route add -inet6 comma=
nd failed&quot;);</span><br><span> </span><br><span> #elif defined(TARGET_D=
ARWIN)</span><br><span> </span><br><span>@@ -1881,42 +1879,32 @@</span><br>=
<span>         argv_printf_cat(&amp;argv, &quot;-iface %s&quot;, device);</=
span><br><span>     }</span><br><span> </span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-    argv_msg(D_ROUTE, &amp;argv);</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    bool ret =3D openvpn_execve_check(&amp;=
argv, es, 0, &quot;ERROR: MacOS X route add -inet6 command failed&quot;);</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-    status =3D ret ? RT=
A_SUCCESS : RTA_ERROR;</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    status =3D route_exec(&amp;argv, es, &quot;ERROR: MacOS X route add =
-inet6 command failed&quot;);</span><br><span> </span><br><span> #elif defi=
ned(TARGET_OPENBSD)</span><br><span> </span><br><span>     argv_printf(&amp=
;argv, &quot;%s add -inet6 %s -prefixlen %d %s&quot;, ROUTE_PATH, network, =
r6-&gt;netbits,</span><br><span>                 gateway);</span><br><span>=
 </span><br><span style=3D"color: hsl(0, 100%, 40%);">-    argv_msg(D_ROUTE=
, &amp;argv);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    bool=
 ret =3D openvpn_execve_check(&amp;argv, es, 0, &quot;ERROR: OpenBSD route =
add -inet6 command failed&quot;);</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-    status =3D ret ? RTA_SUCCESS : RTA_ERROR;</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    status =3D route_exec(&amp;argv, =
es, &quot;ERROR: OpenBSD route add -inet6 command failed&quot;);</span><br>=
<span> </span><br><span> #elif defined(TARGET_NETBSD)</span><br><span> </sp=
an><br><span>     argv_printf(&amp;argv, &quot;%s add -inet6 %s/%d %s&quot;=
, ROUTE_PATH, network, r6-&gt;netbits, gateway);</span><br><span> </span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-    argv_msg(D_ROUTE, &amp;arg=
v);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    bool ret =3D o=
penvpn_execve_check(&amp;argv, es, 0, &quot;ERROR: NetBSD route add -inet6 =
command failed&quot;);</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-    status =3D ret ? RTA_SUCCESS : RTA_ERROR;</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    status =3D route_exec(&amp;argv, es, &quot;E=
RROR: NetBSD route add -inet6 command failed&quot;);</span><br><span> </spa=
n><br><span> #elif defined(TARGET_AIX)</span><br><span> </span><br><span>  =
   argv_printf(&amp;argv, &quot;%s add -inet6 %s/%d %s&quot;, ROUTE_PATH, n=
etwork, r6-&gt;netbits, gateway);</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-    argv_msg(D_ROUTE, &amp;argv);</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-    bool ret =3D openvpn_execve_check(&amp;argv, es=
, 0, &quot;ERROR: AIX route add command failed&quot;);</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-    status =3D ret ? RTA_SUCCESS : RTA_ERR=
OR;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    status =3D r=
oute_exec(&amp;argv, es, &quot;ERROR: AIX route add command failed&quot;);<=
/span><br><span> </span><br><span> #elif defined(TARGET_HAIKU)</span><br><s=
pan> </span><br><span>     /* ex: route add /dev/net/ipro1000/0 inet6 :: gw=
 beef::cafe prefixlen 64 */</span><br><span>     argv_printf(&amp;argv, &qu=
ot;%s add %s inet6 %s gw %s prefixlen %d&quot;, ROUTE_PATH, r6-&gt;iface, n=
etwork,</span><br><span>                 gateway, r6-&gt;netbits);</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-    argv_msg(D_ROUTE, &amp;arg=
v);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    bool ret =3D o=
penvpn_execve_check(&amp;argv, es, 0, &quot;ERROR: Haiku inet6 route add co=
mmand failed&quot;);</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
   status =3D ret ? RTA_SUCCESS : RTA_ERROR;</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    status =3D route_exec(&amp;argv, es, &quot;ERR=
OR: Haiku inet6 route add command failed&quot;);</span><br><span> </span><b=
r><span> #else  /* if defined(ROUTE_NET_API) */</span><br><span>     msg(M_=
FATAL,</span><br><span>@@ -2029,8 +2017,7 @@</span><br><span> </span><br><s=
pan>     argv_printf(&amp;argv, &quot;%s delete %s -netmask %s %s&quot;, RO=
UTE_PATH, network, netmask, gateway);</span><br><span> </span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-    argv_msg(D_ROUTE, &amp;argv);</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-    openvpn_execve_check(&amp=
;argv, es, 0, &quot;ERROR: Solaris route delete command failed&quot;);</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    route_exec(&amp;argv=
, es, &quot;ERROR: Solaris route delete command failed&quot;);</span><br><s=
pan> </span><br><span> #elif defined(TARGET_DARWIN)</span><br><span> </span=
><br><span>@@ -2044,15 +2031,13 @@</span><br><span>         argv_printf(&am=
p;argv, &quot;%s delete -net %s %s %s&quot;, ROUTE_PATH, network, gateway, =
netmask);</span><br><span>     }</span><br><span> </span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-    argv_msg(D_ROUTE, &amp;argv);</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-    openvpn_execve_check(&amp;argv=
, es, 0, &quot;ERROR: OS X route delete command failed&quot;);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    route_exec(&amp;argv, es, &q=
uot;ERROR: OS X route delete command failed&quot;);</span><br><span> </span=
><br><span> #elif defined(TARGET_OPENBSD) || defined(TARGET_NETBSD)</span><=
br><span> </span><br><span>     argv_printf(&amp;argv, &quot;%s delete -net=
 %s %s -netmask %s&quot;, ROUTE_PATH, network, gateway, netmask);</span><br=
><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-    argv_msg(=
D_ROUTE, &amp;argv);</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
   openvpn_execve_check(&amp;argv, es, 0, &quot;ERROR: OpenBSD/NetBSD route=
 delete command failed&quot;);</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    route_exec(&amp;argv, es, &quot;ERROR: OpenBSD/NetBSD route =
delete command failed&quot;);</span><br><span> </span><br><span> #elif defi=
ned(TARGET_ANDROID)</span><br><span>     /* Avoids the unused variables war=
nings that all other platforms use</span><br><span>@@ -2067,8 +2052,7 @@</s=
pan><br><span>     {</span><br><span>         int netbits =3D netmask_to_ne=
tbits2(r-&gt;netmask);</span><br><span>         argv_printf(&amp;argv, &quo=
t;%s delete -net %s/%d %s&quot;, ROUTE_PATH, network, netbits, gateway);</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-        argv_msg(D_ROUTE=
, &amp;argv);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        =
openvpn_execve_check(&amp;argv, es, 0, &quot;ERROR: AIX route delete comman=
d failed&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     route_exec(&amp;argv, es, &quot;ERROR: AIX route delete command failed=
&quot;);</span><br><span>     }</span><br><span> </span><br><span> #elif de=
fined(TARGET_HAIKU)</span><br><span>@@ -2076,8 +2060,7 @@</span><br><span> =
    /* ex: route delete /dev/net/ipro1000/0 inet 192=2E168=2E0=2E0 gw 192=
=2E168=2E1=2E1 netmask 255=2E255=2E0=2E0 */</span><br><span>     argv_print=
f(&amp;argv, &quot;%s delete %s inet %s gw %s netmask %s&quot;, ROUTE_PATH,=
 rgi-&gt;iface, network,</span><br><span>                 gateway, netmask)=
;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    argv_msg(D_ROUTE=
, &amp;argv);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    open=
vpn_execve_check(&amp;argv, es, 0, &quot;ERROR: Haiku inet route delete com=
mand failed&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    route_exec(&amp;argv, es, &quot;ERROR: Haiku inet route delete command =
failed&quot;);</span><br><span> </span><br><span> #else  /* if defined(ROUT=
E_NET_API) */</span><br><span>     msg(M_FATAL,</span><br><span>@@ -2182,8 =
+2165,7 @@</span><br><span> </span><br><span>     argv_printf(&amp;argv, &q=
uot;%s delete -inet6 %s/%d %s&quot;, ROUTE_PATH, network, r6-&gt;netbits, g=
ateway);</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-    argv_msg(D_ROUTE, &amp;argv);</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-    openvpn_execve_check(&amp;argv, es, 0, &quot;ERROR: So=
laris route delete -inet6 command failed&quot;);</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    route_exec(&amp;argv, es, &quot;ERROR: Sol=
aris route delete -inet6 command failed&quot;);</span><br><span> </span><br=
><span> #elif defined(TARGET_DARWIN)</span><br><span> </span><br><span>@@ -=
2198,29 +2180,25 @@</span><br><span>         argv_printf_cat(&amp;argv, &qu=
ot;-iface %s&quot;, device);</span><br><span>     }</span><br><span> </span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-    argv_msg(D_ROUTE, &amp;=
argv);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    openvpn_exe=
cve_check(&amp;argv, es, 0, &quot;ERROR: MacOS X route delete -inet6 comman=
d failed&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 route_exec(&amp;argv, es, &quot;ERROR: MacOS X route delete -inet6 command=
 failed&quot;);</span><br><span> </span><br><span> #elif defined(TARGET_OPE=
NBSD)</span><br><span> </span><br><span>     argv_printf(&amp;argv, &quot;%=
s delete -inet6 %s -prefixlen %d %s&quot;, ROUTE_PATH, network, r6-&gt;netb=
its,</span><br><span>                 gateway);</span><br><span> </span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-    argv_msg(D_ROUTE, &amp;argv=
);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    openvpn_execve_=
check(&amp;argv, es, 0, &quot;ERROR: OpenBSD route delete -inet6 command fa=
iled&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    rou=
te_exec(&amp;argv, es, &quot;ERROR: OpenBSD route delete -inet6 command fai=
led&quot;);</span><br><span> </span><br><span> #elif defined(TARGET_NETBSD)=
</span><br><span> </span><br><span>     argv_printf(&amp;argv, &quot;%s del=
ete -inet6 %s/%d %s&quot;, ROUTE_PATH, network, r6-&gt;netbits, gateway);</=
span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-    a=
rgv_msg(D_ROUTE, &amp;argv);</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-    openvpn_execve_check(&amp;argv, es, 0, &quot;ERROR: NetBSD route=
 delete -inet6 command failed&quot;);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    route_exec(&amp;argv, es, &quot;ERROR: NetBSD route d=
elete -inet6 command failed&quot;);</span><br><span> </span><br><span> #eli=
f defined(TARGET_AIX)</span><br><span> </span><br><span>     argv_printf(&a=
mp;argv, &quot;%s delete -inet6 %s/%d %s&quot;, ROUTE_PATH, network, r6-&gt=
;netbits, gateway);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
  argv_msg(D_ROUTE, &amp;argv);</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-    openvpn_execve_check(&amp;argv, es, 0, &quot;ERROR: AIX route=
 delete command failed&quot;);</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    route_exec(&amp;argv, es, &quot;ERROR: AIX route delete comm=
and failed&quot;);</span><br><span> </span><br><span> #elif defined(TARGET_=
ANDROID)</span><br><span>     msg(D_ROUTE_DEBUG, &quot;Deleting routes on A=
ndroid is not possible/not &quot;</span><br><span>@@ -2234,8 +2212,7 @@</sp=
an><br><span>     /* ex: route delete /dev/net/ipro1000/0 inet6 :: gw beef:=
:cafe prefixlen 64 */</span><br><span>     argv_printf(&amp;argv, &quot;%s =
delete %s inet6 %s gw %s prefixlen %d&quot;, ROUTE_PATH, r6-&gt;iface, netw=
ork,</span><br><span>                 gateway, r6-&gt;netbits);</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-    argv_msg(D_ROUTE, &amp;argv);=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    openvpn_execve_ch=
eck(&amp;argv, es, 0, &quot;ERROR: Haiku inet6 route delete command failed&=
quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    route_ex=
ec(&amp;argv, es, &quot;ERROR: Haiku inet6 route delete command failed&quot=
;);</span><br><span> </span><br><span> #else  /* if defined(ROUTE_NET_API) =
*/</span><br><span>     msg(M_FATAL,</span><br></pre><p>To view, visit <a h=
ref=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2150?usp=3Demail">change =
2150</a>=2E To unsubscribe, or for help writing mail filters, visit <a href=
=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p=
><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscop=
e itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link ite=
mprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2150?usp=
=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<=
div style=3D"display:none"> Gerrit-MessageType: newpatchset </div>
<div sty=
le=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:n=
one"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Chan=
ge-Id: Ie9b2723486214232aad33991b267dc0ff4d1c535 </div>
<div style=3D"displ=
ay:none"> Gerrit-Change-Number: 2150 </div>
<div style=3D"display:none"> Ge=
rrit-PatchSet: 4 </div>
<div style=3D"display:none"> Gerrit-Owner: R=C4=83z=
van Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:non=
e"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>=

<div style=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt;gert@greeni=
e=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-dev=
el &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>

</body></html>
--NuAbXz8uoRI=--


--===============3217596859168434380==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3217596859168434380==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3217596859168434380==--

