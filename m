Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 283EB606A32D
	for <openvpn-devel@archiver.kernel.org>; Tue,  8 Dec 2026 20:56:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=CbE4zqm4;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=MMsDTibu;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=BjTblspn;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=fGKMXHZ/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LjBwAcF9x2d93FtJapVthY3RaNRZiSwJQV7rlTYXWW0=; b=CbE4zqm4oOA6hD4VgvkMi3MxMS
	u6U+ppFwKkwwWOMKgRQjpS1zHDSpCzs3m3/oaKrqB4hnEoEL1GBJTZ4WJoe57vmbNjS8o3be6Cgxt
	Qbv6FNbmmCHoho3NCpXdgTqZ5nGYnzsZ3KRdli6+ZDNNQeLb6fc5eW1h4AQOr7ilGPBA=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xb2EO-000000002Bm-3kDy;
	Tue, 08 Dec 2026 20:56:12 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xb2EN-000000002Bf-25wa
 for openvpn-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 20:56:11 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ElOfhhoc0Q6NBvGTYz4LmvNYRa1JIU+3E9eond22ORM=; b=MMsDTibu2yafvvmSUC+4KqLiMj
 bvPhY59lHuBiKJK/iRguMtlMrdE0MUlMm90+TV45702T3lyK/NfHc4mKi4qdO5/H2UAajh0ANbbvB
 tH/Ntld+0DKU/gVKKpirhH1MF15yCrRkO2nlo5jLf/esgo8FZytPsWV/NNbn8O0QP7Os=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ElOfhhoc0Q6NBvGTYz4LmvNYRa1JIU+3E9eond22ORM=; b=BjTblspn17JUywPdAA+F5VNIrT
 cwqEqTsedXYKO88MqaQAbvOqUyiWA2nao3olzw56duz7of5XyRP781HMvK7bdzA/GVEmy8zDsuqvA
 TRKHBuR3CxW0Zfls7ev+njBTFvERbVCAhu4Fx5xlvaseofTNDov413fLoPkMdnjb2eSc=;
Received: from mail-wr1-f41.google.com ([209.85.221.41])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xb2EL-000000007BQ-1E3W for openvpn-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 20:56:11 +0000
Received: by mail-wr1-f41.google.com with SMTP id
 ffacd0b85a97d-4ac08f4a0b2so197645f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 08 Dec 2026 12:56:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796763363; x=1797368163; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=ElOfhhoc0Q6NBvGTYz4LmvNYRa1JIU+3E9eond22ORM=;
 b=fGKMXHZ/CuJ+Yu8xvI0flNl48mWb6C2Sn77CzngEaQpfbjGR5HlkuyrCtFAW1aBePT
 cj3ULhtIzXTdi2V3p2snXb+uZ/NHEmjnrs9B72Gwktm1hARaL+tVbYNQq0FpP7mc06hy
 le1es/ipVa/vZLhpOBnoQJnquBDtPb0SMC9KF46NhPSliAYKE3zKpxQUrnHtDL351hku
 lBfgFg0bqfpMDA8ar9N48jp63GxzxLQU+UD942hFnysekZUEXCSlISaNg6sORmfPUy0Q
 oGU1JwwAQFMW3sQtj/Sbo874xNi3SdMRQGbbrl2uIWpv0fK18QBgvv9GLz784TmU8meC
 c2Gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796763363; x=1797368163;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=ElOfhhoc0Q6NBvGTYz4LmvNYRa1JIU+3E9eond22ORM=;
 b=sg8WuJuFm/7HdlPRMf650K6GseKnqv/wACy+F/plvPipZwK71AQ1MiodWJn66sLHwZ
 RN0Lv7/kYVTpneNTw+r7s9kyXHVfsxouAlSjLLH/fpXQuzHuYBF+FVNTJIIUQQUswKAu
 G/jSCPItAMVIHrY+8dWBrQqA108a2ED97NkkqjopMJ/jLMyUhHQe8O6sDTsTedfBYWnP
 8mDqdneUOACSK7XDEfNkyel3n6BaMdGDVgoKClteqb0ExGLAbyaz/VEzRGv/6SBygVBG
 mBIp+EZpMS4IZ/dO0PINhX9vLc6IJWUhRKy/LNYnj7LiSgvAPBtxIkR8zvEM4KAx5JEX
 +d/Q==
X-Gm-Message-State: AB4q+uF0+JHnXDUOouRqKv20dhm/vyKdZMjuV+vIUeQgrAOcYE08MN2j
 Ca3yeqOHXX2c4Jvtpf8nnVI191BgO2bK/VS/DhYrgq7zghnpxozJfITZ5VlrQlobAisMtCWib9g
 Ss/mMLvDja8q15kfIpeMykr3DQ6S3aQES504wKDZSdScM5z4KQu1YXq/FXXCP0uW/iDpRFaC7GK
 o9udxlkQ==
X-Gm-Gg: AZFdTZenFR03im2TFdB1RO7hkwxUEiEWfRQtwxKfunQTJHejrSnwzoh4gUKhCOuJ21O
 Sb5Vkdu2gd53j3ylaSIF46qt0pX2Ji/yki6SnlkN2sdfNAIfewEGqKkgadofoZ3MlId62LZzxw3
 xm8L5DSkOmQpQFhewzCxCxmZ7mZ/3fPyHC97LYVMQM4kXwXxnJVh3/6gWBRwFeKbGcERBUOXc1y
 uEUO0wPxltr4RwxR4Bj0pgQN7CC97cztPHSeZGEFo4vXlqG++h8aUgdQ5lHb1H6AM5xnbE2HTfH
 MkQeht8gOZ1kxHqmBl8T/AtwPjzTWSTvpcFyqrZGsuDnTXZ32iMz5PPhPmv4CWHcJ0R7sUZzXNW
 9mS6gdHKmvHlzpD38laLA1qUe8ngN/Z5MewPRfCKOysJODOry7BrrV8EggEOBj3MZHsrbR56ayb
 WE822MImMeedcJLR7yuDF8g+J+hky6TIeB3KrrgcBpSkFp6ubJ0v3wLp9QLrQZ3uyUYH0r/dSU6
 BWxVaN3WE128Fs7qMrkbTtG26ZtL8Iq+KZlqw02zK9d6I6SQ7d2UiWLIZpNhklizf+mrrrq67Do
 tNpfRnYdU3IwbHEzCqIN3JUWsEMNQwDnBVHkMGiRZVeQHw9Rri5aN0sxZDGOolrz7tYzyks9VMk
 z9fL1KCxzUQ3wzX87Hh0WOIuLRmZDaSfYYhgtveQ9+VM/ZoTxo66rTzPAB14Z/puoeSDLsxOgUp
 AFaOcWKmAeCykS2A==
X-Received: by 2002:a05:6000:258a:b0:4a4:7328:21f1 with SMTP id
 ffacd0b85a97d-4e047fedd30mr1062402f8f.24.1796763362326; 
 Tue, 08 Dec 2026 12:56:02 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e027be5d60sm1454039f8f.16.2026.12.08.12.55.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 12:55:59 -0800 (PST)
X-Google-Original-From: "Ralf Lici (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 8 Dec 2026 20:55:57 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 7
X-Gerrit-Change-Id: I72302403bddee4b0b0ee2441ae9e246f48d0bc81
X-Gerrit-Change-Number: 1734
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1734?usp=email>
X-Gerrit-Commit: baa990b34d493465d580dcacd69e8de90bd4034c
In-Reply-To: <gerrit.1782545314000.I72302403bddee4b0b0ee2441ae9e246f48d0bc81@gerrit.openvpn.net>
References: <gerrit.1782545314000.I72302403bddee4b0b0ee2441ae9e246f48d0bc81@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyNTQ1MzE0MDAwLkk3MjMwMjQwM2JkZGVlNGIwYjBlZTI0NDFhZTllMjQ2ZjQ4ZDBiYzgxQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <a4d94939cf866695709bcefbfbc97d220efc24b9-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xb2EL-000000007BQ-1E3W
Subject: [Openvpn-devel] [M] Change in openvpn[master]: Support pre-existing
 Linux DCO interfaces
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Ralf Lici \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: ralf@mandelbit.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, antonio@mandelbit.com
Cc: "Ralf Lici \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============2790865040926407795=="
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2790865040926407795==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="z/t8DjcRtpU="; charset=UTF-8

--z/t8DjcRtpU=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Antonio Quartulli, Arne Schwabe, Ralf=
 Lici=2E

Hello Antonio Quartulli, Arne Schwabe, 

I'd like you to reexamin=
e a change=2E Please visit

    https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/=
1734?usp=3Demail

to look at the new patch set (#7)=2E

The following appro=
vals got outdated and were removed:
Code-Review+2 by Antonio Quartulli

The=
 change is no longer submittable: Code-Review and checks~ChecksSubmitRule a=
re unsatisfied now=2E


Change subject: Support pre-existing Linux DCO inte=
rfaces
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

Supp=
ort pre-existing Linux DCO interfaces

When creating an ovpn interface retu=
rns -EEXIST, still retrieve the
ifindex and return the error to the generic=
 DCO open path=2E This lets the
caller mark the interface as pre-existing a=
nd avoid deleting it on
close=2E

Before accepting the existing interface, =
query its rtnetlink link info
and verify that it is an ovpn device with the=
 expected mode=2E The ovpn
mode is fixed at interface creation time, so att=
aching to an interface
created for the other mode cannot work=2E

Honor the=
 pre-existing state on close by skipping net_iface_del() for
persistent int=
erfaces=2E

Github: closes OpenVPN/openvpn#1064
Change-Id: I72302403bddee4b=
0b0ee2441ae9e246f48d0bc81
Signed-off-by: Ralf Lici <ralf@mandelbit=2Ecom>
-=
--
M src/openvpn/dco=2Eh
M src/openvpn/dco_linux=2Ec
M src/openvpn/dco_linu=
x=2Eh
M src/openvpn/networking=2Eh
M src/openvpn/networking_iproute2=2Ec
M =
src/openvpn/networking_sitnl=2Ec
M src/openvpn/networking_sitnl=2Eh
M tests=
/unit_tests/openvpn/mock_dco_dependencies=2Ec
8 files changed, 193 insertio=
ns(+), 29 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/open=
vpn refs/changes/34/1734/7

diff --git a/src/openvpn/dco=2Eh b/src/openvpn/=
dco=2Eh
index b0a8621=2E=2E6a253c3 100644
--- a/src/openvpn/dco=2Eh
+++ b/s=
rc/openvpn/dco=2Eh
@@ -109,7 +109,8 @@
 bool ovpn_dco_init(struct context *=
c);
 
 /**
- * Open/create a DCO interface
+ * Open/create a DCO interface =
and store its ifindex=2E
+ * If the interface already exists, save the ifin=
dex anyway and return -EEXIST=2E
  *
  * @param tt        the tuntap contex=
t
  * @param ctx       the networking API context
diff --git a/src/openvpn/=
dco_linux=2Ec b/src/openvpn/dco_linux=2Ec
index 87130cd=2E=2E9685e9a 100644=

--- a/src/openvpn/dco_linux=2Ec
+++ b/src/openvpn/dco_linux=2Ec
@@ -907,6 =
+907,19 @@
     CLEAR(*dco);
 }
 
+static const char *
+ovpn_mode_to_str(en=
um ovpn_mode mode)
+{
+    switch (mode)
+    {
+        case OVPN_MODE_P2P=
:
+            return "p2p";
+        case OVPN_MODE_MP:
+            retur=
n "server";
+    }
+    return "unknown";
+}
+
 int
 open_tun_dco(struct tu=
ntap *tt, openvpn_net_ctx_t *ctx, const char *dev)
 {
@@ -914,11 +927,30 @@=

     ASSERT(tt->type =3D=3D DEV_TYPE_TUN);
 
     int ret =3D net_iface_ne=
w(ctx, dev, OVPN_FAMILY_NAME, &tt->dco);
-    if (ret < 0)
+    if (ret < 0=
 && ret !=3D -EEXIST)
     {
         msg(D_DCO_DEBUG, "Cannot create DCO i=
nterface %s: %d", dev, ret);
         return ret;
     }
+    if (ret =3D=
=3D -EEXIST)
+    {
+        enum ovpn_mode mode;
+        int mode_ret =3D=
 net_iface_ovpn_mode(ctx, dev, &mode);
+
+        if (mode_ret < 0)
+      =
  {
+            msg(M_WARN, "DCO: cannot retrieve mode of existing interfa=
ce %s: %s (%d)", dev,
+                strerror(-mode_ret), mode_ret);
+   =
         return mode_ret;
+        }
+
+        if (mode !=3D tt->dco=2Eifm=
ode)
+        {
+            msg(M_WARN, "DCO: existing interface %s is in =
%s mode, expected %s mode",
+                dev, ovpn_mode_to_str(mode), o=
vpn_mode_to_str(tt->dco=2Eifmode));
+            return -EINVAL;
+        }=

+    }
 
     tt->dco=2Eifindex =3D if_nametoindex(dev);
     if (!tt->dco=
=2Eifindex)
@@ -926,7 +958,7 @@
         msg(M_FATAL, "DCO: cannot retrieve=
 ifindex for interface %s", dev);
     }
 
-    return 0;
+    return ret;
=
 }
 
 void
@@ -934,7 +966,10 @@
 {
     msg(D_DCO_DEBUG, __func__);
 
-    =
net_iface_del(ctx, tt->actual_name);
+    if (!tt->persistent_if)
+    {
+ =
       net_iface_del(ctx, tt->actual_name);
+    }
     ovpn_dco_uninit_net=
link(&tt->dco);
 }
 
diff --git a/src/openvpn/dco_linux=2Eh b/src/openvpn/d=
co_linux=2Eh
index c487581=2E=2Ea999d77 100644
--- a/src/openvpn/dco_linux=
=2Eh
+++ b/src/openvpn/dco_linux=2Eh
@@ -24,6 +24,7 @@
 #if defined(ENABLE_=
DCO) && defined(TARGET_LINUX)
 
 #include "event=2Eh"
+#include "networking=
_sitnl=2Eh"
 
 #include "ovpn_dco_linux=2Eh"
 
@@ -38,28 +39,6 @@
 typedef =
enum ovpn_key_slot dco_key_slot_t;
 typedef enum ovpn_cipher_alg dco_cipher=
_t;
 
-/* OVPN section */
-
-#ifndef IFLA_OVPN_MAX
-
-enum ovpn_mode
-{
-  =
  OVPN_MODE_P2P,
-    OVPN_MODE_MP,
-};
-
-enum ovpn_ifla_attrs
-{
-    IFL=
A_OVPN_UNSPEC =3D 0,
-    IFLA_OVPN_MODE,
-
-    __IFLA_OVPN_MAX,
-};
-
-#d=
efine IFLA_OVPN_MAX (__IFLA_OVPN_MAX - 1)
-
-#endif /* ifndef IFLA_OVPN_MAX=
 */
-
 typedef struct
 {
     /* socket used for synchronous request/reply =
transactions (commands and
diff --git a/src/openvpn/networking=2Eh b/src/op=
envpn/networking=2Eh
index 0cb5565=2E=2E8bddc27 100644
--- a/src/openvpn/ne=
tworking=2Eh
+++ b/src/openvpn/networking=2Eh
@@ -118,6 +118,19 @@
  */
 in=
t net_iface_type(const openvpn_net_ctx_t *ctx, const char *iface, char type=
[IFACE_TYPE_LEN_MAX]);
 
+#if defined(ENABLE_DCO) && defined(TARGET_LINUX)
=
+/**
+ * Retrieve the ovpn interface mode
+ *
+ * @param ctx       the impl=
ementation specific context
+ * @param iface     interface to query
+ * @pa=
ram mode      variable where the ovpn mode attribute will be stored
+ *
+ *=
 @return          0 on success, a negative error code otherwise
+ */
+int n=
et_iface_ovpn_mode(const openvpn_net_ctx_t *ctx, const char *iface, enum ov=
pn_mode *mode);
+#endif
+
 /**
  * Remove an interface
  *
diff --git a/src=
/openvpn/networking_iproute2=2Ec b/src/openvpn/networking_iproute2=2Ec
inde=
x b079757=2E=2E6b06c76 100644
--- a/src/openvpn/networking_iproute2=2Ec
+++=
 b/src/openvpn/networking_iproute2=2Ec
@@ -80,6 +80,16 @@
     return -1;
 =
}
 
+#if defined(ENABLE_DCO)
+int
+net_iface_ovpn_mode(const openvpn_net_ct=
x_t *ctx, const char *iface, enum ovpn_mode *mode)
+{
+    /* not supported=
 by iproute2 */
+    msg(M_WARN, "%s: operation not supported by iproute2 b=
ackend", __func__);
+    return -EOPNOTSUPP;
+}
+#endif
+
 int
 net_iface_d=
el(const openvpn_net_ctx_t *ctx, const char *iface)
 {
diff --git a/src/ope=
nvpn/networking_sitnl=2Ec b/src/openvpn/networking_sitnl=2Ec
index af4ed27=
=2E=2E7b925ac 100644
--- a/src/openvpn/networking_sitnl=2Ec
+++ b/src/openv=
pn/networking_sitnl=2Ec
@@ -1360,8 +1360,18 @@
     return 0;
 }
 
-int
-ne=
t_iface_type(const openvpn_net_ctx_t *ctx, const char *iface, char type[IFA=
CE_TYPE_LEN_MAX])
+/**
+ * Issue an RTM_GETLINK query for an interface and =
feed the reply to the given
+ * parsing callback=2E
+ *
+ * @param iface   =
  name of the interface to query
+ * @param cb        callback invoked with=
 the netlink reply
+ * @param arg       opaque argument passed through to t=
he callback
+ *
+ * @return          0 on success, a negative error code ot=
herwise
+ */
+static int
+sitnl_link_get(const char *iface, sitnl_parse_rep=
ly_cb cb, void *arg)
 {
     struct sitnl_link_req req =3D {};
     int ifi=
ndex =3D (int)if_nametoindex(iface);
@@ -1378,9 +1388,15 @@
     req=2Ei=2E=
ifi_family =3D AF_PACKET;
     req=2Ei=2Eifi_index =3D ifindex;
 
+    retu=
rn sitnl_send(&req=2En, 0, 0, cb, arg);
+}
+
+int
+net_iface_type(const ope=
nvpn_net_ctx_t *ctx, const char *iface, char type[IFACE_TYPE_LEN_MAX])
+{
 =
    memset(type, 0, IFACE_TYPE_LEN_MAX);
 
-    int ret =3D sitnl_send(&req=
=2En, 0, 0, sitnl_type_save, type);
+    int ret =3D sitnl_link_get(iface, =
sitnl_type_save, type);
     if (ret < 0)
     {
         msg(D_ROUTE, "%s:=
 cannot retrieve iface %s: %s (%d)", __func__, iface, strerror(-ret), ret);=

@@ -1392,6 +1408,82 @@
     return 0;
 }
 
+#if defined(ENABLE_DCO)
+stati=
c int
+sitnl_ovpn_mode_save(struct nlmsghdr *n, void *arg)
+{
+    struct i=
finfomsg *ifi =3D NLMSG_DATA(n);
+    struct rtattr *tb[IFLA_MAX + 1];
+   =
 struct rtattr *tb_link[IFLA_INFO_MAX + 1];
+    struct rtattr *tb_data[IFL=
A_OVPN_MAX + 1];
+    enum ovpn_mode *mode =3D arg;
+    uint8_t raw_mode;
=
+
+    if (n->nlmsg_type !=3D RTM_NEWLINK)
+    {
+        return -EINVAL;
=
+    }
+
+    if (n->nlmsg_len < NLMSG_LENGTH(sizeof(*ifi)))
+    {
+      =
  return -EINVAL;
+    }
+
+    sitnl_parse_rtattr(tb, IFLA_MAX, IFLA_RTA(i=
fi), IFLA_PAYLOAD(n));
+
+    if (!tb[IFLA_LINKINFO])
+    {
+        retur=
n -ENOENT;
+    }
+
+    sitnl_parse_rtattr_nested(tb_link, IFLA_INFO_MAX, =
tb[IFLA_LINKINFO]);
+
+    if (!tb_link[IFLA_INFO_KIND]
+        || strcmp(=
RTA_DATA(tb_link[IFLA_INFO_KIND]), OVPN_FAMILY_NAME) !=3D 0)
+    {
+      =
  return -EINVAL;
+    }
+
+    if (!tb_link[IFLA_INFO_DATA])
+    {
+     =
   return -ENOENT;
+    }
+
+    sitnl_parse_rtattr_nested(tb_data, IFLA_OV=
PN_MAX, tb_link[IFLA_INFO_DATA]);
+
+    if (!tb_data[IFLA_OVPN_MODE])
+   =
 {
+        return -ENOENT;
+    }
+
+    if (RTA_PAYLOAD(tb_data[IFLA_OVPN=
_MODE]) < sizeof(raw_mode))
+    {
+        return -EINVAL;
+    }
+
+    r=
aw_mode =3D *(uint8_t *)RTA_DATA(tb_data[IFLA_OVPN_MODE]);
+    *mode =3D (=
enum ovpn_mode)raw_mode;
+
+    return 0;
+}
+
+int
+net_iface_ovpn_mode(co=
nst openvpn_net_ctx_t *ctx, const char *iface, enum ovpn_mode *mode)
+{
+  =
  int ret =3D sitnl_link_get(iface, sitnl_ovpn_mode_save, mode);
+    if (r=
et < 0)
+    {
+        msg(D_ROUTE, "%s: cannot retrieve ovpn mode for ifa=
ce %s: %s (%d)", __func__, iface,
+            strerror(-ret), ret);
+     =
   return ret;
+    }
+
+    msg(D_ROUTE, "%s: mode of %s: %d", __func__, i=
face, *mode);
+
+    return 0;
+}
+#endif /* defined(ENABLE_DCO) */
+
 int
=
 net_iface_del(const openvpn_net_ctx_t *ctx, const char *iface)
 {
diff --g=
it a/src/openvpn/networking_sitnl=2Eh b/src/openvpn/networking_sitnl=2Eh
in=
dex 481cc36=2E=2E7a2d964 100644
--- a/src/openvpn/networking_sitnl=2Eh
+++ =
b/src/openvpn/networking_sitnl=2Eh
@@ -24,4 +24,30 @@
 typedef char openvpn=
_net_iface_t;
 typedef void *openvpn_net_ctx_t;
 
+#if defined(TARGET_LINUX=
)
+
+#include <linux/if_link=2Eh>
+
+#ifndef IFLA_OVPN_MAX
+
+enum ovpn_mod=
e
+{
+    OVPN_MODE_P2P,
+    OVPN_MODE_MP,
+};
+
+enum ovpn_ifla_attrs
+{
=
+    IFLA_OVPN_UNSPEC =3D 0,
+    IFLA_OVPN_MODE,
+
+    __IFLA_OVPN_MAX,
+=
};
+
+#define IFLA_OVPN_MAX (__IFLA_OVPN_MAX - 1)
+
+#endif /* ifndef IFLA_=
OVPN_MAX */
+
+#endif /* if defined(TARGET_LINUX) */
+
 #endif /* NETWORKIN=
G_SITNL_H_ */
diff --git a/tests/unit_tests/openvpn/mock_dco_dependencies=
=2Ec b/tests/unit_tests/openvpn/mock_dco_dependencies=2Ec
index e7f20f5=2E=
=2Ee6a54af 100644
--- a/tests/unit_tests/openvpn/mock_dco_dependencies=2Ec
=
+++ b/tests/unit_tests/openvpn/mock_dco_dependencies=2Ec
@@ -60,6 +60,14 @@=

     return 0;
 }
 
+#if defined(ENABLE_DCO) && defined(TARGET_LINUX)
+int=

+net_iface_ovpn_mode(const openvpn_net_ctx_t *ctx, const char *iface, enum=
 ovpn_mode *mode)
+{
+    return 0;
+}
+#endif
+
 int
 net_iface_del(const =
openvpn_net_ctx_t *ctx, const openvpn_net_iface_t *iface)
 {

-- 
To view, =
visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1734?usp=3Demail
To unsubs=
cribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2En=
et/settings?usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Project: op=
envpn
Gerrit-Branch: master
Gerrit-Change-Id: I72302403bddee4b0b0ee2441ae9e=
246f48d0bc81
Gerrit-Change-Number: 1734
Gerrit-PatchSet: 7
Gerrit-Owner: Ra=
lf Lici <ralf@mandelbit=2Ecom>
Gerrit-Reviewer: Antonio Quartulli <antonio@=
mandelbit=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>=

Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-=
Attention: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-Attention: Antonio Quart=
ulli <antonio@mandelbit=2Ecom>
Gerrit-Attention: Arne Schwabe <arne-openvpn=
@rfc2549=2Eorg>

--z/t8DjcRtpU=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Antonio Quartulli, Arne Schwabe, Ralf Lici=2E </p>
<p=
>Ralf Lici <strong>uploaded patch set #7</strong> to this change=2E</p><p><=
a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1734?usp=3Demail">View=
 Change</a></p><p>The following approvals got outdated and were removed:
Co=
de-Review+2 by Antonio Quartulli</p><p>The change is no longer submittable:=
 Code-Review and checks~ChecksSubmitRule are unsatisfied now=2E</p><pre cla=
ss=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-w=
rap;">Support pre-existing Linux DCO interfaces<br><br>When creating an ovp=
n interface returns -EEXIST, still retrieve the<br>ifindex and return the e=
rror to the generic DCO open path=2E This lets the<br>caller mark the inter=
face as pre-existing and avoid deleting it on<br>close=2E<br><br>Before acc=
epting the existing interface, query its rtnetlink link info<br>and verify =
that it is an ovpn device with the expected mode=2E The ovpn<br>mode is fix=
ed at interface creation time, so attaching to an interface<br>created for =
the other mode cannot work=2E<br><br>Honor the pre-existing state on close =
by skipping net_iface_del() for<br>persistent interfaces=2E<br><br>Github: =
closes OpenVPN/openvpn#1064<br>Change-Id: I72302403bddee4b0b0ee2441ae9e246f=
48d0bc81<br>Signed-off-by: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt;<br>---<br=
>M src/openvpn/dco=2Eh<br>M src/openvpn/dco_linux=2Ec<br>M src/openvpn/dco_=
linux=2Eh<br>M src/openvpn/networking=2Eh<br>M src/openvpn/networking_iprou=
te2=2Ec<br>M src/openvpn/networking_sitnl=2Ec<br>M src/openvpn/networking_s=
itnl=2Eh<br>M tests/unit_tests/openvpn/mock_dco_dependencies=2Ec<br>8 files=
 changed, 193 insertions(+), 29 deletions(-)<br><br></pre><pre class=3D"blo=
cks" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">git=
 pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/34/1734/7</pr=
e><pre style=3D"font-family: monospace,monospace; white-space: pre-wrap;"><=
span>diff --git a/src/openvpn/dco=2Eh b/src/openvpn/dco=2Eh</span><br><span=
>index b0a8621=2E=2E6a253c3 100644</span><br><span>--- a/src/openvpn/dco=2E=
h</span><br><span>+++ b/src/openvpn/dco=2Eh</span><br><span>@@ -109,7 +109,=
8 @@</span><br><span> bool ovpn_dco_init(struct context *c);</span><br><spa=
n> </span><br><span> /**</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">- * Open/create a DCO interface</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+ * Open/create a DCO interface and store its ifindex=2E</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+ * If the interface alrea=
dy exists, save the ifindex anyway and return -EEXIST=2E</span><br><span>  =
*</span><br><span>  * @param tt        the tuntap context</span><br><span> =
 * @param ctx       the networking API context</span><br><span>diff --git a=
/src/openvpn/dco_linux=2Ec b/src/openvpn/dco_linux=2Ec</span><br><span>inde=
x 87130cd=2E=2E9685e9a 100644</span><br><span>--- a/src/openvpn/dco_linux=
=2Ec</span><br><span>+++ b/src/openvpn/dco_linux=2Ec</span><br><span>@@ -90=
7,6 +907,19 @@</span><br><span>     CLEAR(*dco);</span><br><span> }</span><=
br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+static co=
nst char *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ovpn_mode=
_to_str(enum ovpn_mode mode)</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    switc=
h (mode)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        case OVPN_MODE_P2=
P:</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            retur=
n &quot;p2p&quot;;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       case OVPN_MODE_MP:</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+            return &quot;server&quot;;</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    return &quot;unknown&quot;;</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+</span><br><span> int</span><br><span> open_tun_dco(struct tuntap *tt,=
 openvpn_net_ctx_t *ctx, const char *dev)</span><br><span> {</span><br><spa=
n>@@ -914,11 +927,30 @@</span><br><span>     ASSERT(tt-&gt;type =3D=3D DEV_=
TYPE_TUN);</span><br><span> </span><br><span>     int ret =3D net_iface_new=
(ctx, dev, OVPN_FAMILY_NAME, &amp;tt-&gt;dco);</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-    if (ret &lt; 0)</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    if (ret &lt; 0 &amp;&amp; ret !=3D -EEXIST)</s=
pan><br><span>     {</span><br><span>         msg(D_DCO_DEBUG, &quot;Cannot=
 create DCO interface %s: %d&quot;, dev, ret);</span><br><span>         ret=
urn ret;</span><br><span>     }</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    if (ret =3D=3D -EEXIST)</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        enum ovpn_mode mode;</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        int mode_ret =3D net_iface_ovpn_mode(ctx, dev, &amp;=
mode);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        if (mode_ret &lt; 0)</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+            msg(M_WARN, &quot;DCO=
: cannot retrieve mode of existing interface %s: %s (%d)&quot;, dev,</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+                strerror(-=
mode_ret), mode_ret);</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+            return mode_ret;</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (mode !=
=3D tt-&gt;dco=2Eifmode)</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
       msg(M_WARN, &quot;DCO: existing interface %s is in %s mode, expected=
 %s mode&quot;,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
            dev, ovpn_mode_to_str(mode), ovpn_mode_to_str(tt-&gt;dco=2Eifmo=
de));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            re=
turn -EINVAL;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br>=
<span> </span><br><span>     tt-&gt;dco=2Eifindex =3D if_nametoindex(dev);<=
/span><br><span>     if (!tt-&gt;dco=2Eifindex)</span><br><span>@@ -926,7 +=
958,7 @@</span><br><span>         msg(M_FATAL, &quot;DCO: cannot retrieve i=
findex for interface %s&quot;, dev);</span><br><span>     }</span><br><span=
> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-    return 0;</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    return ret;</span><br=
><span> }</span><br><span> </span><br><span> void</span><br><span>@@ -934,7=
 +966,10 @@</span><br><span> {</span><br><span>     msg(D_DCO_DEBUG, __func=
__);</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-    net_iface_del(ctx, tt-&gt;actual_name);</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    if (!tt-&gt;persistent_if)</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+        net_iface_del(ctx, tt-&gt;actual_name);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span>   =
  ovpn_dco_uninit_netlink(&amp;tt-&gt;dco);</span><br><span> }</span><br><s=
pan> </span><br><span>diff --git a/src/openvpn/dco_linux=2Eh b/src/openvpn/=
dco_linux=2Eh</span><br><span>index c487581=2E=2Ea999d77 100644</span><br><=
span>--- a/src/openvpn/dco_linux=2Eh</span><br><span>+++ b/src/openvpn/dco_=
linux=2Eh</span><br><span>@@ -24,6 +24,7 @@</span><br><span> #if defined(EN=
ABLE_DCO) &amp;&amp; defined(TARGET_LINUX)</span><br><span> </span><br><spa=
n> #include &quot;event=2Eh&quot;</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+#include &quot;networking_sitnl=2Eh&quot;</span><br><span> </=
span><br><span> #include &quot;ovpn_dco_linux=2Eh&quot;</span><br><span> </=
span><br><span>@@ -38,28 +39,6 @@</span><br><span> typedef enum ovpn_key_sl=
ot dco_key_slot_t;</span><br><span> typedef enum ovpn_cipher_alg dco_cipher=
_t;</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
/* OVPN section */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-#ifndef IFLA_OVPN_MAX</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-enum ovpn_mode</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-{</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-    OVPN_MODE_P2P,</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-    OVPN_MODE_MP,</span><br><span style=3D"color: hsl(0, 100%, 40%);">-};=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-enum ovpn_ifla_attrs</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-{</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-    IFLA_OVPN_UNSPEC =3D 0,</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-    IFLA_OVPN_MODE,</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    _=
_IFLA_OVPN_MAX,</span><br><span style=3D"color: hsl(0, 100%, 40%);">-};</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-#define IFLA_OVPN_MAX (__IFLA_OVPN_MAX - 1)</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-#endif /* ifndef IFLA_OVPN_MAX */</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span> typedef struc=
t</span><br><span> {</span><br><span>     /* socket used for synchronous re=
quest/reply transactions (commands and</span><br><span>diff --git a/src/ope=
nvpn/networking=2Eh b/src/openvpn/networking=2Eh</span><br><span>index 0cb5=
565=2E=2E8bddc27 100644</span><br><span>--- a/src/openvpn/networking=2Eh</s=
pan><br><span>+++ b/src/openvpn/networking=2Eh</span><br><span>@@ -118,6 +1=
18,19 @@</span><br><span>  */</span><br><span> int net_iface_type(const ope=
nvpn_net_ctx_t *ctx, const char *iface, char type[IFACE_TYPE_LEN_MAX]);</sp=
an><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+#if d=
efined(ENABLE_DCO) &amp;&amp; defined(TARGET_LINUX)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+/**</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+ * Retrieve the ovpn interface mode</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+ * @param ctx       the implementation specific context</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @param iface     in=
terface to query</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * =
@param mode      variable where the ovpn mode attribute will be stored</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ * @return          0 on success, a negat=
ive error code otherwise</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+ */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+int net_ifa=
ce_ovpn_mode(const openvpn_net_ctx_t *ctx, const char *iface, enum ovpn_mod=
e *mode);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> /**</=
span><br><span>  * Remove an interface</span><br><span>  *</span><br><span>=
diff --git a/src/openvpn/networking_iproute2=2Ec b/src/openvpn/networking_i=
proute2=2Ec</span><br><span>index b079757=2E=2E6b06c76 100644</span><br><sp=
an>--- a/src/openvpn/networking_iproute2=2Ec</span><br><span>+++ b/src/open=
vpn/networking_iproute2=2Ec</span><br><span>@@ -80,6 +80,16 @@</span><br><s=
pan>     return -1;</span><br><span> }</span><br><span> </span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+#if defined(ENABLE_DCO)</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+int</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+net_iface_ovpn_mode(const openvpn_net_ctx_t *ctx, =
const char *iface, enum ovpn_mode *mode)</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    /* not supported by iproute2 */</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    msg(M_WARN, &quot;%s: operation not supported by ipr=
oute2 backend&quot;, __func__);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    return -EOPNOTSUPP;</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#e=
ndif</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><spa=
n> int</span><br><span> net_iface_del(const openvpn_net_ctx_t *ctx, const c=
har *iface)</span><br><span> {</span><br><span>diff --git a/src/openvpn/net=
working_sitnl=2Ec b/src/openvpn/networking_sitnl=2Ec</span><br><span>index =
af4ed27=2E=2E7b925ac 100644</span><br><span>--- a/src/openvpn/networking_si=
tnl=2Ec</span><br><span>+++ b/src/openvpn/networking_sitnl=2Ec</span><br><s=
pan>@@ -1360,8 +1360,18 @@</span><br><span>     return 0;</span><br><span> =
}</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-in=
t</span><br><span style=3D"color: hsl(0, 100%, 40%);">-net_iface_type(const=
 openvpn_net_ctx_t *ctx, const char *iface, char type[IFACE_TYPE_LEN_MAX])<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+/**</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+ * Issue an RTM_GETLINK query for an=
 interface and feed the reply to the given</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+ * parsing callback=2E</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+ * @param iface     name of the interface to query</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+ * @param cb        callback invoke=
d with the netlink reply</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+ * @param arg       opaque argument passed through to the callback</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+ * @return          0 on success, a nega=
tive error code otherwise</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+ */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static int=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+sitnl_link_get(cons=
t char *iface, sitnl_parse_reply_cb cb, void *arg)</span><br><span> {</span=
><br><span>     struct sitnl_link_req req =3D {};</span><br><span>     int =
ifindex =3D (int)if_nametoindex(iface);</span><br><span>@@ -1378,9 +1388,15=
 @@</span><br><span>     req=2Ei=2Eifi_family =3D AF_PACKET;</span><br><spa=
n>     req=2Ei=2Eifi_index =3D ifindex;</span><br><span> </span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    return sitnl_send(&amp;req=2En, 0=
, 0, cb, arg);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+int</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+net_iface_type(const openvpn_net_ctx_t *ctx, const char *=
iface, char type[IFACE_TYPE_LEN_MAX])</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+{</span><br><span>     memset(type, 0, IFACE_TYPE_LEN_MAX=
);</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
   int ret =3D sitnl_send(&amp;req=2En, 0, 0, sitnl_type_save, type);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    int ret =3D sitnl_lin=
k_get(iface, sitnl_type_save, type);</span><br><span>     if (ret &lt; 0)</=
span><br><span>     {</span><br><span>         msg(D_ROUTE, &quot;%s: canno=
t retrieve iface %s: %s (%d)&quot;, __func__, iface, strerror(-ret), ret);<=
/span><br><span>@@ -1392,6 +1408,82 @@</span><br><span>     return 0;</span=
><br><span> }</span><br><span> </span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+#if defined(ENABLE_DCO)</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+static int</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+sitnl_ovpn_mode_save(struct nlmsghdr *n, void *arg)</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    struct ifinfomsg *ifi =3D NLMSG_DATA(n);</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    struct rtattr *tb[IFLA_MA=
X + 1];</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct r=
tattr *tb_link[IFLA_INFO_MAX + 1];</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    struct rtattr *tb_data[IFLA_OVPN_MAX + 1];</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    enum ovpn_mode *mode =3D arg;=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    uint8_t raw_mod=
e;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    if (n-&gt;nlmsg_type !=3D RTM_NE=
WLINK)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        return -EINVAL;</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    if (n-&gt;nlmsg_len &lt; NLMSG_LENGTH(sizeof(*ifi)))=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        return -EINVAL;</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    sitnl_parse_rtattr(tb, IFLA_MAX, IFLA_RTA(ifi), IFLA_PAY=
LOAD(n));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    if (!tb[IFLA_LINKINFO])</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        return -ENOENT;</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    sitnl_parse_rtattr_nested(tb_link, IFLA_INFO_MAX, tb[IFLA_LI=
NKINFO]);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    if (!tb_link[IFLA_INFO_KI=
ND]</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        || strcm=
p(RTA_DATA(tb_link[IFLA_INFO_KIND]), OVPN_FAMILY_NAME) !=3D 0)</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        return -EINVAL;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    if (!tb_link[IFLA_INFO_DATA])</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        return -ENOENT;</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    sitnl_parse_rtattr_neste=
d(tb_data, IFLA_OVPN_MAX, tb_link[IFLA_INFO_DATA]);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    if (!tb_data[IFLA_OVPN_MODE])</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        return -ENOENT;</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (RTA_PA=
YLOAD(tb_data[IFLA_OVPN_MODE]) &lt; sizeof(raw_mode))</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        return -EINVAL;</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    raw_m=
ode =3D *(uint8_t *)RTA_DATA(tb_data[IFLA_OVPN_MODE]);</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    *mode =3D (enum ovpn_mode)raw_mode;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    return 0;</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+int</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+net_iface_ovpn_mode(con=
st openvpn_net_ctx_t *ctx, const char *iface, enum ovpn_mode *mode)</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    int ret =3D sitnl_link_get(iface, sitnl_o=
vpn_mode_save, mode);</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    if (ret &lt; 0)</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        msg(=
D_ROUTE, &quot;%s: cannot retrieve ovpn mode for iface %s: %s (%d)&quot;, _=
_func__, iface,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
        strerror(-ret), ret);</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+        return ret;</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    msg(D_ROUTE, &quot;=
%s: mode of %s: %d&quot;, __func__, iface, *mode);</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    return 0;</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif /* de=
fined(ENABLE_DCO) */</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+</span><br><span> int</span><br><span> net_iface_del(const openvpn_net_ctx=
_t *ctx, const char *iface)</span><br><span> {</span><br><span>diff --git a=
/src/openvpn/networking_sitnl=2Eh b/src/openvpn/networking_sitnl=2Eh</span>=
<br><span>index 481cc36=2E=2E7a2d964 100644</span><br><span>--- a/src/openv=
pn/networking_sitnl=2Eh</span><br><span>+++ b/src/openvpn/networking_sitnl=
=2Eh</span><br><span>@@ -24,4 +24,30 @@</span><br><span> typedef char openv=
pn_net_iface_t;</span><br><span> typedef void *openvpn_net_ctx_t;</span><br=
><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+#if defined=
(TARGET_LINUX)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &lt;linux/if_li=
nk=2Eh&gt;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+#ifndef IFLA_OVPN_MAX</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+enum ovpn_mode</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    OVPN_MODE_P2P,</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    OVPN_MODE_MP,</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+};</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+enum ovpn_ifla_attrs</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    IFLA_OVPN_UNSPEC =3D 0,</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    IFLA_OVPN_MODE,</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    __IFLA_OVPN_MAX,</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+};</span><br><span style=3D"color: hsl(120, 100%, 40%);">+<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+#define IFLA_OVPN_MA=
X (__IFLA_OVPN_MAX - 1)</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif /* ifnde=
f IFLA_OVPN_MAX */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif /* if defined=
(TARGET_LINUX) */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</=
span><br><span> #endif /* NETWORKING_SITNL_H_ */</span><br><span>diff --git=
 a/tests/unit_tests/openvpn/mock_dco_dependencies=2Ec b/tests/unit_tests/op=
envpn/mock_dco_dependencies=2Ec</span><br><span>index e7f20f5=2E=2Ee6a54af =
100644</span><br><span>--- a/tests/unit_tests/openvpn/mock_dco_dependencies=
=2Ec</span><br><span>+++ b/tests/unit_tests/openvpn/mock_dco_dependencies=
=2Ec</span><br><span>@@ -60,6 +60,14 @@</span><br><span>     return 0;</spa=
n><br><span> }</span><br><span> </span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+#if defined(ENABLE_DCO) &amp;&amp; defined(TARGET_LINUX)</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+int</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+net_iface_ovpn_mode(const openvpn_net_ctx=
_t *ctx, const char *iface, enum ovpn_mode *mode)</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    return 0;</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> int</sp=
an><br><span> net_iface_del(const openvpn_net_ctx_t *ctx, const openvpn_net=
_iface_t *iface)</span><br><span> {</span><br></pre><p>To view, visit <a hr=
ef=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1734?usp=3Demail">change 1=
734</a>=2E To unsubscribe, or for help writing mail filters, visit <a href=
=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p=
><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscop=
e itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link ite=
mprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1734?usp=
=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<=
div style=3D"display:none"> Gerrit-MessageType: newpatchset </div>
<div sty=
le=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:n=
one"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Chan=
ge-Id: I72302403bddee4b0b0ee2441ae9e246f48d0bc81 </div>
<div style=3D"displ=
ay:none"> Gerrit-Change-Number: 1734 </div>
<div style=3D"display:none"> Ge=
rrit-PatchSet: 7 </div>
<div style=3D"display:none"> Gerrit-Owner: Ralf Lic=
i &lt;ralf@mandelbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-R=
eviewer: Antonio Quartulli &lt;antonio@mandelbit=2Ecom&gt; </div>
<div styl=
e=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt=
;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:n=
one"> Gerrit-Attention: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<div =
style=3D"display:none"> Gerrit-Attention: Antonio Quartulli &lt;antonio@man=
delbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne=
 Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--z/t8DjcRtpU=--


--===============2790865040926407795==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2790865040926407795==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2790865040926407795==--

