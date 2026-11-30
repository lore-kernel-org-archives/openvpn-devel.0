Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4E16606A690
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 04:34:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=OHzlaeCe;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Qgj9+aPU;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=J5eral8W;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Cc0D45lq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oh3vrkpRTXx3RnxsDxpo+gz5SDZLEcieEg6w7nhUGQ0=; b=OHzlaeCeWRDPbLrOstEkS0wsOB
	Qf/kRHJmuNb+60JwVeNarr9z5msduQiWU03dqrJBGSsIdNM/TcsD2ijeeZaPIumMcTS9uSnFd2lSq
	+EodZqatxiH/huA/dOFKZ/lVrEs6u15IGIPZBPbC1Qn7E8jxb5GJqWnI+wwYP3oFIHi0=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xXt5T-000000008VJ-21Ca;
	Mon, 30 Nov 2026 04:33:59 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xXt5R-000000008VC-2Kyq
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 04:33:57 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=inMkWpBTKpRTzt94BP9BWEbgq2d13GNGignxhncZRnU=; b=Qgj9+aPU15RFQZmv4HXpjjjub3
 hwnx1gU3aI5q8vuv8ySWll7d/9YKZiMkaNanchzjIB0I5zxpVtuA1tAw+d7fO0D8bVajENOoh8+hu
 /FWS9uxYv/Z3Hwz1E58wlX8rmi3IEZcgCuIGWFBGDqP9GleDhXrHv8tKDS8+/WpPZIqE=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=inMkWpBTKpRTzt94BP9BWEbgq2d13GNGignxhncZRnU=; b=J5eral8Wr6sIdhDPxjUfv3Q0MM
 Gsrgsp3ck4lAz5tbyDFFsmB6SStjCZ+gxywCwYHY3OcEfrMIPTKR6n89/18h38a+ALu/+5SJZCQox
 U/z5U6TFqkf0KmeWBDEAANWSkgRJTEliavPQCsFkt+qFZexCDcdTcQWNGbbn78+ygaw4=;
Received: from mail-wr1-f45.google.com ([209.85.221.45])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xXt5O-000000007Ef-1qjK for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 04:33:57 +0000
Received: by mail-wr1-f45.google.com with SMTP id
 ffacd0b85a97d-490d59c3f0aso4541171f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 29 Nov 2026 20:33:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796013228; x=1796618028; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=inMkWpBTKpRTzt94BP9BWEbgq2d13GNGignxhncZRnU=;
 b=Cc0D45lqmOAVuYpZEHWs4gi6U7bHn2ksOC0XuGxS0PvAN5ddkS56YeLVI845JziMrj
 mUMj5RI6rn27Bs0hNt5mfMmVclE9t2vnyD3GWQBuId5bRZkZrrsuppesfhNU0BbEjM2b
 sTwQMI7+0bxSrnT3R2/TERABaXgt1RtTVTfNSG0TrXvZBff7To+UcwCxQoVD6BCFFNeI
 or2GQN9S9Qhwtqk4K2DnDRj0VGnTvB63fbJV/BF+5Ek/Zmp13SrrC/8vcb2J26+GLnQ3
 r1Xit1ZI4eLbb7sM/zxV28TTphIO6OVAJz1qDYx3fs2rm7YKXC77CuTP7dE5vQxvQ998
 VD0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796013228; x=1796618028;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=inMkWpBTKpRTzt94BP9BWEbgq2d13GNGignxhncZRnU=;
 b=TR6gTdpI86S+jDcfJtkoyVTX4GD17MsVHKgaivOITT3/XKRdD6ecFrdWDAZPIbekz9
 8LnQ5MVHTfhUaaWOAukTR3QrjpSWO0xBykwW20goQBfvGi5eKGPNXfMdkIGykZC8/IR8
 zz5LlYSMw9jlEfnNXKhqlRzII7oFJyf4u6BO4gDr7j52ERNCRHqYhamY1Z0/4JKL6aSg
 UQrJqSYlsNkp2wxdI3zyWaHbOuJqRGg+7pDRBT7E+2Y2QiqvmOnfGrp7HjFNDEfUXgtN
 SVIMOX8pc9xdfes2zRrQhK9u2LbgKnYiEWuZncH/7aOVs48LeJhBGTHTJQmErpb1yRG7
 BnHg==
X-Gm-Message-State: APuU4Z97LN6lT8tADIoUgrPPawyfEk7ckoM6VG7MeN0mguScSg84LLRr
 sUbn5la0J64eCA/dDDyuyvlDOkkyE89RUG1mMIWgbnciEo7HxJ+zAKmNyQMqutu9yr6KWnzcTNI
 25afRj79z5dlEGmjv/wA4n2XaOfx7+GSkhFCpkXtPMFETSCvW4WOzltrJIWhdmHloUHUU
X-Gm-Gg: AZFdTZfW9FNCswwkaA3PuEyRDiciCd19IoP7Q7/3NQ+PJE4ib45K5qOYjWENNjeLPxk
 MMb2HdxAnq9fk6utJ40hqO8xBjBxNhyUmxV/CvkgzWaa/3v1bwMOzkahL0AldsIpwuwhFBufNYM
 ZDZFxZ30ZOPR/s2xn6jtGqr92DTSB4L2Y7kjew7/igJUtbDwDysiy+UKETLNhmYgFgL6HSiNYo/
 ElQDvvv1aqlypjBr2vmyM0VnMheCxsyCFOn/OpdieP+cf8B7NoY2JC3YzO58yA6h+DTKQXU6RP4
 Ckwft8DeJ/f/2grm65bpxTWUH8CQt/8kNI9HkVJUDPy+KnsqI2ErdZNd9HaFJcKFkPIW7tM4a4K
 NtDqaD3MRUmfmj+1/M3yFMwzjR+jZHSeBJfHtoMJ16K7UvngY9l4VwxZkfGZC256+n30NN2wwy6
 6eTcWLDyQFtfabd5deySuWXY7aQsCVAmngptkF3ZpmQmkONgc1ULJ3U/+AvMt9NYmjpJ7O2ySEY
 gckdwlXclwlb8U7xrabcNhs9lEXgJPPeyA7U7iJ4N5u+VgvsHhlCLVfT9IUDK4GZtYLvwvgkGUu
 bWUXa21VAOn6MBDVwUtwjHJqlUx1Au23KrdrFamT+VPnAArOjcEmdQWSuhFoJ2T+2Un1zNAAFQJ
 r3Um7HwH1ZhZujFMdZp8f4t+Qs0kkQerp3BQd10vyxbKev29YnFNqwnVRDw5kG4hsvCAaRAk+T9
 FfOiit+9krgirsUnE=
X-Received: by 2002:a05:6000:184f:b0:4bf:4439:a67c with SMTP id
 ffacd0b85a97d-4bf4439a6b1mr18325936f8f.15.1796013227210; 
 Sun, 29 Nov 2026 20:33:47 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm63488500f8f.16.2026.11.29.20.33.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 20:33:46 -0800 (PST)
X-Google-Original-From: "Gianmarco De Gregori (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 04:33:43 +0000
To: Ralf Lici <ralf@mandelbit.com>,
	Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 6
X-Gerrit-Change-Id: Ic5c421ec2e9627340924a05509bb8aff0bbf17da
X-Gerrit-Change-Number: 1983
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1983?usp=email>
X-Gerrit-Commit: 88752dd13050cb21bf943e15ba62ee37167da53f
In-Reply-To: <gerrit.1791286452000.Ic5c421ec2e9627340924a05509bb8aff0bbf17da@gerrit.openvpn.net>
References: <gerrit.1791286452000.Ic5c421ec2e9627340924a05509bb8aff0bbf17da@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzkxMjg2NDUyMDAwLkljNWM0MjFlYzJlOTYyNzM0MDkyNGEwNTUwOWJiOGFmZjBiYmYxN2RhQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <b17e189f05e6139ef26f2a35f2dd0181d62c527d-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xXt5O-000000007Ef-1qjK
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
Content-Type: multipart/mixed; boundary="===============7659661881228588295=="
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7659661881228588295==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="QWGYaomEXYc="; charset=UTF-8

--QWGYaomEXYc=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Gianmarco De Gregori=2E=


Hello Arne Schwabe, 

I'd like you to reexamine a change=2E Please visit
=

    https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1983?usp=3Demail

to look a=
t the new patch set (#6)=2E


Change subject: dco_linux: enable asymmetric =
peer IDs when supported
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E

dco_linux: enable asymmetric peer IDs when supported

When notif=
ying ovpn about a new peer, also send the TX peer ID so the
module can forw=
ard packets with the correct peer ID value=2E This
attribute is optional: i=
f tx_peer_id is missing, the module falls back
to the non-multipeer configu=
ration, where tx_peer_id equals rx_peer_id=2E

The attribute is sent only t=
o a kernel that knows it, since older ones
reject OVPN_CMD_PEER_NEW with EI=
NVAL on an attribute they cannot parse=2E
Define the first DCO capability, =
DCO_CAP_ASYM_PEER_ID, as a row in the
requirement table: the doit policy of=
 OVPN_CMD_PEER_NEW must expose
OVPN_A_PEER_TX_ID as a u32 inside OVPN_A_PEE=
R=2E

The bit is then consumed=2E It travels in tls_options, so a peer anno=
unces
its own ID only when it can use asymmetric peer-ids, and a server
rep=
lies with its own only when the client announced one and the local
kernel c=
an do it too=2E A peer that announces nothing leaves the other
side on symm=
etric peer-ids, so there is nothing to exchange over the
wire=2E The local =
ID is generated under the same bit, which also lifts the
blanket skip tls_m=
ulti_init_finalize() applied whenever DCO was enabled=2E

Change-Id: Ic5c42=
1ec2e9627340924a05509bb8aff0bbf17da
Signed-off-by: Ralf Lici <ralf@mandelbi=
t=2Ecom>
Signed-off-by: Gianmarco De Gregori <gianmarco@mandelbit=2Ecom>
--=
-
M src/openvpn/dco=2Ec
M src/openvpn/dco=2Eh
M src/openvpn/dco_freebsd=2Ec=

M src/openvpn/dco_internal=2Eh
M src/openvpn/dco_linux=2Ec
M src/openvpn/d=
co_win=2Ec
M src/openvpn/init=2Ec
M src/openvpn/ovpn_dco_linux=2Eh
M src/op=
envpn/ssl=2Ec
M src/openvpn/ssl_common=2Eh
M src/openvpn/ssl_ncp=2Ec
11 fil=
es changed, 130 insertions(+), 49 deletions(-)


  git pull ssh://gerrit=2E=
openvpn=2Enet:29418/openvpn refs/changes/83/1983/6

diff --git a/src/openvp=
n/dco=2Ec b/src/openvpn/dco=2Ec
index 0d1ae67=2E=2E2bcdc78 100644
--- a/src=
/openvpn/dco=2Ec
+++ b/src/openvpn/dco=2Ec
@@ -62,8 +62,10 @@
 
 {
     boo=
l epoch =3D ks->crypto_options=2Eflags & CO_EPOCH_DATA_KEY_FORMAT;
-    msg=
(D_DCO_DEBUG, "%s: rx_peer_id=3D%d keyid=3D%d epoch=3D%d, currently %d keys=
 installed",
-        __func__, multi->dco_rx_peer_id, ks->key_id, epoch, m=
ulti->dco_keys_installed);
+    msg(D_DCO_DEBUG,
+        "%s: rx_peer_id=
=3D%d tx_peer_id=3D%u keyid=3D%d epoch=3D%d, currently %d keys installed",
=
+        __func__, multi->dco_rx_peer_id, multi->tx_peer_id, ks->key_id, ep=
och,
+        multi->dco_keys_installed);
 
     /* Install a key in the PR=
IMARY slot only when no other key exist=2E
      * From that moment on, any=
 new key will be installed in the SECONDARY
@@ -515,9 +517,11 @@
 }
 
 bool=

-dco_check_pull_options(msglvl_t msglevel, const struct options *o)
+dco_c=
heck_pull_options(msglvl_t msglevel, const struct tls_multi *multi)
 {
-   =
 if (!o->use_peer_id)
+    /* asymmetric peer-ids are negotiated, not pushe=
d, so options=2Euse_peer_id
+     * is not yet in sync when this runs */
+ =
   if (!multi->use_peer_id)
     {
         msg(msglevel, "OPTIONS IMPORT: =
Server did not request DATA_V2 packet "
                       "format requ=
ired for data channel offload");
@@ -549,8 +553,8 @@
         c->c2=2Etls_m=
ulti->dco_rx_peer_id =3D -1;
     }
 #endif
-    int ret =3D dco_new_peer(&=
c->c1=2Etuntap->dco, multi->rx_peer_id, sock->sd, NULL,
-                  =
         proto_is_dgram(sock->info=2Eproto) ? remoteaddr : NULL,
+    int r=
et =3D dco_new_peer(&c->c1=2Etuntap->dco, multi->rx_peer_id, multi->tx_peer=
_id,
+                           sock->sd, NULL, proto_is_dgram(sock->info=
=2Eproto) ? remoteaddr : NULL,
                            NULL, NULL);
   =
  if (ret < 0)
     {
@@ -633,6 +637,7 @@
     const struct context *c =3D =
&mi->context;
 
     uint32_t rx_peer_id =3D c->c2=2Etls_multi->rx_peer_id;=

+    uint32_t tx_peer_id =3D c->c2=2Etls_multi->tx_peer_id;
     struct so=
ckaddr *remoteaddr, *localaddr =3D NULL;
     struct sockaddr_storage local=
 =3D { 0 };
     const socket_descriptor_t sd =3D c->c2=2Elink_sockets[0]->=
sd;
@@ -670,7 +675,7 @@
     }
 
     int ret =3D
-        dco_new_peer(&c-=
>c1=2Etuntap->dco, rx_peer_id, sd, localaddr, remoteaddr, vpn_addr4, vpn_ad=
dr6);
+        dco_new_peer(&c->c1=2Etuntap->dco, rx_peer_id, tx_peer_id, s=
d, localaddr, remoteaddr, vpn_addr4, vpn_addr6);
     if (ret < 0)
     {
 =
        return ret;
diff --git a/src/openvpn/dco=2Eh b/src/openvpn/dco=2Eh
=
index bae239d=2E=2E3ddadad 100644
--- a/src/openvpn/dco=2Eh
+++ b/src/openv=
pn/dco=2Eh
@@ -46,6 +46,9 @@
 #define DCO_IROUTE_METRIC  100
 #define DCO_D=
EFAULT_METRIC 200
 
+/** Local DCO capability bits, derived from kernel int=
rospection */
+#define DCO_CAP_ASYM_PEER_ID (1u << 0) /**< kernel supports =
OVPN_A_PEER_TX_ID */
+
 #if defined(ENABLE_DCO)
 
 /**
@@ -95,10 +98,10 @@
=
  * for the first conflicting option found and return false=2E
  *
  * @par=
am msglevel  the msg level to use to print the warnings
- * @param o       =
  the options struct that hold the options
+ * @param multi     the TLS sta=
te holding the negotiated parameters
  * @return          true if no confli=
ct was detected, false otherwise
  */
-bool dco_check_pull_options(msglvl_t=
 msglevel, const struct options *o);
+bool dco_check_pull_options(msglvl_t =
msglevel, const struct tls_multi *multi);
 
 /**
  * Initialize the DCO con=
text
@@ -265,6 +268,7 @@
  *          of them and when it could not be aske=
d
  */
 unsigned int dco_probe_capabilities(void);
+
 #else  /* if defined(=
ENABLE_DCO) */
 
 typedef void *dco_context_t;
@@ -294,7 +298,7 @@
 }
 
 st=
atic inline bool
-dco_check_pull_options(msglvl_t msglevel, const struct op=
tions *o)
+dco_check_pull_options(msglvl_t msglevel, const struct tls_multi=
 *multi)
 {
     return false;
 }
@@ -405,5 +409,6 @@
 {
     return 0;
 }
=
+
 #endif /* defined(ENABLE_DCO) */
 #endif /* ifndef DCO_H */
diff --git a=
/src/openvpn/dco_freebsd=2Ec b/src/openvpn/dco_freebsd=2Ec
index 8615cf0=2E=
=2Ee914f4c 100644
--- a/src/openvpn/dco_freebsd=2Ec
+++ b/src/openvpn/dco_f=
reebsd=2Ec
@@ -133,9 +133,9 @@
 }
 
 int
-dco_new_peer(dco_context_t *dco, =
unsigned int rx_peer_id, int sd, struct sockaddr *localaddr,
-             =
struct sockaddr *remoteaddr, const struct in_addr *vpn_ipv4,
-             =
const struct in6_addr *vpn_ipv6)
+dco_new_peer(dco_context_t *dco, unsigned=
 int rx_peer_id, unsigned int tx_peer_id, int sd,
+             struct sock=
addr *localaddr, struct sockaddr *remoteaddr,
+             const struct in=
_addr *vpn_ipv4, const struct in6_addr *vpn_ipv6)
 {
     struct ifdrv drv;=

     nvlist_t *nvl, *local_nvl, *remote_nvl;
@@ -143,7 +143,8 @@
 
     nv=
l =3D nvlist_create(0);
 
-    msg(D_DCO_DEBUG, "%s: rx-peer-id %u, fd %d",=
 __func__, rx_peer_id, sd);
+    msg(D_DCO_DEBUG, "%s: rx-peer-id %u, tx-pe=
er-id %u, fd %d",
+        __func__, rx_peer_id, tx_peer_id, sd);
 
     if=
 (localaddr)
     {
diff --git a/src/openvpn/dco_internal=2Eh b/src/openvpn=
/dco_internal=2Eh
index a9203163=2E=2Eb4821d3 100644
--- a/src/openvpn/dco_=
internal=2Eh
+++ b/src/openvpn/dco_internal=2Eh
@@ -59,8 +59,8 @@
  * They =
are implemented by dco_linux=2Ec
  */
 
-int dco_new_peer(dco_context_t *dc=
o, unsigned int rx_peer_id, socket_descriptor_t sd,
-                 struc=
t sockaddr *localaddr, struct sockaddr *remoteaddr,
+int dco_new_peer(dco_c=
ontext_t *dco, unsigned int rx_peer_id, unsigned int tx_peer_id,
+         =
        socket_descriptor_t sd, struct sockaddr *localaddr, struct sockaddr=
 *remoteaddr,
                  const struct in_addr *vpn_ipv4, const struc=
t in6_addr *vpn_ipv6);
 
 int dco_del_peer(dco_context_t *dco, unsigned int=
 rx_peer_id);
diff --git a/src/openvpn/dco_linux=2Ec b/src/openvpn/dco_linu=
x=2Ec
index 9110649=2E=2E7c72979 100644
--- a/src/openvpn/dco_linux=2Ec
+++=
 b/src/openvpn/dco_linux=2Ec
@@ -104,7 +104,8 @@
 }
 
 /* What the local ke=
rnel supports=2E It cannot change while we run, so the first
- * caller res=
olves it and the rest just read it=2E */
+ * caller resolves it and the res=
t just read it=2E That caller is
+ * do_init_crypto_tls(), which runs befor=
e any peer is added=2E */
 static unsigned int dco_caps =3D 0;
 static bool=
 dco_caps_resolved =3D false;
 
@@ -127,6 +128,10 @@
     int expected_type=
;
 };
 
+static const struct ovpn_cap_req dco_capability_reqs[] =3D {
+    =
{ DCO_CAP_ASYM_PEER_ID, OVPN_CMD_PEER_NEW, OVPN_A_PEER, OVPN_A_PEER_TX_ID, =
NL_ATTR_TYPE_U32 },
+};
+
 /** the outcome of resolving one capability requ=
irement */
 enum ovpn_cap_status
 {
@@ -422,17 +427,45 @@
         return d=
co_caps;
     }
 
-    /* no capability is defined yet: resolve one whose a=
nswer we already know */
-    static const struct ovpn_cap_req self_test =
=3D { 0, OVPN_CMD_PEER_NEW, OVPN_A_PEER,
-                                 =
                  OVPN_A_PEER_ID, NL_ATTR_TYPE_U32 };
     struct ovpn_cap_=
query query;
     CLEAR(query);
     int err =3D ovpn_cap_ask(&query);
-   =
 enum ovpn_cap_status status =3D err ? OVPN_CAP_UNKNOWN : ovpn_cap_resolve(=
&query, &self_test);
-    free(query=2Elinks);
 
-    msg(D_DCO_DEBUG, "%s:=
 policy introspection self-test: %s (status %d, err %d)", __func__,
-      =
  status =3D=3D OVPN_CAP_SUPPORTED ? "ok" : "unexpected", (int)status, err)=
;
+    for (size_t i =3D 0; i < SIZE(dco_capability_reqs); i++)
+    {
+   =
     const struct ovpn_cap_req *req =3D &dco_capability_reqs[i];
+
+       =
 switch (err ? OVPN_CAP_UNKNOWN : ovpn_cap_resolve(&query, req))
+        {=

+            case OVPN_CAP_SUPPORTED:
+                dco_caps |=3D req->=
cap;
+                break;
+
+            case OVPN_CAP_UNSUPPORTED:
+   =
             msg(D_DCO_DEBUG, "%s: kernel does not support DCO capability 0=
x%x", __func__,
+                    req->cap);
+                break;
+
+=
            case OVPN_CAP_UNKNOWN:
+                /* no CTRL_CMD_GETPOLIC=
Y before 5=2E8, no command map before 5=2E10:
+                 * nothing t=
o warn about */
+                if (!err || err =3D=3D -NLE_OPNOTSUPP)
+  =
              {
+                    msg(D_DCO_DEBUG,
+                    =
    "%s: kernel has no netlink policy introspection, "
+                   =
     "assuming DCO capability 0x%x is unsupported",
+                      =
  __func__, req->cap);
+                    break;
+                }
+    =
            msg(M_WARN,
+                    "Note: cannot determine DCO ca=
pability 0x%x from the kernel (%s), "
+                    "assuming it is =
unsupported",
+                    req->cap, nl_geterror(err));
+          =
      break;
+        }
+    }
+
+    free(query=2Elinks);
 
     dco_caps_=
resolved =3D true;
     msg(D_DCO_DEBUG, "%s: DCO local capabilities: 0x%x"=
, __func__, dco_caps);
@@ -581,9 +614,9 @@
 #endif
 
 int
-dco_new_peer(dco=
_context_t *dco, unsigned int rx_peer_id, int sd, struct sockaddr *localadd=
r,
-             struct sockaddr *remoteaddr, const struct in_addr *vpn_ipv=
4,
-             const struct in6_addr *vpn_ipv6)
+dco_new_peer(dco_context=
_t *dco, unsigned int rx_peer_id, unsigned int tx_peer_id, int sd,
+       =
      struct sockaddr *localaddr, struct sockaddr *remoteaddr,
+           =
  const struct in_addr *vpn_ipv4, const struct in6_addr *vpn_ipv6)
 {
     =
struct gc_arena gc =3D gc_new();
     const char *remotestr =3D "[undefined=
]";
@@ -591,7 +624,8 @@
     {
         remotestr =3D print_sockaddr(remote=
addr, &gc);
     }
-    msg(D_DCO_DEBUG, "%s: rx-peer-id %u, fd %d, remote =
addr: %s", __func__, rx_peer_id, sd, remotestr);
+    msg(D_DCO_DEBUG, "%s:=
 rx-peer-id %u, tx-peer-id %u, fd %d, remote addr: %s",
+        __func__, =
rx_peer_id, tx_peer_id, sd, remotestr);
 
     struct nl_msg *nl_msg =3D ov=
pn_dco_nlmsg_create(dco, OVPN_CMD_PEER_NEW);
     if (!nl_msg)
@@ -604,6 +6=
38,13 @@
     int ret =3D -EMSGSIZE;
 
     NLA_PUT_U32(nl_msg, OVPN_A_PEER=
_ID, rx_peer_id);
+    /* old kernels reject the whole command if they see =
an attribute they do not
+     * know=2E This is the same answer the TLS la=
yer used to decide whether to
+     * negotiate an asymmetric ID, so the tw=
o cannot disagree */
+    if (dco_caps & DCO_CAP_ASYM_PEER_ID)
+    {
+    =
    NLA_PUT_U32(nl_msg, OVPN_A_PEER_TX_ID, tx_peer_id);
+    }
     NLA_PUT=
_U32(nl_msg, OVPN_A_PEER_SOCKET, sd);
 
     /* Set the remote endpoint if =
defined (for UDP) */
@@ -783,12 +824,6 @@
 {
     dco->ovpn_dco_id =3D reso=
lve_ovpn_netlink_id(M_FATAL);
 
-    /* nothing consumes the bitmap yet; re=
solve it here to exercise the path */
-    if (check_debug_level(D_DCO_DEBU=
G))
-    {
-        dco_probe_capabilities();
-    }
-
     dco->nl_sock =
=3D nl_socket_alloc();
 
     if (!dco->nl_sock)
diff --git a/src/openvpn/d=
co_win=2Ec b/src/openvpn/dco_win=2Ec
index 16cadc6=2E=2Ed5bbc8f 100644
--- =
a/src/openvpn/dco_win=2Ec
+++ b/src/openvpn/dco_win=2Ec
@@ -411,11 +411,12 =
@@
 }
 
 int
-dco_new_peer(dco_context_t *dco, unsigned int rx_peer_id, soc=
ket_descriptor_t sd,
-             struct sockaddr *localaddr, struct socka=
ddr *remoteaddr,
+dco_new_peer(dco_context_t *dco, unsigned int rx_peer_id,=
 unsigned int tx_peer_id,
+             socket_descriptor_t sd, struct sock=
addr *localaddr, struct sockaddr *remoteaddr,
              const struct in=
_addr *vpn_ipv4, const struct in6_addr *vpn_ipv6)
 {
-    msg(D_DCO_DEBUG, =
"%s: rx-peer-id %u, fd " SOCKET_PRINTF, __func__, rx_peer_id, sd);
+    msg=
(D_DCO_DEBUG, "%s: rx-peer-id %u, tx-peer-id %u, fd " SOCKET_PRINTF,
+     =
   __func__, rx_peer_id, tx_peer_id, sd);
 
     if (dco->ifmode =3D=3D DCO=
_MODE_P2P)
     {
diff --git a/src/openvpn/init=2Ec b/src/openvpn/init=2Ec
=
index 49fcaf6=2E=2Ef5a9c82 100644
--- a/src/openvpn/init=2Ec
+++ b/src/open=
vpn/init=2Ec
@@ -2662,7 +2662,7 @@
         }
 
         /* Check if pushed=
 options are compatible with DCO, if enabled */
-        if (dco_enabled(&c=
->options) && !dco_check_pull_options(D_PUSH_ERRORS, &c->options))
+       =
 if (dco_enabled(&c->options) && !dco_check_pull_options(D_PUSH_ERRORS, c->=
c2=2Etls_multi))
         {
             msg(D_PUSH_ERRORS, "OPTIONS ERROR:=
 pushed options are incompatible "
                                "with da=
ta channel offload=2E Use --disable-dco to connect to "
@@ -3397,6 +3397,10=
 @@
 
     /* let the TLS engine know if keys have to be installed in DCO o=
r not */
     to=2Edco_enabled =3D dco_enabled(options);
+    if (to=2Edco_=
enabled)
+    {
+        to=2Edco_capabilities =3D dco_probe_capabilities()=
;
+    }
 
     /*
      * Initialize OpenVPN's master TLS-mode object=2E
d=
iff --git a/src/openvpn/ovpn_dco_linux=2Eh b/src/openvpn/ovpn_dco_linux=2Eh=

index b3c9ff0=2E=2E28cf97a 100644
--- a/src/openvpn/ovpn_dco_linux=2Eh
+++=
 b/src/openvpn/ovpn_dco_linux=2Eh
@@ -54,6 +54,7 @@
 	OVPN_A_PEER_LINK_TX_B=
YTES,
 	OVPN_A_PEER_LINK_RX_PACKETS,
 	OVPN_A_PEER_LINK_TX_PACKETS,
+	OVPN_=
A_PEER_TX_ID,
 
 	__OVPN_A_PEER_MAX,
 	OVPN_A_PEER_MAX =3D (__OVPN_A_PEER_M=
AX - 1)
diff --git a/src/openvpn/ssl=2Ec b/src/openvpn/ssl=2Ec
index 5476c6=
1=2E=2Ed5a2525 100644
--- a/src/openvpn/ssl=2Ec
+++ b/src/openvpn/ssl=2Ec
@=
@ -1216,9 +1216,10 @@
     tls_session_init(multi, &multi->session[TM_ACTIV=
E]);
     tls_session_init(multi, &multi->session[TM_INITIAL]);
 
-    if (=
!multi->opt=2Edco_enabled)
+    /* Calculate the asymmetric peer-id=2E Leav=
ing it unset is what keeps us from
+     * announcing one to the peer, so D=
CO needs the kernel to support it */
+    if (dco_can_asym_peer_id(&multi->=
opt))
     {
-        /* Calculate the asymmetric peer-id */
         if (m=
ulti->rx_peer_id =3D=3D MAX_PEER_ID && multi->session[TM_INITIAL]=2Eopt->mo=
de !=3D MODE_SERVER)
         {
             multi->rx_peer_id =3D (uint32_=
t)(get_random() % (MAX_PEER_ID - 1));
@@ -1949,9 +1950,16 @@
 push_peer_inf=
o_peerid(struct buffer *out, const struct tls_multi *multi,
               =
        const struct tls_session *session)
 {
-    if (multi->rx_peer_id =
=3D=3D MAX_PEER_ID || session->opt->dco_enabled)
+    if (multi->rx_peer_id=
 =3D=3D MAX_PEER_ID)
     {
-        /* No valid peer id or DCO is enabled=
=2E Cannot use this feature */
+        /* No valid peer id */
+        ret=
urn true;
+    }
+
+    if (!dco_can_asym_peer_id(session->opt))
+    {
+  =
      /* DCO is in use but the local kernel cannot do asymmetric peer-ids:
=
+         * do not announce our ID so that the peer falls back as well */
 =
        return true;
     }
 
@@ -2393,16 +2401,18 @@
     {
         outpu=
t_peer_info_env(session->opt->es, multi->peer_info);
         uint32_t peer=
_id =3D extract_asymmetric_peer_id(multi->peer_info);
-        if (peer_id =
!=3D MAX_PEER_ID && !session->opt->dco_enabled)
+        if (peer_id !=3D M=
AX_PEER_ID && dco_can_asym_peer_id(session->opt))
         {
+            /=
* set before key_method_2_write() runs, so that a server knows
+           =
  * whether to announce its own ID back */
             multi->tx_peer_id =
=3D peer_id;
             multi->use_asymmetric_peer_id =3D true;
         =
    multi->use_peer_id =3D true;
         }
         else
         {
-     =
       /* Peer has no support for asymmetric peer-id, and DCO currently
-  =
           * can only handle symmetric peer IDs */
+            /* the peer=
 announced nothing, or we cannot use asymmetric peer-ids
+             * lo=
cally: stay symmetric */
             multi->tx_peer_id =3D multi->rx_peer_=
id;
         }
     }
diff --git a/src/openvpn/ssl_common=2Eh b/src/openvpn=
/ssl_common=2Eh
index 7fda552=2E=2E4a09cb9 100644
--- a/src/openvpn/ssl_com=
mon=2Eh
+++ b/src/openvpn/ssl_common=2Eh
@@ -455,12 +455,24 @@
     size_t =
ekm_label_size;
     size_t ekm_size;
 
-    bool dco_enabled; /**< Whether=
 keys have to be installed in DCO or not */
+    bool dco_enabled;         =
     /**< Whether keys have to be installed in DCO or not */
+    unsigned =
int dco_capabilities; /**< local kernel DCO capability bitmap (DCO_CAP_*) *=
/
 
     /** The app custom control protocols we should announce as support=
ed */
     const char *acc_protocols;
 };
 
+/**
+ * Whether asymmetric pee=
r-ids can be used: either DCO is not in the way, or the
+ * local kernel su=
pports them=2E When false we neither generate nor announce an
+ * ID, so th=
e remote peer falls back as well=2E
+ */
+static inline bool
+dco_can_asym_=
peer_id(const struct tls_options *o)
+{
+    return !o->dco_enabled || (o->=
dco_capabilities & DCO_CAP_ASYM_PEER_ID);
+}
+
 /** @addtogroup control_pro=
cessor
  *  @{ */
 /** @name Index of key_state objects within a tls_sessio=
n structure
diff --git a/src/openvpn/ssl_ncp=2Ec b/src/openvpn/ssl_ncp=2Ec
=
index 7b15f5f=2E=2Efdec002 100644
--- a/src/openvpn/ssl_ncp=2Ec
+++ b/src/o=
penvpn/ssl_ncp=2Ec
@@ -403,7 +403,7 @@
 {
     /* will return 0 if peer_inf=
o is null */
     const unsigned int iv_proto_peer =3D extract_iv_proto(mul=
ti->peer_info);
-    const unsigned int tx_peer_id =3D extract_asymmetric_p=
eer_id(multi->peer_info);
+    uint32_t tx_peer_id =3D extract_asymmetric_p=
eer_id(multi->peer_info);
 
     /* The other peer does not support P2P NCP=
 */
     if (!(iv_proto_peer & IV_PROTO_NCP_P2P))
@@ -411,6 +411,14 @@
    =
     return;
     }
 
+    if (!dco_can_asym_peer_id(session->opt))
+    {
=
+        /* We cannot use asymmetric peer-ids locally: ignore the announced=

+         * ID and use the legacy shared peer-id selection below */
+     =
   tx_peer_id =3D MAX_PEER_ID;
+        multi->use_asymmetric_peer_id =3D f=
alse;
+    }
+
     if (iv_proto_peer & IV_PROTO_DATA_V2)
     {
         m=
ulti->use_peer_id =3D true;
@@ -441,8 +449,7 @@
     if (multi->use_peer_id=
)
     {
         /* The asymmetric peer-id trumps on the EKM generated one=
s */
-        if ((iv_proto_peer & IV_PROTO_TLS_KEY_EXPORT)
-            &&=
 (tx_peer_id !=3D MAX_PEER_ID) && !multi->opt=2Edco_enabled)
+        if ((=
iv_proto_peer & IV_PROTO_TLS_KEY_EXPORT) && (tx_peer_id !=3D MAX_PEER_ID))
=
         {
             multi->tx_peer_id =3D tx_peer_id;
             mult=
i->use_asymmetric_peer_id =3D true;

-- 
To view, visit https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/1983?usp=3Demail
To unsubscribe, or for help writin=
g mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

=
Gerrit-MessageType: newpatchset
Gerrit-Project: openvpn
Gerrit-Branch: mast=
er
Gerrit-Change-Id: Ic5c421ec2e9627340924a05509bb8aff0bbf17da
Gerrit-Chang=
e-Number: 1983
Gerrit-PatchSet: 6
Gerrit-Owner: Gianmarco De Gregori <gianm=
arco@mandelbit=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=
=2Eorg>
Gerrit-CC: Antonio Quartulli <antonio@mandelbit=2Ecom>
Gerrit-CC: R=
alf Lici <ralf@mandelbit=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-devel@lis=
ts=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc254=
9=2Eorg>
Gerrit-Attention: Gianmarco De Gregori <gianmarco@mandelbit=2Ecom>=


--QWGYaomEXYc=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Gianmarco De Gregori=2E </p>
<p>Gianmar=
co De Gregori <strong>uploaded patch set #6</strong> to this change=2E</p><=
p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1983?usp=3Demail">V=
iew Change</a></p><pre class=3D"blocks" style=3D"font-family: monospace,mon=
ospace; white-space: pre-wrap;">dco_linux: enable asymmetric peer IDs when =
supported<br><br>When notifying ovpn about a new peer, also send the TX pee=
r ID so the<br>module can forward packets with the correct peer ID value=2E=
 This<br>attribute is optional: if tx_peer_id is missing, the module falls =
back<br>to the non-multipeer configuration, where tx_peer_id equals rx_peer=
_id=2E<br><br>The attribute is sent only to a kernel that knows it, since o=
lder ones<br>reject OVPN_CMD_PEER_NEW with EINVAL on an attribute they cann=
ot parse=2E<br>Define the first DCO capability, DCO_CAP_ASYM_PEER_ID, as a =
row in the<br>requirement table: the doit policy of OVPN_CMD_PEER_NEW must =
expose<br>OVPN_A_PEER_TX_ID as a u32 inside OVPN_A_PEER=2E<br><br>The bit i=
s then consumed=2E It travels in tls_options, so a peer announces<br>its ow=
n ID only when it can use asymmetric peer-ids, and a server<br>replies with=
 its own only when the client announced one and the local<br>kernel can do =
it too=2E A peer that announces nothing leaves the other<br>side on symmetr=
ic peer-ids, so there is nothing to exchange over the<br>wire=2E The local =
ID is generated under the same bit, which also lifts the<br>blanket skip tl=
s_multi_init_finalize() applied whenever DCO was enabled=2E<br><br>Change-I=
d: Ic5c421ec2e9627340924a05509bb8aff0bbf17da<br>Signed-off-by: Ralf Lici &l=
t;ralf@mandelbit=2Ecom&gt;<br>Signed-off-by: Gianmarco De Gregori &lt;gianm=
arco@mandelbit=2Ecom&gt;<br>---<br>M src/openvpn/dco=2Ec<br>M src/openvpn/d=
co=2Eh<br>M src/openvpn/dco_freebsd=2Ec<br>M src/openvpn/dco_internal=2Eh<b=
r>M src/openvpn/dco_linux=2Ec<br>M src/openvpn/dco_win=2Ec<br>M src/openvpn=
/init=2Ec<br>M src/openvpn/ovpn_dco_linux=2Eh<br>M src/openvpn/ssl=2Ec<br>M=
 src/openvpn/ssl_common=2Eh<br>M src/openvpn/ssl_ncp=2Ec<br>11 files change=
d, 130 insertions(+), 49 deletions(-)<br><br></pre><pre class=3D"blocks" st=
yle=3D"font-family: monospace,monospace; white-space: pre-wrap;">git pull s=
sh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/83/1983/6</pre><pre =
style=3D"font-family: monospace,monospace; white-space: pre-wrap;"><span>di=
ff --git a/src/openvpn/dco=2Ec b/src/openvpn/dco=2Ec</span><br><span>index =
0d1ae67=2E=2E2bcdc78 100644</span><br><span>--- a/src/openvpn/dco=2Ec</span=
><br><span>+++ b/src/openvpn/dco=2Ec</span><br><span>@@ -62,8 +62,10 @@</sp=
an><br><span> </span><br><span> {</span><br><span>     bool epoch =3D ks-&g=
t;crypto_options=2Eflags &amp; CO_EPOCH_DATA_KEY_FORMAT;</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-    msg(D_DCO_DEBUG, &quot;%s: rx_peer_i=
d=3D%d keyid=3D%d epoch=3D%d, currently %d keys installed&quot;,</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-        __func__, multi-&gt;dco_=
rx_peer_id, ks-&gt;key_id, epoch, multi-&gt;dco_keys_installed);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    msg(D_DCO_DEBUG,</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+        &quot;%s: rx_peer_id=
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
><span>index 9110649=2E=2E7c72979 100644</span><br><span>--- a/src/openvpn/=
dco_linux=2Ec</span><br><span>+++ b/src/openvpn/dco_linux=2Ec</span><br><sp=
an>@@ -104,7 +104,8 @@</span><br><span> }</span><br><span> </span><br><span=
> /* What the local kernel supports=2E It cannot change while we run, so th=
e first</span><br><span style=3D"color: hsl(0, 100%, 40%);">- * caller reso=
lves it and the rest just read it=2E */</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+ * caller resolves it and the rest just read it=2E That=
 caller is</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * do_ini=
t_crypto_tls(), which runs before any peer is added=2E */</span><br><span> =
static unsigned int dco_caps =3D 0;</span><br><span> static bool dco_caps_r=
esolved =3D false;</span><br><span> </span><br><span>@@ -127,6 +128,10 @@</=
span><br><span>     int expected_type;</span><br><span> };</span><br><span>=
 </span><br><span style=3D"color: hsl(120, 100%, 40%);">+static const struc=
t ovpn_cap_req dco_capability_reqs[] =3D {</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    { DCO_CAP_ASYM_PEER_ID, OVPN_CMD_PEER_NEW, OVPN_=
A_PEER, OVPN_A_PEER_TX_ID, NL_ATTR_TYPE_U32 },</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+};</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+</span><br><span> /** the outcome of resolving one capability req=
uirement */</span><br><span> enum ovpn_cap_status</span><br><span> {</span>=
<br><span>@@ -422,17 +427,45 @@</span><br><span>         return dco_caps;</=
span><br><span>     }</span><br><span> </span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-    /* no capability is defined yet: resolve one whose an=
swer we already know */</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-    static const struct ovpn_cap_req self_test =3D { 0, OVPN_CMD_PEER_NEW=
, OVPN_A_PEER,</span><br><span style=3D"color: hsl(0, 100%, 40%);">-       =
                                            OVPN_A_PEER_ID, NL_ATTR_TYPE_U3=
2 };</span><br><span>     struct ovpn_cap_query query;</span><br><span>    =
 CLEAR(query);</span><br><span>     int err =3D ovpn_cap_ask(&amp;query);</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-    enum ovpn_cap_statu=
s status =3D err ? OVPN_CAP_UNKNOWN : ovpn_cap_resolve(&amp;query, &amp;sel=
f_test);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    free(quer=
y=2Elinks);</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, =
40%);">-    msg(D_DCO_DEBUG, &quot;%s: policy introspection self-test: %s (=
status %d, err %d)&quot;, __func__,</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-        status =3D=3D OVPN_CAP_SUPPORTED ? &quot;ok&quot; : &=
quot;unexpected&quot;, (int)status, err);</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    for (size_t i =3D 0; i &lt; SIZE(dco_capability_r=
eqs); i++)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        const struct ov=
pn_cap_req *req =3D &amp;dco_capability_reqs[i];</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+        switch (err ? OVPN_CAP_UNKNOWN : ovpn_cap_resolve(&amp;qu=
ery, req))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            case OV=
PN_CAP_SUPPORTED:</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
              dco_caps |=3D req-&gt;cap;</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+                break;</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+            case OVPN_CAP_UNSUPPORTED:</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+                msg(D_DCO_DEBUG, &quot;%s: kernel d=
oes not support DCO capability 0x%x&quot;, __func__,</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                    req-&gt;cap);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+                break;</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            case OVPN_CAP_UNKNOWN:</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+                /* no CTRL=
_CMD_GETPOLICY before 5=2E8, no command map before 5=2E10:</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+                 * nothing to warn a=
bout */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            =
    if (!err || err =3D=3D -NLE_OPNOTSUPP)</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+                {</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+                    msg(D_DCO_DEBUG,</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+                        &quot;%s: ker=
nel has no netlink policy introspection, &quot;</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+                        &quot;assuming DCO capa=
bility 0x%x is unsupported&quot;,</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+                        __func__, req-&gt;cap);</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+                    break;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+                }</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+                msg(M_WARN,<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+                    =
&quot;Note: cannot determine DCO capability 0x%x from the kernel (%s), &quo=
t;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                 =
   &quot;assuming it is unsupported&quot;,</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+                    req-&gt;cap, nl_geterror(err));<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+                brea=
k;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    free(query=2Elinks);</span><br><span> </span><br><span> =
    dco_caps_resolved =3D true;</span><br><span>     msg(D_DCO_DEBUG, &quot=
;%s: DCO local capabilities: 0x%x&quot;, __func__, dco_caps);</span><br><sp=
an>@@ -581,9 +614,9 @@</span><br><span> #endif</span><br><span> </span><br>=
<span> int</span><br><span style=3D"color: hsl(0, 100%, 40%);">-dco_new_pee=
r(dco_context_t *dco, unsigned int rx_peer_id, int sd, struct sockaddr *loc=
aladdr,</span><br><span style=3D"color: hsl(0, 100%, 40%);">-             s=
truct sockaddr *remoteaddr, const struct in_addr *vpn_ipv4,</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-             const struct in6_addr *v=
pn_ipv6)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+dco_new_pee=
r(dco_context_t *dco, unsigned int rx_peer_id, unsigned int tx_peer_id, int=
 sd,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+             st=
ruct sockaddr *localaddr, struct sockaddr *remoteaddr,</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+             const struct in_addr *vpn_i=
pv4, const struct in6_addr *vpn_ipv6)</span><br><span> {</span><br><span>  =
   struct gc_arena gc =3D gc_new();</span><br><span>     const char *remote=
str =3D &quot;[undefined]&quot;;</span><br><span>@@ -591,7 +624,8 @@</span>=
<br><span>     {</span><br><span>         remotestr =3D print_sockaddr(remo=
teaddr, &amp;gc);</span><br><span>     }</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-    msg(D_DCO_DEBUG, &quot;%s: rx-peer-id %u, fd %d, rem=
ote addr: %s&quot;, __func__, rx_peer_id, sd, remotestr);</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    msg(D_DCO_DEBUG, &quot;%s: rx-pee=
r-id %u, tx-peer-id %u, fd %d, remote addr: %s&quot;,</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        __func__, rx_peer_id, tx_peer_id,=
 sd, remotestr);</span><br><span> </span><br><span>     struct nl_msg *nl_m=
sg =3D ovpn_dco_nlmsg_create(dco, OVPN_CMD_PEER_NEW);</span><br><span>     =
if (!nl_msg)</span><br><span>@@ -604,6 +638,13 @@</span><br><span>     int =
ret =3D -EMSGSIZE;</span><br><span> </span><br><span>     NLA_PUT_U32(nl_ms=
g, OVPN_A_PEER_ID, rx_peer_id);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    /* old kernels reject the whole command if they see an attr=
ibute they do not</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
   * know=2E This is the same answer the TLS layer used to decide whether t=
o</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * negotiate a=
n asymmetric ID, so the two cannot disagree */</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    if (dco_caps &amp; DCO_CAP_ASYM_PEER_ID)</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        NLA_PUT_U32(nl_msg, OVPN_A_PE=
ER_TX_ID, tx_peer_id);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    }</span><br><span>     NLA_PUT_U32(nl_msg, OVPN_A_PEER_SOCKET, sd);<=
/span><br><span> </span><br><span>     /* Set the remote endpoint if define=
d (for UDP) */</span><br><span>@@ -783,12 +824,6 @@</span><br><span> {</spa=
n><br><span>     dco-&gt;ovpn_dco_id =3D resolve_ovpn_netlink_id(M_FATAL);<=
/span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-    =
/* nothing consumes the bitmap yet; resolve it here to exercise the path */=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    if (check_debug_l=
evel(D_DCO_DEBUG))</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
 {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        dco_probe_c=
apabilities();</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    }</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span>     d=
co-&gt;nl_sock =3D nl_socket_alloc();</span><br><span> </span><br><span>   =
  if (!dco-&gt;nl_sock)</span><br><span>diff --git a/src/openvpn/dco_win=2E=
c b/src/openvpn/dco_win=2Ec</span><br><span>index 16cadc6=2E=2Ed5bbc8f 1006=
44</span><br><span>--- a/src/openvpn/dco_win=2Ec</span><br><span>+++ b/src/=
openvpn/dco_win=2Ec</span><br><span>@@ -411,11 +411,12 @@</span><br><span> =
}</span><br><span> </span><br><span> int</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-dco_new_peer(dco_context_t *dco, unsigned int rx_peer_id=
, socket_descriptor_t sd,</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-             struct sockaddr *localaddr, struct sockaddr *remoteaddr,</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+dco_new_peer(dco_cont=
ext_t *dco, unsigned int rx_peer_id, unsigned int tx_peer_id,</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+             socket_descriptor_t =
sd, struct sockaddr *localaddr, struct sockaddr *remoteaddr,</span><br><spa=
n>              const struct in_addr *vpn_ipv4, const struct in6_addr *vpn_=
ipv6)</span><br><span> {</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-    msg(D_DCO_DEBUG, &quot;%s: rx-peer-id %u, fd &quot; SOCKET_PRINTF, _=
_func__, rx_peer_id, sd);</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    msg(D_DCO_DEBUG, &quot;%s: rx-peer-id %u, tx-peer-id %u, fd &quot=
; SOCKET_PRINTF,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     __func__, rx_peer_id, tx_peer_id, sd);</span><br><span> </span><br><sp=
an>     if (dco-&gt;ifmode =3D=3D DCO_MODE_P2P)</span><br><span>     {</spa=
n><br><span>diff --git a/src/openvpn/init=2Ec b/src/openvpn/init=2Ec</span>=
<br><span>index 49fcaf6=2E=2Ef5a9c82 100644</span><br><span>--- a/src/openv=
pn/init=2Ec</span><br><span>+++ b/src/openvpn/init=2Ec</span><br><span>@@ -=
2662,7 +2662,7 @@</span><br><span>         }</span><br><span> </span><br><s=
pan>         /* Check if pushed options are compatible with DCO, if enabled=
 */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        if (dco_en=
abled(&amp;c-&gt;options) &amp;&amp; !dco_check_pull_options(D_PUSH_ERRORS,=
 &amp;c-&gt;options))</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        if (dco_enabled(&amp;c-&gt;options) &amp;&amp; !dco_check_pull_op=
tions(D_PUSH_ERRORS, c-&gt;c2=2Etls_multi))</span><br><span>         {</spa=
n><br><span>             msg(D_PUSH_ERRORS, &quot;OPTIONS ERROR: pushed opt=
ions are incompatible &quot;</span><br><span>                              =
  &quot;with data channel offload=2E Use --disable-dco to connect to &quot;=
</span><br><span>@@ -3397,6 +3397,10 @@</span><br><span> </span><br><span> =
    /* let the TLS engine know if keys have to be installed in DCO or not *=
/</span><br><span>     to=2Edco_enabled =3D dco_enabled(options);</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    if (to=2Edco_enabled)</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        to=2Edco_capabilities =3D dco=
_probe_capabilities();</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    }</span><br><span> </span><br><span>     /*</span><br><span>      * =
Initialize OpenVPN&#39;s master TLS-mode object=2E</span><br><span>diff --g=
it a/src/openvpn/ovpn_dco_linux=2Eh b/src/openvpn/ovpn_dco_linux=2Eh</span>=
<br><span>index b3c9ff0=2E=2E28cf97a 100644</span><br><span>--- a/src/openv=
pn/ovpn_dco_linux=2Eh</span><br><span>+++ b/src/openvpn/ovpn_dco_linux=2Eh<=
/span><br><span>@@ -54,6 +54,7 @@</span><br><span> 	OVPN_A_PEER_LINK_TX_BYT=
ES,</span><br><span> 	OVPN_A_PEER_LINK_RX_PACKETS,</span><br><span> 	OVPN_A=
_PEER_LINK_TX_PACKETS,</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+	OVPN_A_PEER_TX_ID,</span><br><span> </span><br><span> 	__OVPN_A_PEER_MA=
X,</span><br><span> 	OVPN_A_PEER_MAX =3D (__OVPN_A_PEER_MAX - 1)</span><br>=
<span>diff --git a/src/openvpn/ssl=2Ec b/src/openvpn/ssl=2Ec</span><br><spa=
n>index 5476c61=2E=2Ed5a2525 100644</span><br><span>--- a/src/openvpn/ssl=
=2Ec</span><br><span>+++ b/src/openvpn/ssl=2Ec</span><br><span>@@ -1216,9 +=
1216,10 @@</span><br><span>     tls_session_init(multi, &amp;multi-&gt;sess=
ion[TM_ACTIVE]);</span><br><span>     tls_session_init(multi, &amp;multi-&g=
t;session[TM_INITIAL]);</span><br><span> </span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-    if (!multi-&gt;opt=2Edco_enabled)</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    /* Calculate the asymmetric peer-=
id=2E Leaving it unset is what keeps us from</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+     * announcing one to the peer, so DCO needs th=
e kernel to support it */</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    if (dco_can_asym_peer_id(&amp;multi-&gt;opt))</span><br><span>   =
  {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        /* Calcula=
te the asymmetric peer-id */</span><br><span>         if (multi-&gt;rx_peer=
_id =3D=3D MAX_PEER_ID &amp;&amp; multi-&gt;session[TM_INITIAL]=2Eopt-&gt;m=
ode !=3D MODE_SERVER)</span><br><span>         {</span><br><span>          =
   multi-&gt;rx_peer_id =3D (uint32_t)(get_random() % (MAX_PEER_ID - 1));</=
span><br><span>@@ -1949,9 +1950,16 @@</span><br><span> push_peer_info_peeri=
d(struct buffer *out, const struct tls_multi *multi,</span><br><span>      =
                 const struct tls_session *session)</span><br><span> {</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-    if (multi-&gt;rx_peer_=
id =3D=3D MAX_PEER_ID || session-&gt;opt-&gt;dco_enabled)</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    if (multi-&gt;rx_peer_id =3D=3D M=
AX_PEER_ID)</span><br><span>     {</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-        /* No valid peer id or DCO is enabled=2E Cannot use th=
is feature */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  /* No valid peer id */</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+        return true;</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    if (!dco_can_asym_peer_=
id(session-&gt;opt))</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        /* DC=
O is in use but the local kernel cannot do asymmetric peer-ids:</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+         * do not announce our =
ID so that the peer falls back as well */</span><br><span>         return t=
rue;</span><br><span>     }</span><br><span> </span><br><span>@@ -2393,16 +=
2401,18 @@</span><br><span>     {</span><br><span>         output_peer_info=
_env(session-&gt;opt-&gt;es, multi-&gt;peer_info);</span><br><span>        =
 uint32_t peer_id =3D extract_asymmetric_peer_id(multi-&gt;peer_info);</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-        if (peer_id !=3D M=
AX_PEER_ID &amp;&amp; !session-&gt;opt-&gt;dco_enabled)</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        if (peer_id !=3D MAX_PEER_ID &a=
mp;&amp; dco_can_asym_peer_id(session-&gt;opt))</span><br><span>         {<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+            /* set b=
efore key_method_2_write() runs, so that a server knows</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+             * whether to announce its =
own ID back */</span><br><span>             multi-&gt;tx_peer_id =3D peer_i=
d;</span><br><span>             multi-&gt;use_asymmetric_peer_id =3D true;<=
/span><br><span>             multi-&gt;use_peer_id =3D true;</span><br><spa=
n>         }</span><br><span>         else</span><br><span>         {</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-            /* Peer has no =
support for asymmetric peer-id, and DCO currently</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-             * can only handle symmetric peer I=
Ds */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            /*=
 the peer announced nothing, or we cannot use asymmetric peer-ids</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+             * locally: stay =
symmetric */</span><br><span>             multi-&gt;tx_peer_id =3D multi-&g=
t;rx_peer_id;</span><br><span>         }</span><br><span>     }</span><br><=
span>diff --git a/src/openvpn/ssl_common=2Eh b/src/openvpn/ssl_common=2Eh</=
span><br><span>index 7fda552=2E=2E4a09cb9 100644</span><br><span>--- a/src/=
openvpn/ssl_common=2Eh</span><br><span>+++ b/src/openvpn/ssl_common=2Eh</sp=
an><br><span>@@ -455,12 +455,24 @@</span><br><span>     size_t ekm_label_si=
ze;</span><br><span>     size_t ekm_size;</span><br><span> </span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-    bool dco_enabled; /**&lt; Whether=
 keys have to be installed in DCO or not */</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    bool dco_enabled;              /**&lt; Whether =
keys have to be installed in DCO or not */</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    unsigned int dco_capabilities; /**&lt; local ker=
nel DCO capability bitmap (DCO_CAP_*) */</span><br><span> </span><br><span>=
     /** The app custom control protocols we should announce as supported *=
/</span><br><span>     const char *acc_protocols;</span><br><span> };</span=
><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+/**</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+ * Whether asymmetric p=
eer-ids can be used: either DCO is not in the way, or the</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+ * local kernel supports them=2E When=
 false we neither generate nor announce an</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+ * ID, so the remote peer falls back as well=2E</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+static inline bool</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+dco_can_asym_peer_id(const struct tls_opt=
ions *o)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    return !o-&gt;dco_enabled=
 || (o-&gt;dco_capabilities &amp; DCO_CAP_ASYM_PEER_ID);</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+</span><br><span> /** @addtogroup control_processor</spa=
n><br><span>  *  @{ */</span><br><span> /** @name Index of key_state object=
s within a tls_session structure</span><br><span>diff --git a/src/openvpn/s=
sl_ncp=2Ec b/src/openvpn/ssl_ncp=2Ec</span><br><span>index 7b15f5f=2E=2Efde=
c002 100644</span><br><span>--- a/src/openvpn/ssl_ncp=2Ec</span><br><span>+=
++ b/src/openvpn/ssl_ncp=2Ec</span><br><span>@@ -403,7 +403,7 @@</span><br>=
<span> {</span><br><span>     /* will return 0 if peer_info is null */</spa=
n><br><span>     const unsigned int iv_proto_peer =3D extract_iv_proto(mult=
i-&gt;peer_info);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    =
const unsigned int tx_peer_id =3D extract_asymmetric_peer_id(multi-&gt;peer=
_info);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    uint32_t=
 tx_peer_id =3D extract_asymmetric_peer_id(multi-&gt;peer_info);</span><br>=
<span> </span><br><span>     /* The other peer does not support P2P NCP */<=
/span><br><span>     if (!(iv_proto_peer &amp; IV_PROTO_NCP_P2P))</span><br=
><span>@@ -411,6 +411,14 @@</span><br><span>         return;</span><br><spa=
n>     }</span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    if (!dco_can_asym_peer_id(session-&gt;opt))</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+        /* We cannot use asymmetric peer-ids locally: =
ignore the announced</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+         * ID and use the legacy shared peer-id selection below */</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        tx_peer_id =3D MAX_=
PEER_ID;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        mul=
ti-&gt;use_asymmetric_peer_id =3D false;</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+</span><br><span>     if (iv_proto_peer &amp; IV_PROTO_DATA_V2)</spa=
n><br><span>     {</span><br><span>         multi-&gt;use_peer_id =3D true;=
</span><br><span>@@ -441,8 +449,7 @@</span><br><span>     if (multi-&gt;use=
_peer_id)</span><br><span>     {</span><br><span>         /* The asymmetric=
 peer-id trumps on the EKM generated ones */</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-        if ((iv_proto_peer &amp; IV_PROTO_TLS_KEY_EX=
PORT)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            &amp=
;&amp; (tx_peer_id !=3D MAX_PEER_ID) &amp;&amp; !multi-&gt;opt=2Edco_enable=
d)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if ((iv_p=
roto_peer &amp; IV_PROTO_TLS_KEY_EXPORT) &amp;&amp; (tx_peer_id !=3D MAX_PE=
ER_ID))</span><br><span>         {</span><br><span>             multi-&gt;t=
x_peer_id =3D tx_peer_id;</span><br><span>             multi-&gt;use_asymme=
tric_peer_id =3D true;</span><br></pre><p>To view, visit <a href=3D"https:/=
/gerrit=2Eopenvpn=2Enet/c/openvpn/+/1983?usp=3Demail">change 1983</a>=2E To=
 unsubscribe, or for help writing mail filters, visit <a href=3D"https://ge=
rrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscop=
e itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"=
action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" =
href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1983?usp=3Demail"/><meta=
 itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"dis=
play:none"> Gerrit-MessageType: newpatchset </div>
<div style=3D"display:no=
ne"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Bra=
nch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: Ic5c421ec=
2e9627340924a05509bb8aff0bbf17da </div>
<div style=3D"display:none"> Gerrit=
-Change-Number: 1983 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 6=
 </div>
<div style=3D"display:none"> Gerrit-Owner: Gianmarco De Gregori &lt=
;gianmarco@mandelbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-R=
eviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-CC: Antonio Quartulli &lt;antonio@mandelbit=2Ecom=
&gt; </div>
<div style=3D"display:none"> Gerrit-CC: Ralf Lici &lt;ralf@mand=
elbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-deve=
l &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt=
; </div>
<div style=3D"display:none"> Gerrit-Attention: Gianmarco De Gregor=
i &lt;gianmarco@mandelbit=2Ecom&gt; </div>

</body></html>
--QWGYaomEXYc=--


--===============7659661881228588295==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7659661881228588295==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7659661881228588295==--

