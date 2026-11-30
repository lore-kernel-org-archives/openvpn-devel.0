Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF558606A31C
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 08:50:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=SI1Hgw+3;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=JHdtAqe+;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=bnZ5VGLH;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=G/UZA9Ri
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CLhTLQtmWUGB/WK6x8erIQD7hB7u+2bfnrOw5oKAqLg=; b=SI1Hgw+3hk3umsTl57KX9SAas3
	0+A6n/eHwsscoR1jl0PU+kWRTL9gGDrTRsWD07rNjOCLhJGM5FVlzslNmtdaSyOsbJl15nBpzV87C
	/sWLGQkw1xf9ZjcxL5AqQRnVP83sRlOdGHfWxSQKv53EOXzSjez1Olgoh92tZaul2pm0=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xXx6A-000000008Jo-21cs;
	Mon, 30 Nov 2026 08:50:58 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xXx60-000000008If-0zZO
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 08:50:48 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=dPYxlo4z559eIS7KMTmjSE//2nqBrdHpR4b/sV3+ov4=; b=JHdtAqe+NxvuZdiVyloArh3taj
 f/OVHTtGVK3Qikt8wgZ9lVWJVBONtnC8LsCBaQ512fmD8yix+EuK5J2po/Us6y8uOgfDp4BMeVqk8
 RJOe0jjdGeKjDOZ1mG7WNVMGxvXIbI0jihtGn/glBhOxJPogXQv8pblzD13Huy7Pcxjc=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=dPYxlo4z559eIS7KMTmjSE//2nqBrdHpR4b/sV3+ov4=; b=bnZ5VGLH4klr097z8gseKhSxsl
 kzoqcolhfrQHa91NDjPWM2y2n9Oa2Mouvy7dAXokcTuyZgGuNtpUKs8UkAZANmK8chaV0TDq7ykvS
 Sw0MRygoaO/oGGz5eBjOFXP0UUWzIkoRRLRwMVv0F/z2c4pw/OK7WXiaZ4b12czrLS+c=;
Received: from mail-wm1-f42.google.com ([209.85.128.42])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xXx5L-000000006wk-3QF8 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 08:50:42 +0000
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4bb5b8ef642so84350385e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 00:50:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796028601; x=1796633401; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=dPYxlo4z559eIS7KMTmjSE//2nqBrdHpR4b/sV3+ov4=;
 b=G/UZA9RidcksYBzndjGJZL49DXrv3Xi+EVw71gyHKie3Pem3T49hXw2LWbx+bXgzzi
 LjEcy90h76YNsX5Bq2wfc7iu4/NubYG9OI79LmvWAvCBIY7KdmJtSjeu+5C6ypjEnCX+
 a4AdHAAQSEAfkN4BHwQB0GWZ4ILOsC+h4Zukxo4BQaZAYTeh4+Z86MCfvLirj+K9Oro9
 H6sUyrTHkn0tZlzXzmxKs8jma6Uog7VcUGgymFNTdQrnoUI6lUPjHwQh9ozm0O9nnkhB
 hTAsFOw9sHsHxVzegY1wx1SjA0gjr7R0fSSvXqTmU+KbDNvCvGgIx5SRmzXxDTvor4fa
 WtjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796028601; x=1796633401;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=dPYxlo4z559eIS7KMTmjSE//2nqBrdHpR4b/sV3+ov4=;
 b=eox11Pzi6NdOZjQu749YGaSpLsP/9ZE5QhmEvlTcJ8/JCWgxYT5R31ro2mAXs3snL/
 KiN39BSF5aB2AsD4/4J29uVX00Oifv1wHsyRxMgn1V7S1N3z5ZWDtiVjM5Z1ha2cnZWb
 5l460cptqqwilkyuXadXI3MYlv+fyJkv5P5QppJWaAuei7aemkDftine+MVJybJAZ4aQ
 IrSgU5Ncxr0LaTSFmT/HKz2bIAAxLsrVLZJl6VMxeMInyJchOQo7XtxhQopWEBqtjx0L
 PAF2Nzv8cHco4gA0a0qNlr/mS39zDZRzzlTQY6bGLi/fCZ1jil8gWavWuRIG+zMJqJ7i
 J+rA==
X-Gm-Message-State: APuU4Z/qwnzCjXgJqs/GjqXR4gHwpvwsK1yj9m+9RnftZIoFd13xu3P8
 HwYuUCP5r1gTq3BJ+Kxa71SxplDKm3IwSYW2zIA3Xs8lNe8cG21W75x9OdCt/XAe0mh1561TRHQ
 bxIFsd9jEIn+2rDjGCPe2wqpmBgcP4OBFtI3RJuuebbMoR8ugPzK9Zek84L7Ew9r8SyGC
X-Gm-Gg: AZFdTZeRuqO7PukUreQ0JnUtq0e5HrxcxccIorbLBJBaTgGu+4XxDdLj3Yf5rnmyzXG
 OVgr47RDrMZOXYjfX+rCC6/LQHjqs4glJZhJAZdfP8WcTMHdnCYmn9jSBm9jRSscyX/zwElG4yv
 WiDQ8IE/qivUB+RdpjYjVFqWhHx+hWaCTkMX9Gt5s4oFJyKmsrePaO+MJn2qmSvRylWwGk6vqSg
 kThjqWx1rCDE0AViT/ZNUzmHOv/zBJa5xe6VXlNQ+mIpm2+GhuRuYL7wUYfLaxdRenBiHBCrMDC
 M7yKrCwik0Mpy2XtXBHZGDRuwceZFKkXU54E5pWzqob+ympSRV1sm9bcpC1TO5FHCq25kTNBKp4
 lDnl/JDKlmRyZ0NET+x5R/oW7wCqo9deEw1MRI8HfMGcf3+rrQOuoGRWhv1+Mip3x4Cw0h51My0
 tRzGK06Q9IEU/1yOZAY+2ejyEsz/5LFqyGMQ3SEzqD65ciNXKoyMwJSLwC7Gj2dfPg4Fg5+6r49
 PH3iCM3df0duEJUI4o8qXXLOp8ISr/Uf61npSyDwHx8m4hFmM6AF5tcH1fDWgKcA973YmKSV15O
 z4n6OPLQPA93RwizowQp9jysLixSIWn/nv/JgX8u9wDyWlYWu3zupLdqEJBG6RyPVQY1VDTLa0K
 ddG2awzE+0iMq2y6WxPr0DujMtYVDzRyT6auz+Kx+Sl0bdTb6wTU1hG6X/EnwLmCrj4Je6+9Gxy
 aKn4S13zWW5YYGE94=
X-Received: by 2002:a05:600c:4ecd:b0:4a3:12fb:1ef1 with SMTP id
 5b1f17b1804b1-4bb8881e81cmr675786045e9.29.1796028600508; 
 Mon, 30 Nov 2026 00:50:00 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb906817ccsm572913855e9.5.2026.11.30.00.50.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 00:50:00 -0800 (PST)
X-Google-Original-From: "Gianmarco De Gregori (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 08:49:54 +0000
To: Ralf Lici <ralf@mandelbit.com>,
	Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 8
X-Gerrit-Change-Id: Ic5c421ec2e9627340924a05509bb8aff0bbf17da
X-Gerrit-Change-Number: 1983
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1983?usp=email>
X-Gerrit-Commit: 9a37d40ff4c1feef77dee9b0e0f3a084356ff1e7
In-Reply-To: <gerrit.1791286452000.Ic5c421ec2e9627340924a05509bb8aff0bbf17da@gerrit.openvpn.net>
References: <gerrit.1791286452000.Ic5c421ec2e9627340924a05509bb8aff0bbf17da@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzkxMjg2NDUyMDAwLkljNWM0MjFlYzJlOTYyNzM0MDkyNGEwNTUwOWJiOGFmZjBiYmYxN2RhQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <0808bf35ba94d7d418facb43aa200608bbddc7e9-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xXx5L-000000006wk-3QF8
Subject: [Openvpn-devel] [M] Change in openvpn[master]: dco_linux: enable
 asymmetric peer IDs when supported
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
 openvpn-devel@lists.sourceforge.net, ralf@mandelbit.com, antonio@mandelbit.com
Cc: "Gianmarco De Gregori \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============5630868660999596795=="
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5630868660999596795==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="4/Bb8tLUdeQ="; charset=UTF-8

--4/Bb8tLUdeQ=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Antonio Quartulli, Arne Schwabe=2E

H=
ello Arne Schwabe, 

I'd like you to reexamine a change=2E Please visit

  =
  https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1983?usp=3Demail

to look at t=
he new patch set (#8)=2E


Change subject: dco_linux: enable asymmetric pee=
r IDs when supported
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E

dco_linux: enable asymmetric peer IDs when supported

When notifyin=
g ovpn about a new peer, also send the TX peer ID so the
module can forward=
 packets with the correct peer ID value=2E This
attribute is optional: if t=
x_peer_id is missing, the module falls back
to the non-multipeer configurat=
ion, where tx_peer_id equals rx_peer_id=2E

The attribute is sent only to a=
 kernel that knows it, since older ones
reject OVPN_CMD_PEER_NEW with EINVA=
L on an attribute they cannot parse=2E
Define the first DCO capability, DCO=
_CAP_ASYM_PEER_ID, as a row in the
requirement table: the doit policy of OV=
PN_CMD_PEER_NEW must expose
OVPN_A_PEER_TX_ID as a u32 inside OVPN_A_PEER=
=2E

The bit is then consumed=2E It travels in tls_options, so a peer annou=
nces
its own ID only when it can use asymmetric peer-ids, and a server
repl=
ies with its own only when the client announced one and the local
kernel ca=
n do it too=2E A peer that announces nothing leaves the other
side on symme=
tric peer-ids, so there is nothing to exchange over the
wire=2E The local I=
D is generated under the same bit, which also lifts the
blanket skip tls_mu=
lti_init_finalize() applied whenever DCO was enabled=2E

Change-Id: Ic5c421=
ec2e9627340924a05509bb8aff0bbf17da
Signed-off-by: Ralf Lici <ralf@mandelbit=
=2Ecom>
Signed-off-by: Gianmarco De Gregori <gianmarco@mandelbit=2Ecom>
---=

M src/openvpn/dco=2Ec
M src/openvpn/dco=2Eh
M src/openvpn/dco_freebsd=2Ec
=
M src/openvpn/dco_internal=2Eh
M src/openvpn/dco_linux=2Ec
M src/openvpn/dc=
o_win=2Ec
M src/openvpn/init=2Ec
M src/openvpn/ovpn_dco_linux=2Eh
M src/ope=
nvpn/ssl=2Ec
M src/openvpn/ssl_common=2Eh
M src/openvpn/ssl_ncp=2Ec
11 file=
s changed, 131 insertions(+), 49 deletions(-)


  git pull ssh://gerrit=2Eo=
penvpn=2Enet:29418/openvpn refs/changes/83/1983/8

diff --git a/src/openvpn=
/dco=2Ec b/src/openvpn/dco=2Ec
index 0d1ae67=2E=2E2bcdc78 100644
--- a/src/=
openvpn/dco=2Ec
+++ b/src/openvpn/dco=2Ec
@@ -62,8 +62,10 @@
 
 {
     bool=
 epoch =3D ks->crypto_options=2Eflags & CO_EPOCH_DATA_KEY_FORMAT;
-    msg(=
D_DCO_DEBUG, "%s: rx_peer_id=3D%d keyid=3D%d epoch=3D%d, currently %d keys =
installed",
-        __func__, multi->dco_rx_peer_id, ks->key_id, epoch, mu=
lti->dco_keys_installed);
+    msg(D_DCO_DEBUG,
+        "%s: rx_peer_id=3D=
%d tx_peer_id=3D%u keyid=3D%d epoch=3D%d, currently %d keys installed",
+  =
      __func__, multi->dco_rx_peer_id, multi->tx_peer_id, ks->key_id, epoch=
,
+        multi->dco_keys_installed);
 
     /* Install a key in the PRIMA=
RY slot only when no other key exist=2E
      * From that moment on, any ne=
w key will be installed in the SECONDARY
@@ -515,9 +517,11 @@
 }
 
 bool
-d=
co_check_pull_options(msglvl_t msglevel, const struct options *o)
+dco_chec=
k_pull_options(msglvl_t msglevel, const struct tls_multi *multi)
 {
-    if=
 (!o->use_peer_id)
+    /* asymmetric peer-ids are negotiated, not pushed, =
so options=2Euse_peer_id
+     * is not yet in sync when this runs */
+    =
if (!multi->use_peer_id)
     {
         msg(msglevel, "OPTIONS IMPORT: Ser=
ver did not request DATA_V2 packet "
                       "format require=
d for data channel offload");
@@ -549,8 +553,8 @@
         c->c2=2Etls_mult=
i->dco_rx_peer_id =3D -1;
     }
 #endif
-    int ret =3D dco_new_peer(&c->=
c1=2Etuntap->dco, multi->rx_peer_id, sock->sd, NULL,
-                     =
      proto_is_dgram(sock->info=2Eproto) ? remoteaddr : NULL,
+    int ret =
=3D dco_new_peer(&c->c1=2Etuntap->dco, multi->rx_peer_id, multi->tx_peer_id=
,
+                           sock->sd, NULL, proto_is_dgram(sock->info=2Ep=
roto) ? remoteaddr : NULL,
                            NULL, NULL);
     if=
 (ret < 0)
     {
@@ -633,6 +637,7 @@
     const struct context *c =3D &mi-=
>context;
 
     uint32_t rx_peer_id =3D c->c2=2Etls_multi->rx_peer_id;
+  =
  uint32_t tx_peer_id =3D c->c2=2Etls_multi->tx_peer_id;
     struct sockad=
dr *remoteaddr, *localaddr =3D NULL;
     struct sockaddr_storage local =3D=
 { 0 };
     const socket_descriptor_t sd =3D c->c2=2Elink_sockets[0]->sd;
=
@@ -670,7 +675,7 @@
     }
 
     int ret =3D
-        dco_new_peer(&c->c1=
=2Etuntap->dco, rx_peer_id, sd, localaddr, remoteaddr, vpn_addr4, vpn_addr6=
);
+        dco_new_peer(&c->c1=2Etuntap->dco, rx_peer_id, tx_peer_id, sd, =
localaddr, remoteaddr, vpn_addr4, vpn_addr6);
     if (ret < 0)
     {
    =
     return ret;
diff --git a/src/openvpn/dco=2Eh b/src/openvpn/dco=2Eh
ind=
ex bae239d=2E=2E3ddadad 100644
--- a/src/openvpn/dco=2Eh
+++ b/src/openvpn/=
dco=2Eh
@@ -46,6 +46,9 @@
 #define DCO_IROUTE_METRIC  100
 #define DCO_DEFA=
ULT_METRIC 200
 
+/** Local DCO capability bits, derived from kernel intros=
pection */
+#define DCO_CAP_ASYM_PEER_ID (1u << 0) /**< kernel supports OVP=
N_A_PEER_TX_ID */
+
 #if defined(ENABLE_DCO)
 
 /**
@@ -95,10 +98,10 @@
  *=
 for the first conflicting option found and return false=2E
  *
  * @param =
msglevel  the msg level to use to print the warnings
- * @param o         t=
he options struct that hold the options
+ * @param multi     the TLS state =
holding the negotiated parameters
  * @return          true if no conflict =
was detected, false otherwise
  */
-bool dco_check_pull_options(msglvl_t ms=
glevel, const struct options *o);
+bool dco_check_pull_options(msglvl_t msg=
level, const struct tls_multi *multi);
 
 /**
  * Initialize the DCO contex=
t
@@ -265,6 +268,7 @@
  *          of them and when it could not be asked
 =
 */
 unsigned int dco_probe_capabilities(void);
+
 #else  /* if defined(ENA=
BLE_DCO) */
 
 typedef void *dco_context_t;
@@ -294,7 +298,7 @@
 }
 
 stati=
c inline bool
-dco_check_pull_options(msglvl_t msglevel, const struct optio=
ns *o)
+dco_check_pull_options(msglvl_t msglevel, const struct tls_multi *m=
ulti)
 {
     return false;
 }
@@ -405,5 +409,6 @@
 {
     return 0;
 }
+
 =
#endif /* defined(ENABLE_DCO) */
 #endif /* ifndef DCO_H */
diff --git a/sr=
c/openvpn/dco_freebsd=2Ec b/src/openvpn/dco_freebsd=2Ec
index 8615cf0=2E=2E=
e914f4c 100644
--- a/src/openvpn/dco_freebsd=2Ec
+++ b/src/openvpn/dco_free=
bsd=2Ec
@@ -133,9 +133,9 @@
 }
 
 int
-dco_new_peer(dco_context_t *dco, uns=
igned int rx_peer_id, int sd, struct sockaddr *localaddr,
-             str=
uct sockaddr *remoteaddr, const struct in_addr *vpn_ipv4,
-             con=
st struct in6_addr *vpn_ipv6)
+dco_new_peer(dco_context_t *dco, unsigned in=
t rx_peer_id, unsigned int tx_peer_id, int sd,
+             struct sockadd=
r *localaddr, struct sockaddr *remoteaddr,
+             const struct in_ad=
dr *vpn_ipv4, const struct in6_addr *vpn_ipv6)
 {
     struct ifdrv drv;
  =
   nvlist_t *nvl, *local_nvl, *remote_nvl;
@@ -143,7 +143,8 @@
 
     nvl =
=3D nvlist_create(0);
 
-    msg(D_DCO_DEBUG, "%s: rx-peer-id %u, fd %d", _=
_func__, rx_peer_id, sd);
+    msg(D_DCO_DEBUG, "%s: rx-peer-id %u, tx-peer=
-id %u, fd %d",
+        __func__, rx_peer_id, tx_peer_id, sd);
 
     if (=
localaddr)
     {
diff --git a/src/openvpn/dco_internal=2Eh b/src/openvpn/d=
co_internal=2Eh
index a9203163=2E=2Eb4821d3 100644
--- a/src/openvpn/dco_in=
ternal=2Eh
+++ b/src/openvpn/dco_internal=2Eh
@@ -59,8 +59,8 @@
  * They ar=
e implemented by dco_linux=2Ec
  */
 
-int dco_new_peer(dco_context_t *dco,=
 unsigned int rx_peer_id, socket_descriptor_t sd,
-                 struct =
sockaddr *localaddr, struct sockaddr *remoteaddr,
+int dco_new_peer(dco_con=
text_t *dco, unsigned int rx_peer_id, unsigned int tx_peer_id,
+           =
      socket_descriptor_t sd, struct sockaddr *localaddr, struct sockaddr *=
remoteaddr,
                  const struct in_addr *vpn_ipv4, const struct =
in6_addr *vpn_ipv6);
 
 int dco_del_peer(dco_context_t *dco, unsigned int r=
x_peer_id);
diff --git a/src/openvpn/dco_linux=2Ec b/src/openvpn/dco_linux=
=2Ec
index 9e3d12a=2E=2E7c72979 100644
--- a/src/openvpn/dco_linux=2Ec
+++ =
b/src/openvpn/dco_linux=2Ec
@@ -104,7 +104,8 @@
 }
 
 /* What the local ker=
nel supports=2E It cannot change while we run, so the first
- * caller reso=
lves it and the rest just read it=2E */
+ * caller resolves it and the rest=
 just read it=2E That caller is
+ * do_init_crypto_tls(), which runs before=
 any peer is added=2E */
 static unsigned int dco_caps =3D 0;
 static bool =
dco_caps_resolved =3D false;
 
@@ -120,12 +121,17 @@
  * appear, and before=
 Linux 7=2E4 neither do BE16/BE32 ones (b785f5c56fb3)=2E */
 struct ovpn_ca=
p_req
 {
+    unsigned int cap;
     uint16_t cmd;
     uint16_t nested_att=
r; /* 0 if target_attr is not nested */
     uint16_t target_attr;
     int=
 expected_type;
 };
 
+static const struct ovpn_cap_req dco_capability_reqs=
[] =3D {
+    { DCO_CAP_ASYM_PEER_ID, OVPN_CMD_PEER_NEW, OVPN_A_PEER, OVPN_=
A_PEER_TX_ID, NL_ATTR_TYPE_U32 },
+};
+
 /** the outcome of resolving one c=
apability requirement */
 enum ovpn_cap_status
 {
@@ -421,17 +427,45 @@
   =
      return dco_caps;
     }
 
-    /* no capability is defined yet: resol=
ve one whose answer we already know */
-    static const struct ovpn_cap_re=
q self_test =3D { OVPN_CMD_PEER_NEW, OVPN_A_PEER,
-                        =
                           OVPN_A_PEER_ID, NL_ATTR_TYPE_U32 };
     struct =
ovpn_cap_query query;
     CLEAR(query);
     int err =3D ovpn_cap_ask(&que=
ry);
-    enum ovpn_cap_status status =3D err ? OVPN_CAP_UNKNOWN : ovpn_cap=
_resolve(&query, &self_test);
-    free(query=2Elinks);
 
-    msg(D_DCO_DE=
BUG, "%s: policy introspection self-test: %s (status %d, err %d)", __func__=
,
-        status =3D=3D OVPN_CAP_SUPPORTED ? "ok" : "unexpected", (int)sta=
tus, err);
+    for (size_t i =3D 0; i < SIZE(dco_capability_reqs); i++)
+ =
   {
+        const struct ovpn_cap_req *req =3D &dco_capability_reqs[i];
+=

+        switch (err ? OVPN_CAP_UNKNOWN : ovpn_cap_resolve(&query, req))
+=
        {
+            case OVPN_CAP_SUPPORTED:
+                dco_caps |=
=3D req->cap;
+                break;
+
+            case OVPN_CAP_UNSUPPOR=
TED:
+                msg(D_DCO_DEBUG, "%s: kernel does not support DCO cap=
ability 0x%x", __func__,
+                    req->cap);
+                b=
reak;
+
+            case OVPN_CAP_UNKNOWN:
+                /* no CTRL_CMD=
_GETPOLICY before 5=2E8, no command map before 5=2E10:
+                 * =
nothing to warn about */
+                if (!err || err =3D=3D -NLE_OPNOT=
SUPP)
+                {
+                    msg(D_DCO_DEBUG,
+           =
             "%s: kernel has no netlink policy introspection, "
+          =
              "assuming DCO capability 0x%x is unsupported",
+             =
           __func__, req->cap);
+                    break;
+              =
  }
+                msg(M_WARN,
+                    "Note: cannot determi=
ne DCO capability 0x%x from the kernel (%s), "
+                    "assumi=
ng it is unsupported",
+                    req->cap, nl_geterror(err));
+ =
               break;
+        }
+    }
+
+    free(query=2Elinks);
 
     =
dco_caps_resolved =3D true;
     msg(D_DCO_DEBUG, "%s: DCO local capabiliti=
es: 0x%x", __func__, dco_caps);
@@ -580,9 +614,9 @@
 #endif
 
 int
-dco_new=
_peer(dco_context_t *dco, unsigned int rx_peer_id, int sd, struct sockaddr =
*localaddr,
-             struct sockaddr *remoteaddr, const struct in_addr=
 *vpn_ipv4,
-             const struct in6_addr *vpn_ipv6)
+dco_new_peer(dc=
o_context_t *dco, unsigned int rx_peer_id, unsigned int tx_peer_id, int sd,=

+             struct sockaddr *localaddr, struct sockaddr *remoteaddr,
+  =
           const struct in_addr *vpn_ipv4, const struct in6_addr *vpn_ipv6)=

 {
     struct gc_arena gc =3D gc_new();
     const char *remotestr =3D "[=
undefined]";
@@ -590,7 +624,8 @@
     {
         remotestr =3D print_sockad=
dr(remoteaddr, &gc);
     }
-    msg(D_DCO_DEBUG, "%s: rx-peer-id %u, fd %d=
, remote addr: %s", __func__, rx_peer_id, sd, remotestr);
+    msg(D_DCO_DE=
BUG, "%s: rx-peer-id %u, tx-peer-id %u, fd %d, remote addr: %s",
+        _=
_func__, rx_peer_id, tx_peer_id, sd, remotestr);
 
     struct nl_msg *nl_m=
sg =3D ovpn_dco_nlmsg_create(dco, OVPN_CMD_PEER_NEW);
     if (!nl_msg)
@@ =
-603,6 +638,13 @@
     int ret =3D -EMSGSIZE;
 
     NLA_PUT_U32(nl_msg, OV=
PN_A_PEER_ID, rx_peer_id);
+    /* old kernels reject the whole command if =
they see an attribute they do not
+     * know=2E This is the same answer t=
he TLS layer used to decide whether to
+     * negotiate an asymmetric ID, =
so the two cannot disagree */
+    if (dco_caps & DCO_CAP_ASYM_PEER_ID)
+  =
  {
+        NLA_PUT_U32(nl_msg, OVPN_A_PEER_TX_ID, tx_peer_id);
+    }
   =
  NLA_PUT_U32(nl_msg, OVPN_A_PEER_SOCKET, sd);
 
     /* Set the remote end=
point if defined (for UDP) */
@@ -782,12 +824,6 @@
 {
     dco->ovpn_dco_id=
 =3D resolve_ovpn_netlink_id(M_FATAL);
 
-    /* nothing consumes the bitma=
p yet; resolve it here to exercise the path */
-    if (check_debug_level(D=
_DCO_DEBUG))
-    {
-        dco_probe_capabilities();
-    }
-
     dco->n=
l_sock =3D nl_socket_alloc();
 
     if (!dco->nl_sock)
diff --git a/src/op=
envpn/dco_win=2Ec b/src/openvpn/dco_win=2Ec
index 16cadc6=2E=2Ed5bbc8f 1006=
44
--- a/src/openvpn/dco_win=2Ec
+++ b/src/openvpn/dco_win=2Ec
@@ -411,11 +=
411,12 @@
 }
 
 int
-dco_new_peer(dco_context_t *dco, unsigned int rx_peer_=
id, socket_descriptor_t sd,
-             struct sockaddr *localaddr, struc=
t sockaddr *remoteaddr,
+dco_new_peer(dco_context_t *dco, unsigned int rx_p=
eer_id, unsigned int tx_peer_id,
+             socket_descriptor_t sd, stru=
ct sockaddr *localaddr, struct sockaddr *remoteaddr,
              const st=
ruct in_addr *vpn_ipv4, const struct in6_addr *vpn_ipv6)
 {
-    msg(D_DCO_=
DEBUG, "%s: rx-peer-id %u, fd " SOCKET_PRINTF, __func__, rx_peer_id, sd);
+=
    msg(D_DCO_DEBUG, "%s: rx-peer-id %u, tx-peer-id %u, fd " SOCKET_PRINTF,=

+        __func__, rx_peer_id, tx_peer_id, sd);
 
     if (dco->ifmode =3D=
=3D DCO_MODE_P2P)
     {
diff --git a/src/openvpn/init=2Ec b/src/openvpn/in=
it=2Ec
index 49fcaf6=2E=2Ef5a9c82 100644
--- a/src/openvpn/init=2Ec
+++ b/s=
rc/openvpn/init=2Ec
@@ -2662,7 +2662,7 @@
         }
 
         /* Check if=
 pushed options are compatible with DCO, if enabled */
-        if (dco_ena=
bled(&c->options) && !dco_check_pull_options(D_PUSH_ERRORS, &c->options))
+=
        if (dco_enabled(&c->options) && !dco_check_pull_options(D_PUSH_ERRO=
RS, c->c2=2Etls_multi))
         {
             msg(D_PUSH_ERRORS, "OPTIONS=
 ERROR: pushed options are incompatible "
                                "=
with data channel offload=2E Use --disable-dco to connect to "
@@ -3397,6 +=
3397,10 @@
 
     /* let the TLS engine know if keys have to be installed i=
n DCO or not */
     to=2Edco_enabled =3D dco_enabled(options);
+    if (to=
=2Edco_enabled)
+    {
+        to=2Edco_capabilities =3D dco_probe_capabil=
ities();
+    }
 
     /*
      * Initialize OpenVPN's master TLS-mode obje=
ct=2E
diff --git a/src/openvpn/ovpn_dco_linux=2Eh b/src/openvpn/ovpn_dco_li=
nux=2Eh
index b3c9ff0=2E=2E28cf97a 100644
--- a/src/openvpn/ovpn_dco_linux=
=2Eh
+++ b/src/openvpn/ovpn_dco_linux=2Eh
@@ -54,6 +54,7 @@
 	OVPN_A_PEER_L=
INK_TX_BYTES,
 	OVPN_A_PEER_LINK_RX_PACKETS,
 	OVPN_A_PEER_LINK_TX_PACKETS,=

+	OVPN_A_PEER_TX_ID,
 
 	__OVPN_A_PEER_MAX,
 	OVPN_A_PEER_MAX =3D (__OVPN_=
A_PEER_MAX - 1)
diff --git a/src/openvpn/ssl=2Ec b/src/openvpn/ssl=2Ec
inde=
x f781a8e=2E=2E1bd51a5 100644
--- a/src/openvpn/ssl=2Ec
+++ b/src/openvpn/s=
sl=2Ec
@@ -1216,9 +1216,10 @@
     tls_session_init(multi, &multi->session[=
TM_ACTIVE]);
     tls_session_init(multi, &multi->session[TM_INITIAL]);
 
-=
    if (!multi->opt=2Edco_enabled)
+    /* Calculate the asymmetric peer-id=
=2E Leaving it unset is what keeps us from
+     * announcing one to the pe=
er, so DCO needs the kernel to support it */
+    if (dco_can_asym_peer_id(=
&multi->opt))
     {
-        /* Calculate the asymmetric peer-id */
      =
   if (multi->rx_peer_id =3D=3D MAX_PEER_ID && multi->session[TM_INITIAL]=
=2Eopt->mode !=3D MODE_SERVER)
         {
             multi->rx_peer_id =
=3D (uint32_t)(get_random() % (MAX_PEER_ID - 1));
@@ -1944,9 +1945,16 @@
 p=
ush_peer_info_peerid(struct buffer *out, const struct tls_multi *multi,
   =
                    const struct tls_session *session)
 {
-    if (multi->r=
x_peer_id =3D=3D MAX_PEER_ID || session->opt->dco_enabled)
+    if (multi->=
rx_peer_id =3D=3D MAX_PEER_ID)
     {
-        /* No valid peer id or DCO i=
s enabled=2E Cannot use this feature */
+        /* No valid peer id */
+  =
      return true;
+    }
+
+    if (!dco_can_asym_peer_id(session->opt))
+=
    {
+        /* DCO is in use but the local kernel cannot do asymmetric p=
eer-ids:
+         * do not announce our ID so that the peer falls back as =
well */
         return true;
     }
 
@@ -2388,16 +2396,18 @@
     {
     =
    output_peer_info_env(session->opt->es, multi->peer_info);
         uint=
32_t peer_id =3D extract_asymmetric_peer_id(multi->peer_info);
-        if =
(peer_id !=3D MAX_PEER_ID && !session->opt->dco_enabled)
+        if (peer_=
id !=3D MAX_PEER_ID && dco_can_asym_peer_id(session->opt))
         {
+    =
        /* set before key_method_2_write() runs, so that a server knows
+  =
           * whether to announce its own ID back */
             multi->tx_=
peer_id =3D peer_id;
             multi->use_asymmetric_peer_id =3D true;
 =
            multi->use_peer_id =3D true;
         }
         else
         =
{
-            /* Peer has no support for asymmetric peer-id, and DCO curre=
ntly
-             * can only handle symmetric peer IDs */
+            /* =
the peer announced nothing, or we cannot use asymmetric peer-ids
+         =
    * locally: stay symmetric */
             multi->tx_peer_id =3D multi->=
rx_peer_id;
         }
     }
diff --git a/src/openvpn/ssl_common=2Eh b/src=
/openvpn/ssl_common=2Eh
index 7fda552=2E=2E4a09cb9 100644
--- a/src/openvpn=
/ssl_common=2Eh
+++ b/src/openvpn/ssl_common=2Eh
@@ -455,12 +455,24 @@
    =
 size_t ekm_label_size;
     size_t ekm_size;
 
-    bool dco_enabled; /**<=
 Whether keys have to be installed in DCO or not */
+    bool dco_enabled; =
             /**< Whether keys have to be installed in DCO or not */
+    u=
nsigned int dco_capabilities; /**< local kernel DCO capability bitmap (DCO_=
CAP_*) */
 
     /** The app custom control protocols we should announce as=
 supported */
     const char *acc_protocols;
 };
 
+/**
+ * Whether asymme=
tric peer-ids can be used: either DCO is not in the way, or the
+ * local k=
ernel supports them=2E When false we neither generate nor announce an
+ * I=
D, so the remote peer falls back as well=2E
+ */
+static inline bool
+dco_c=
an_asym_peer_id(const struct tls_options *o)
+{
+    return !o->dco_enabled=
 || (o->dco_capabilities & DCO_CAP_ASYM_PEER_ID);
+}
+
 /** @addtogroup con=
trol_processor
  *  @{ */
 /** @name Index of key_state objects within a tl=
s_session structure
diff --git a/src/openvpn/ssl_ncp=2Ec b/src/openvpn/ssl_=
ncp=2Ec
index 7b15f5f=2E=2Efdec002 100644
--- a/src/openvpn/ssl_ncp=2Ec
+++=
 b/src/openvpn/ssl_ncp=2Ec
@@ -403,7 +403,7 @@
 {
     /* will return 0 if =
peer_info is null */
     const unsigned int iv_proto_peer =3D extract_iv_p=
roto(multi->peer_info);
-    const unsigned int tx_peer_id =3D extract_asym=
metric_peer_id(multi->peer_info);
+    uint32_t tx_peer_id =3D extract_asym=
metric_peer_id(multi->peer_info);
 
     /* The other peer does not support=
 P2P NCP */
     if (!(iv_proto_peer & IV_PROTO_NCP_P2P))
@@ -411,6 +411,14=
 @@
         return;
     }
 
+    if (!dco_can_asym_peer_id(session->opt))=

+    {
+        /* We cannot use asymmetric peer-ids locally: ignore the a=
nnounced
+         * ID and use the legacy shared peer-id selection below *=
/
+        tx_peer_id =3D MAX_PEER_ID;
+        multi->use_asymmetric_peer_=
id =3D false;
+    }
+
     if (iv_proto_peer & IV_PROTO_DATA_V2)
     {
  =
       multi->use_peer_id =3D true;
@@ -441,8 +449,7 @@
     if (multi->use=
_peer_id)
     {
         /* The asymmetric peer-id trumps on the EKM gener=
ated ones */
-        if ((iv_proto_peer & IV_PROTO_TLS_KEY_EXPORT)
-      =
      && (tx_peer_id !=3D MAX_PEER_ID) && !multi->opt=2Edco_enabled)
+     =
   if ((iv_proto_peer & IV_PROTO_TLS_KEY_EXPORT) && (tx_peer_id !=3D MAX_PE=
ER_ID))
         {
             multi->tx_peer_id =3D tx_peer_id;
         =
    multi->use_asymmetric_peer_id =3D true;

-- 
To view, visit https://ger=
rit=2Eopenvpn=2Enet/c/openvpn/+/1983?usp=3Demail
To unsubscribe, or for hel=
p writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=
=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Project: openvpn
Gerrit-Br=
anch: master
Gerrit-Change-Id: Ic5c421ec2e9627340924a05509bb8aff0bbf17da
Ge=
rrit-Change-Number: 1983
Gerrit-PatchSet: 8
Gerrit-Owner: Gianmarco De Greg=
ori <gianmarco@mandelbit=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn=
@rfc2549=2Eorg>
Gerrit-CC: Antonio Quartulli <antonio@mandelbit=2Ecom>
Gerr=
it-CC: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-d=
evel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Antonio Quartulli <antoni=
o@mandelbit=2Ecom>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eo=
rg>

--4/Bb8tLUdeQ=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Antonio Quartulli, Arne Schwabe=2E </p>
<p>Gianmarco =
De Gregori <strong>uploaded patch set #8</strong> to this change=2E</p><p><=
a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1983?usp=3Demail">View=
 Change</a></p><pre class=3D"blocks" style=3D"font-family: monospace,monosp=
ace; white-space: pre-wrap;">dco_linux: enable asymmetric peer IDs when sup=
ported<br><br>When notifying ovpn about a new peer, also send the TX peer I=
D so the<br>module can forward packets with the correct peer ID value=2E Th=
is<br>attribute is optional: if tx_peer_id is missing, the module falls bac=
k<br>to the non-multipeer configuration, where tx_peer_id equals rx_peer_id=
=2E<br><br>The attribute is sent only to a kernel that knows it, since olde=
r ones<br>reject OVPN_CMD_PEER_NEW with EINVAL on an attribute they cannot =
parse=2E<br>Define the first DCO capability, DCO_CAP_ASYM_PEER_ID, as a row=
 in the<br>requirement table: the doit policy of OVPN_CMD_PEER_NEW must exp=
ose<br>OVPN_A_PEER_TX_ID as a u32 inside OVPN_A_PEER=2E<br><br>The bit is t=
hen consumed=2E It travels in tls_options, so a peer announces<br>its own I=
D only when it can use asymmetric peer-ids, and a server<br>replies with it=
s own only when the client announced one and the local<br>kernel can do it =
too=2E A peer that announces nothing leaves the other<br>side on symmetric =
peer-ids, so there is nothing to exchange over the<br>wire=2E The local ID =
is generated under the same bit, which also lifts the<br>blanket skip tls_m=
ulti_init_finalize() applied whenever DCO was enabled=2E<br><br>Change-Id: =
Ic5c421ec2e9627340924a05509bb8aff0bbf17da<br>Signed-off-by: Ralf Lici &lt;r=
alf@mandelbit=2Ecom&gt;<br>Signed-off-by: Gianmarco De Gregori &lt;gianmarc=
o@mandelbit=2Ecom&gt;<br>---<br>M src/openvpn/dco=2Ec<br>M src/openvpn/dco=
=2Eh<br>M src/openvpn/dco_freebsd=2Ec<br>M src/openvpn/dco_internal=2Eh<br>=
M src/openvpn/dco_linux=2Ec<br>M src/openvpn/dco_win=2Ec<br>M src/openvpn/i=
nit=2Ec<br>M src/openvpn/ovpn_dco_linux=2Eh<br>M src/openvpn/ssl=2Ec<br>M s=
rc/openvpn/ssl_common=2Eh<br>M src/openvpn/ssl_ncp=2Ec<br>11 files changed,=
 131 insertions(+), 49 deletions(-)<br><br></pre><pre class=3D"blocks" styl=
e=3D"font-family: monospace,monospace; white-space: pre-wrap;">git pull ssh=
://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/83/1983/8</pre><pre st=
yle=3D"font-family: monospace,monospace; white-space: pre-wrap;"><span>diff=
 --git a/src/openvpn/dco=2Ec b/src/openvpn/dco=2Ec</span><br><span>index 0d=
1ae67=2E=2E2bcdc78 100644</span><br><span>--- a/src/openvpn/dco=2Ec</span><=
br><span>+++ b/src/openvpn/dco=2Ec</span><br><span>@@ -62,8 +62,10 @@</span=
><br><span> </span><br><span> {</span><br><span>     bool epoch =3D ks-&gt;=
crypto_options=2Eflags &amp; CO_EPOCH_DATA_KEY_FORMAT;</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-    msg(D_DCO_DEBUG, &quot;%s: rx_peer_id=
=3D%d keyid=3D%d epoch=3D%d, currently %d keys installed&quot;,</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-        __func__, multi-&gt;dco_r=
x_peer_id, ks-&gt;key_id, epoch, multi-&gt;dco_keys_installed);</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    msg(D_DCO_DEBUG,</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+        &quot;%s: rx_peer_id=
=3D%d tx_peer_id=3D%u keyid=3D%d epoch=3D%d, currently %d keys installed&qu=
ot;,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        __func_=
_, multi-&gt;dco_rx_peer_id, multi-&gt;tx_peer_id, ks-&gt;key_id, epoch,</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+        multi-&gt;dco_=
keys_installed);</span><br><span> </span><br><span>     /* Install a key in=
 the PRIMARY slot only when no other key exist=2E</span><br><span>      * F=
rom that moment on, any new key will be installed in the SECONDARY</span><b=
r><span>@@ -515,9 +517,11 @@</span><br><span> }</span><br><span> </span><br=
><span> bool</span><br><span style=3D"color: hsl(0, 100%, 40%);">-dco_check=
_pull_options(msglvl_t msglevel, const struct options *o)</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+dco_check_pull_options(msglvl_t msgle=
vel, const struct tls_multi *multi)</span><br><span> {</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-    if (!o-&gt;use_peer_id)</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    /* asymmetric peer-ids are neg=
otiated, not pushed, so options=2Euse_peer_id</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+     * is not yet in sync when this runs */</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (!multi-&gt;use_pe=
er_id)</span><br><span>     {</span><br><span>         msg(msglevel, &quot;=
OPTIONS IMPORT: Server did not request DATA_V2 packet &quot;</span><br><spa=
n>                       &quot;format required for data channel offload&quo=
t;);</span><br><span>@@ -549,8 +553,8 @@</span><br><span>         c-&gt;c2=
=2Etls_multi-&gt;dco_rx_peer_id =3D -1;</span><br><span>     }</span><br><s=
pan> #endif</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    int re=
t =3D dco_new_peer(&amp;c-&gt;c1=2Etuntap-&gt;dco, multi-&gt;rx_peer_id, so=
ck-&gt;sd, NULL,</span><br><span style=3D"color: hsl(0, 100%, 40%);">-     =
                      proto_is_dgram(sock-&gt;info=2Eproto) ? remoteaddr : =
NULL,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    int ret =
=3D dco_new_peer(&amp;c-&gt;c1=2Etuntap-&gt;dco, multi-&gt;rx_peer_id, mult=
i-&gt;tx_peer_id,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
                         sock-&gt;sd, NULL, proto_is_dgram(sock-&gt;info=2E=
proto) ? remoteaddr : NULL,</span><br><span>                            NUL=
L, NULL);</span><br><span>     if (ret &lt; 0)</span><br><span>     {</span=
><br><span>@@ -633,6 +637,7 @@</span><br><span>     const struct context *c=
 =3D &amp;mi-&gt;context;</span><br><span> </span><br><span>     uint32_t r=
x_peer_id =3D c-&gt;c2=2Etls_multi-&gt;rx_peer_id;</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    uint32_t tx_peer_id =3D c-&gt;c2=2Etls_m=
ulti-&gt;tx_peer_id;</span><br><span>     struct sockaddr *remoteaddr, *loc=
aladdr =3D NULL;</span><br><span>     struct sockaddr_storage local =3D { 0=
 };</span><br><span>     const socket_descriptor_t sd =3D c-&gt;c2=2Elink_s=
ockets[0]-&gt;sd;</span><br><span>@@ -670,7 +675,7 @@</span><br><span>     =
}</span><br><span> </span><br><span>     int ret =3D</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-        dco_new_peer(&amp;c-&gt;c1=2Etuntap=
-&gt;dco, rx_peer_id, sd, localaddr, remoteaddr, vpn_addr4, vpn_addr6);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        dco_new_peer(&a=
mp;c-&gt;c1=2Etuntap-&gt;dco, rx_peer_id, tx_peer_id, sd, localaddr, remote=
addr, vpn_addr4, vpn_addr6);</span><br><span>     if (ret &lt; 0)</span><br=
><span>     {</span><br><span>         return ret;</span><br><span>diff --g=
it a/src/openvpn/dco=2Eh b/src/openvpn/dco=2Eh</span><br><span>index bae239=
d=2E=2E3ddadad 100644</span><br><span>--- a/src/openvpn/dco=2Eh</span><br><=
span>+++ b/src/openvpn/dco=2Eh</span><br><span>@@ -46,6 +46,9 @@</span><br>=
<span> #define DCO_IROUTE_METRIC  100</span><br><span> #define DCO_DEFAULT_=
METRIC 200</span><br><span> </span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+/** Local DCO capability bits, derived from kernel introspection *=
/</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#define DCO_CAP_AS=
YM_PEER_ID (1u &lt;&lt; 0) /**&lt; kernel supports OVPN_A_PEER_TX_ID */</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> #if d=
efined(ENABLE_DCO)</span><br><span> </span><br><span> /**</span><br><span>@=
@ -95,10 +98,10 @@</span><br><span>  * for the first conflicting option fou=
nd and return false=2E</span><br><span>  *</span><br><span>  * @param msgle=
vel  the msg level to use to print the warnings</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">- * @param o         the options struct that hold =
the options</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @para=
m multi     the TLS state holding the negotiated parameters</span><br><span=
>  * @return          true if no conflict was detected, false otherwise</sp=
an><br><span>  */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-bool=
 dco_check_pull_options(msglvl_t msglevel, const struct options *o);</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+bool dco_check_pull_option=
s(msglvl_t msglevel, const struct tls_multi *multi);</span><br><span> </spa=
n><br><span> /**</span><br><span>  * Initialize the DCO context</span><br><=
span>@@ -265,6 +268,7 @@</span><br><span>  *          of them and when it c=
ould not be asked</span><br><span>  */</span><br><span> unsigned int dco_pr=
obe_capabilities(void);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+</span><br><span> #else  /* if defined(ENABLE_DCO) */</span><br><span> =
</span><br><span> typedef void *dco_context_t;</span><br><span>@@ -294,7 +2=
98,7 @@</span><br><span> }</span><br><span> </span><br><span> static inline=
 bool</span><br><span style=3D"color: hsl(0, 100%, 40%);">-dco_check_pull_o=
ptions(msglvl_t msglevel, const struct options *o)</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+dco_check_pull_options(msglvl_t msglevel, co=
nst struct tls_multi *multi)</span><br><span> {</span><br><span>     return=
 false;</span><br><span> }</span><br><span>@@ -405,5 +409,6 @@</span><br><s=
pan> {</span><br><span>     return 0;</span><br><span> }</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+</span><br><span> #endif /* defined(EN=
ABLE_DCO) */</span><br><span> #endif /* ifndef DCO_H */</span><br><span>dif=
f --git a/src/openvpn/dco_freebsd=2Ec b/src/openvpn/dco_freebsd=2Ec</span><=
br><span>index 8615cf0=2E=2Ee914f4c 100644</span><br><span>--- a/src/openvp=
n/dco_freebsd=2Ec</span><br><span>+++ b/src/openvpn/dco_freebsd=2Ec</span><=
br><span>@@ -133,9 +133,9 @@</span><br><span> }</span><br><span> </span><br=
><span> int</span><br><span style=3D"color: hsl(0, 100%, 40%);">-dco_new_pe=
er(dco_context_t *dco, unsigned int rx_peer_id, int sd, struct sockaddr *lo=
caladdr,</span><br><span style=3D"color: hsl(0, 100%, 40%);">-             =
struct sockaddr *remoteaddr, const struct in_addr *vpn_ipv4,</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-             const struct in6_addr *=
vpn_ipv6)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+dco_new_pe=
er(dco_context_t *dco, unsigned int rx_peer_id, unsigned int tx_peer_id, in=
t sd,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+             s=
truct sockaddr *localaddr, struct sockaddr *remoteaddr,</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+             const struct in_addr *vpn_=
ipv4, const struct in6_addr *vpn_ipv6)</span><br><span> {</span><br><span> =
    struct ifdrv drv;</span><br><span>     nvlist_t *nvl, *local_nvl, *remo=
te_nvl;</span><br><span>@@ -143,7 +143,8 @@</span><br><span> </span><br><sp=
an>     nvl =3D nvlist_create(0);</span><br><span> </span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    msg(D_DCO_DEBUG, &quot;%s: rx-peer-id %=
u, fd %d&quot;, __func__, rx_peer_id, sd);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    msg(D_DCO_DEBUG, &quot;%s: rx-peer-id %u, tx-pee=
r-id %u, fd %d&quot;,</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        __func__, rx_peer_id, tx_peer_id, sd);</span><br><span> </span><b=
r><span>     if (localaddr)</span><br><span>     {</span><br><span>diff --g=
it a/src/openvpn/dco_internal=2Eh b/src/openvpn/dco_internal=2Eh</span><br>=
<span>index a9203163=2E=2Eb4821d3 100644</span><br><span>--- a/src/openvpn/=
dco_internal=2Eh</span><br><span>+++ b/src/openvpn/dco_internal=2Eh</span><=
br><span>@@ -59,8 +59,8 @@</span><br><span>  * They are implemented by dco_=
linux=2Ec</span><br><span>  */</span><br><span> </span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-int dco_new_peer(dco_context_t *dco, unsigned in=
t rx_peer_id, socket_descriptor_t sd,</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-                 struct sockaddr *localaddr, struct sockadd=
r *remoteaddr,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+int d=
co_new_peer(dco_context_t *dco, unsigned int rx_peer_id, unsigned int tx_pe=
er_id,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+             =
    socket_descriptor_t sd, struct sockaddr *localaddr, struct sockaddr *re=
moteaddr,</span><br><span>                  const struct in_addr *vpn_ipv4,=
 const struct in6_addr *vpn_ipv6);</span><br><span> </span><br><span> int d=
co_del_peer(dco_context_t *dco, unsigned int rx_peer_id);</span><br><span>d=
iff --git a/src/openvpn/dco_linux=2Ec b/src/openvpn/dco_linux=2Ec</span><br=
><span>index 9e3d12a=2E=2E7c72979 100644</span><br><span>--- a/src/openvpn/=
dco_linux=2Ec</span><br><span>+++ b/src/openvpn/dco_linux=2Ec</span><br><sp=
an>@@ -104,7 +104,8 @@</span><br><span> }</span><br><span> </span><br><span=
> /* What the local kernel supports=2E It cannot change while we run, so th=
e first</span><br><span style=3D"color: hsl(0, 100%, 40%);">- * caller reso=
lves it and the rest just read it=2E */</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+ * caller resolves it and the rest just read it=2E That=
 caller is</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * do_ini=
t_crypto_tls(), which runs before any peer is added=2E */</span><br><span> =
static unsigned int dco_caps =3D 0;</span><br><span> static bool dco_caps_r=
esolved =3D false;</span><br><span> </span><br><span>@@ -120,12 +121,17 @@<=
/span><br><span>  * appear, and before Linux 7=2E4 neither do BE16/BE32 one=
s (b785f5c56fb3)=2E */</span><br><span> struct ovpn_cap_req</span><br><span=
> {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    unsigned int=
 cap;</span><br><span>     uint16_t cmd;</span><br><span>     uint16_t nest=
ed_attr; /* 0 if target_attr is not nested */</span><br><span>     uint16_t=
 target_attr;</span><br><span>     int expected_type;</span><br><span> };</=
span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+sta=
tic const struct ovpn_cap_req dco_capability_reqs[] =3D {</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    { DCO_CAP_ASYM_PEER_ID, OVPN_CMD_=
PEER_NEW, OVPN_A_PEER, OVPN_A_PEER_TX_ID, NL_ATTR_TYPE_U32 },</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+};</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+</span><br><span> /** the outcome of resolving one=
 capability requirement */</span><br><span> enum ovpn_cap_status</span><br>=
<span> {</span><br><span>@@ -421,17 +427,45 @@</span><br><span>         ret=
urn dco_caps;</span><br><span>     }</span><br><span> </span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-    /* no capability is defined yet: resol=
ve one whose answer we already know */</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-    static const struct ovpn_cap_req self_test =3D { OVPN_=
CMD_PEER_NEW, OVPN_A_PEER,</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-                                                   OVPN_A_PEER_ID, NL_=
ATTR_TYPE_U32 };</span><br><span>     struct ovpn_cap_query query;</span><b=
r><span>     CLEAR(query);</span><br><span>     int err =3D ovpn_cap_ask(&a=
mp;query);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    enum ov=
pn_cap_status status =3D err ? OVPN_CAP_UNKNOWN : ovpn_cap_resolve(&amp;que=
ry, &amp;self_test);</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
   free(query=2Elinks);</span><br><span> </span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-    msg(D_DCO_DEBUG, &quot;%s: policy introspection sel=
f-test: %s (status %d, err %d)&quot;, __func__,</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-        status =3D=3D OVPN_CAP_SUPPORTED ? &quot;=
ok&quot; : &quot;unexpected&quot;, (int)status, err);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    for (size_t i =3D 0; i &lt; SIZE(dco_=
capability_reqs); i++)</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        con=
st struct ovpn_cap_req *req =3D &amp;dco_capability_reqs[i];</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+        switch (err ? OVPN_CAP_UNKNOWN : ovpn_cap_res=
olve(&amp;query, req))</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
     case OVPN_CAP_SUPPORTED:</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+                dco_caps |=3D req-&gt;cap;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                break;</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+            case OVPN_CAP_UNSUPPORTED:</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+                msg(D_DCO_DEBUG, &quot=
;%s: kernel does not support DCO capability 0x%x&quot;, __func__,</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+                    req-&gt;c=
ap);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+               =
 break;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+            case OVPN_CAP_UNKNO=
WN:</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                =
/* no CTRL_CMD_GETPOLICY before 5=2E8, no command map before 5=2E10:</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+                 * nothing=
 to warn about */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
              if (!err || err =3D=3D -NLE_OPNOTSUPP)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                    msg(D_DCO_DEBUG,</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+                        =
&quot;%s: kernel has no netlink policy introspection, &quot;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+                        &quot;assu=
ming DCO capability 0x%x is unsupported&quot;,</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+                        __func__, req-&gt;cap);<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+                    =
break;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+             =
   }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+               =
 msg(M_WARN,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
             &quot;Note: cannot determine DCO capability 0x%x from the kern=
el (%s), &quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
                &quot;assuming it is unsupported&quot;,</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+                    req-&gt;cap, nl_get=
error(err));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
         break;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    free(query=2Elinks);</span><br><span> </spa=
n><br><span>     dco_caps_resolved =3D true;</span><br><span>     msg(D_DCO=
_DEBUG, &quot;%s: DCO local capabilities: 0x%x&quot;, __func__, dco_caps);<=
/span><br><span>@@ -580,9 +614,9 @@</span><br><span> #endif</span><br><span=
> </span><br><span> int</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-dco_new_peer(dco_context_t *dco, unsigned int rx_peer_id, int sd, struct =
sockaddr *localaddr,</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
            struct sockaddr *remoteaddr, const struct in_addr *vpn_ipv4,</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-             const struc=
t in6_addr *vpn_ipv6)</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+dco_new_peer(dco_context_t *dco, unsigned int rx_peer_id, unsigned int tx=
_peer_id, int sd,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
           struct sockaddr *localaddr, struct sockaddr *remoteaddr,</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+             const struct i=
n_addr *vpn_ipv4, const struct in6_addr *vpn_ipv6)</span><br><span> {</span=
><br><span>     struct gc_arena gc =3D gc_new();</span><br><span>     const=
 char *remotestr =3D &quot;[undefined]&quot;;</span><br><span>@@ -590,7 +62=
4,8 @@</span><br><span>     {</span><br><span>         remotestr =3D print_=
sockaddr(remoteaddr, &amp;gc);</span><br><span>     }</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    msg(D_DCO_DEBUG, &quot;%s: rx-peer-id %=
u, fd %d, remote addr: %s&quot;, __func__, rx_peer_id, sd, remotestr);</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    msg(D_DCO_DEBUG, &qu=
ot;%s: rx-peer-id %u, tx-peer-id %u, fd %d, remote addr: %s&quot;,</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        __func__, rx_peer_id=
, tx_peer_id, sd, remotestr);</span><br><span> </span><br><span>     struct=
 nl_msg *nl_msg =3D ovpn_dco_nlmsg_create(dco, OVPN_CMD_PEER_NEW);</span><b=
r><span>     if (!nl_msg)</span><br><span>@@ -603,6 +638,13 @@</span><br><s=
pan>     int ret =3D -EMSGSIZE;</span><br><span> </span><br><span>     NLA_=
PUT_U32(nl_msg, OVPN_A_PEER_ID, rx_peer_id);</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    /* old kernels reject the whole command if the=
y see an attribute they do not</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+     * know=2E This is the same answer the TLS layer used to dec=
ide whether to</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
* negotiate an asymmetric ID, so the two cannot disagree */</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    if (dco_caps &amp; DCO_CAP_ASYM=
_PEER_ID)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+        NLA_PUT_U32(nl_m=
sg, OVPN_A_PEER_TX_ID, tx_peer_id);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    }</span><br><span>     NLA_PUT_U32(nl_msg, OVPN_A_PEER_=
SOCKET, sd);</span><br><span> </span><br><span>     /* Set the remote endpo=
int if defined (for UDP) */</span><br><span>@@ -782,12 +824,6 @@</span><br>=
<span> {</span><br><span>     dco-&gt;ovpn_dco_id =3D resolve_ovpn_netlink_=
id(M_FATAL);</span><br><span> </span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-    /* nothing consumes the bitmap yet; resolve it here to exercis=
e the path */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    if (=
check_debug_level(D_DCO_DEBUG))</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-    {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-      =
  dco_probe_capabilities();</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-    }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br=
><span>     dco-&gt;nl_sock =3D nl_socket_alloc();</span><br><span> </span>=
<br><span>     if (!dco-&gt;nl_sock)</span><br><span>diff --git a/src/openv=
pn/dco_win=2Ec b/src/openvpn/dco_win=2Ec</span><br><span>index 16cadc6=2E=
=2Ed5bbc8f 100644</span><br><span>--- a/src/openvpn/dco_win=2Ec</span><br><=
span>+++ b/src/openvpn/dco_win=2Ec</span><br><span>@@ -411,11 +411,12 @@</s=
pan><br><span> }</span><br><span> </span><br><span> int</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-dco_new_peer(dco_context_t *dco, unsigned=
 int rx_peer_id, socket_descriptor_t sd,</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-             struct sockaddr *localaddr, struct sockaddr=
 *remoteaddr,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+dco_ne=
w_peer(dco_context_t *dco, unsigned int rx_peer_id, unsigned int tx_peer_id=
,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+             socke=
t_descriptor_t sd, struct sockaddr *localaddr, struct sockaddr *remoteaddr,=
</span><br><span>              const struct in_addr *vpn_ipv4, const struct=
 in6_addr *vpn_ipv6)</span><br><span> {</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-    msg(D_DCO_DEBUG, &quot;%s: rx-peer-id %u, fd &quot; S=
OCKET_PRINTF, __func__, rx_peer_id, sd);</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    msg(D_DCO_DEBUG, &quot;%s: rx-peer-id %u, tx-peer-=
id %u, fd &quot; SOCKET_PRINTF,</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        __func__, rx_peer_id, tx_peer_id, sd);</span><br><span>=
 </span><br><span>     if (dco-&gt;ifmode =3D=3D DCO_MODE_P2P)</span><br><s=
pan>     {</span><br><span>diff --git a/src/openvpn/init=2Ec b/src/openvpn/=
init=2Ec</span><br><span>index 49fcaf6=2E=2Ef5a9c82 100644</span><br><span>=
--- a/src/openvpn/init=2Ec</span><br><span>+++ b/src/openvpn/init=2Ec</span=
><br><span>@@ -2662,7 +2662,7 @@</span><br><span>         }</span><br><span=
> </span><br><span>         /* Check if pushed options are compatible with =
DCO, if enabled */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
     if (dco_enabled(&amp;c-&gt;options) &amp;&amp; !dco_check_pull_options=
(D_PUSH_ERRORS, &amp;c-&gt;options))</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+        if (dco_enabled(&amp;c-&gt;options) &amp;&amp; !dc=
o_check_pull_options(D_PUSH_ERRORS, c-&gt;c2=2Etls_multi))</span><br><span>=
         {</span><br><span>             msg(D_PUSH_ERRORS, &quot;OPTIONS ER=
ROR: pushed options are incompatible &quot;</span><br><span>               =
                 &quot;with data channel offload=2E Use --disable-dco to co=
nnect to &quot;</span><br><span>@@ -3397,6 +3397,10 @@</span><br><span> </s=
pan><br><span>     /* let the TLS engine know if keys have to be installed =
in DCO or not */</span><br><span>     to=2Edco_enabled =3D dco_enabled(opti=
ons);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (to=2Ed=
co_enabled)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+        to=2Edco_capab=
ilities =3D dco_probe_capabilities();</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    }</span><br><span> </span><br><span>     /*</span><br=
><span>      * Initialize OpenVPN&#39;s master TLS-mode object=2E</span><br=
><span>diff --git a/src/openvpn/ovpn_dco_linux=2Eh b/src/openvpn/ovpn_dco_l=
inux=2Eh</span><br><span>index b3c9ff0=2E=2E28cf97a 100644</span><br><span>=
--- a/src/openvpn/ovpn_dco_linux=2Eh</span><br><span>+++ b/src/openvpn/ovpn=
_dco_linux=2Eh</span><br><span>@@ -54,6 +54,7 @@</span><br><span> 	OVPN_A_P=
EER_LINK_TX_BYTES,</span><br><span> 	OVPN_A_PEER_LINK_RX_PACKETS,</span><br=
><span> 	OVPN_A_PEER_LINK_TX_PACKETS,</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+	OVPN_A_PEER_TX_ID,</span><br><span> </span><br><span> 	_=
_OVPN_A_PEER_MAX,</span><br><span> 	OVPN_A_PEER_MAX =3D (__OVPN_A_PEER_MAX =
- 1)</span><br><span>diff --git a/src/openvpn/ssl=2Ec b/src/openvpn/ssl=2Ec=
</span><br><span>index f781a8e=2E=2E1bd51a5 100644</span><br><span>--- a/sr=
c/openvpn/ssl=2Ec</span><br><span>+++ b/src/openvpn/ssl=2Ec</span><br><span=
>@@ -1216,9 +1216,10 @@</span><br><span>     tls_session_init(multi, &amp;m=
ulti-&gt;session[TM_ACTIVE]);</span><br><span>     tls_session_init(multi, =
&amp;multi-&gt;session[TM_INITIAL]);</span><br><span> </span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-    if (!multi-&gt;opt=2Edco_enabled)</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* Calculate the asy=
mmetric peer-id=2E Leaving it unset is what keeps us from</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+     * announcing one to the peer, so=
 DCO needs the kernel to support it */</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    if (dco_can_asym_peer_id(&amp;multi-&gt;opt))</span>=
<br><span>     {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-     =
   /* Calculate the asymmetric peer-id */</span><br><span>         if (mult=
i-&gt;rx_peer_id =3D=3D MAX_PEER_ID &amp;&amp; multi-&gt;session[TM_INITIAL=
]=2Eopt-&gt;mode !=3D MODE_SERVER)</span><br><span>         {</span><br><sp=
an>             multi-&gt;rx_peer_id =3D (uint32_t)(get_random() % (MAX_PEE=
R_ID - 1));</span><br><span>@@ -1944,9 +1945,16 @@</span><br><span> push_pe=
er_info_peerid(struct buffer *out, const struct tls_multi *multi,</span><br=
><span>                       const struct tls_session *session)</span><br>=
<span> {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    if (multi=
-&gt;rx_peer_id =3D=3D MAX_PEER_ID || session-&gt;opt-&gt;dco_enabled)</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (multi-&gt;rx_pee=
r_id =3D=3D MAX_PEER_ID)</span><br><span>     {</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-        /* No valid peer id or DCO is enabled=2E =
Cannot use this feature */</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        /* No valid peer id */</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+        return true;</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (!dco_c=
an_asym_peer_id(session-&gt;opt))</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
        /* DCO is in use but the local kernel cannot do asymmetric peer-ids=
:</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         * do not =
announce our ID so that the peer falls back as well */</span><br><span>    =
     return true;</span><br><span>     }</span><br><span> </span><br><span>=
@@ -2388,16 +2396,18 @@</span><br><span>     {</span><br><span>         out=
put_peer_info_env(session-&gt;opt-&gt;es, multi-&gt;peer_info);</span><br><=
span>         uint32_t peer_id =3D extract_asymmetric_peer_id(multi-&gt;pee=
r_info);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        if (p=
eer_id !=3D MAX_PEER_ID &amp;&amp; !session-&gt;opt-&gt;dco_enabled)</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+        if (peer_id !=3D M=
AX_PEER_ID &amp;&amp; dco_can_asym_peer_id(session-&gt;opt))</span><br><spa=
n>         {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
     /* set before key_method_2_write() runs, so that a server knows</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+             * whether to =
announce its own ID back */</span><br><span>             multi-&gt;tx_peer_=
id =3D peer_id;</span><br><span>             multi-&gt;use_asymmetric_peer_=
id =3D true;</span><br><span>             multi-&gt;use_peer_id =3D true;</=
span><br><span>         }</span><br><span>         else</span><br><span>   =
      {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            /*=
 Peer has no support for asymmetric peer-id, and DCO currently</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-             * can only handle sym=
metric peer IDs */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
           /* the peer announced nothing, or we cannot use asymmetric peer-=
ids</span><br><span style=3D"color: hsl(120, 100%, 40%);">+             * l=
ocally: stay symmetric */</span><br><span>             multi-&gt;tx_peer_id=
 =3D multi-&gt;rx_peer_id;</span><br><span>         }</span><br><span>     =
}</span><br><span>diff --git a/src/openvpn/ssl_common=2Eh b/src/openvpn/ssl=
_common=2Eh</span><br><span>index 7fda552=2E=2E4a09cb9 100644</span><br><sp=
an>--- a/src/openvpn/ssl_common=2Eh</span><br><span>+++ b/src/openvpn/ssl_c=
ommon=2Eh</span><br><span>@@ -455,12 +455,24 @@</span><br><span>     size_t=
 ekm_label_size;</span><br><span>     size_t ekm_size;</span><br><span> </s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-    bool dco_enabled; /*=
*&lt; Whether keys have to be installed in DCO or not */</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    bool dco_enabled;              /**=
&lt; Whether keys have to be installed in DCO or not */</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    unsigned int dco_capabilities; /**&=
lt; local kernel DCO capability bitmap (DCO_CAP_*) */</span><br><span> </sp=
an><br><span>     /** The app custom control protocols we should announce a=
s supported */</span><br><span>     const char *acc_protocols;</span><br><s=
pan> };</span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+/**</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * Whether=
 asymmetric peer-ids can be used: either DCO is not in the way, or the</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+ * local kernel supports=
 them=2E When false we neither generate nor announce an</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+ * ID, so the remote peer falls back as=
 well=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ */</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+static inline bool</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+dco_can_asym_peer_id(const s=
truct tls_options *o)</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return !o-&g=
t;dco_enabled || (o-&gt;dco_capabilities &amp; DCO_CAP_ASYM_PEER_ID);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span> /** @addtogroup control=
_processor</span><br><span>  *  @{ */</span><br><span> /** @name Index of k=
ey_state objects within a tls_session structure</span><br><span>diff --git =
a/src/openvpn/ssl_ncp=2Ec b/src/openvpn/ssl_ncp=2Ec</span><br><span>index 7=
b15f5f=2E=2Efdec002 100644</span><br><span>--- a/src/openvpn/ssl_ncp=2Ec</s=
pan><br><span>+++ b/src/openvpn/ssl_ncp=2Ec</span><br><span>@@ -403,7 +403,=
7 @@</span><br><span> {</span><br><span>     /* will return 0 if peer_info =
is null */</span><br><span>     const unsigned int iv_proto_peer =3D extrac=
t_iv_proto(multi-&gt;peer_info);</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-    const unsigned int tx_peer_id =3D extract_asymmetric_peer_id=
(multi-&gt;peer_info);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    uint32_t tx_peer_id =3D extract_asymmetric_peer_id(multi-&gt;peer_in=
fo);</span><br><span> </span><br><span>     /* The other peer does not supp=
ort P2P NCP */</span><br><span>     if (!(iv_proto_peer &amp; IV_PROTO_NCP_=
P2P))</span><br><span>@@ -411,6 +411,14 @@</span><br><span>         return;=
</span><br><span>     }</span><br><span> </span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    if (!dco_can_asym_peer_id(session-&gt;opt))</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        /* We cannot use asymmetric pee=
r-ids locally: ignore the announced</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+         * ID and use the legacy shared peer-id selection b=
elow */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        tx_p=
eer_id =3D MAX_PEER_ID;</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        multi-&gt;use_asymmetric_peer_id =3D false;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+</span><br><span>     if (iv_proto_peer &amp; IV_PROT=
O_DATA_V2)</span><br><span>     {</span><br><span>         multi-&gt;use_pe=
er_id =3D true;</span><br><span>@@ -441,8 +449,7 @@</span><br><span>     if=
 (multi-&gt;use_peer_id)</span><br><span>     {</span><br><span>         /*=
 The asymmetric peer-id trumps on the EKM generated ones */</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-        if ((iv_proto_peer &amp; IV_P=
ROTO_TLS_KEY_EXPORT)</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
           &amp;&amp; (tx_peer_id !=3D MAX_PEER_ID) &amp;&amp; !multi-&gt;o=
pt=2Edco_enabled)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      if ((iv_proto_peer &amp; IV_PROTO_TLS_KEY_EXPORT) &amp;&amp; (tx_peer=
_id !=3D MAX_PEER_ID))</span><br><span>         {</span><br><span>         =
    multi-&gt;tx_peer_id =3D tx_peer_id;</span><br><span>             multi=
-&gt;use_asymmetric_peer_id =3D true;</span><br></pre><p>To view, visit <a =
href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1983?usp=3Demail">change=
 1983</a>=2E To unsubscribe, or for help writing mail filters, visit <a hre=
f=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</=
p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemsco=
pe itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link it=
emprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1983?usp=
=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<=
div style=3D"display:none"> Gerrit-MessageType: newpatchset </div>
<div sty=
le=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:n=
one"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Chan=
ge-Id: Ic5c421ec2e9627340924a05509bb8aff0bbf17da </div>
<div style=3D"displ=
ay:none"> Gerrit-Change-Number: 1983 </div>
<div style=3D"display:none"> Ge=
rrit-PatchSet: 8 </div>
<div style=3D"display:none"> Gerrit-Owner: Gianmarc=
o De Gregori &lt;gianmarco@mandelbit=2Ecom&gt; </div>
<div style=3D"display=
:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </=
div>
<div style=3D"display:none"> Gerrit-CC: Antonio Quartulli &lt;antonio@=
mandelbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-CC: Ralf Lic=
i &lt;ralf@mandelbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-C=
C: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<di=
v style=3D"display:none"> Gerrit-Attention: Antonio Quartulli &lt;antonio@m=
andelbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Ar=
ne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--4/Bb8tLUdeQ=--


--===============5630868660999596795==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5630868660999596795==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5630868660999596795==--

