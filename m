Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBA0B606A31D
	for <openvpn-devel@archiver.kernel.org>; Wed,  9 Dec 2026 08:42:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=OunTyKZK;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=mSRTXG+o;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=dpxkNuvM;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=M2xdKtCh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3aZ/LkDDdB0IEubd+FrsWoh5Q6OvEbRL8FwGBgvYUTA=; b=OunTyKZK++BlzBSO99nWy3PwVI
	qYP0PPFljGBXlum2uYz+V9Yml1REUNP650soUi6TSSPj1ERnHqhSZ8RqQL3vNUiMKE2txKwHhGKVL
	nKaPdiiwWwpupWW+HEax6U4liWAUSah8WHa+KL+D30ayBZuJbodoVdyd4F6DpKopIK7Y=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xbDFY-000000004vo-1vK4;
	Wed, 09 Dec 2026 08:42:08 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xbDFW-000000004vi-3y7y
 for openvpn-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 08:42:06 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Qzi0E73oBUQW2bPJwGeiBrlD1hX3YFyGW4Ct1bd9WnQ=; b=mSRTXG+oH6hdnxSPDIdcuO6VEV
 3w/BJQg2uzzXtFSc/3SrVnJaqezdCE1tuwJSVPI1/ogUm7YIsq4zaJ1iQiVmZj2awARzhddsaA0Y6
 BHkqgl2sQ7/ELXuPv5FhiWlw53U+IekvHcoBkS0yI6XGF5I6SnJOOxwS5Yyl57i8dIg0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Qzi0E73oBUQW2bPJwGeiBrlD1hX3YFyGW4Ct1bd9WnQ=; b=dpxkNuvMBNidvBUkZ7YLxCbrU8
 PzKFivUY+sVLX92qsFpEm4EfPIyFi+d17SKe7hOH6l+umkLgb8L6mc3uz/+Jq1dD+HrX3GI3qvhgz
 iL4ZXIifTwILUH3INQkZMrzLEfiVVBui223IZBqRVthywLcwd/dA2eb9Y2bbl1HUzisU=;
Received: from mail-wm1-f47.google.com ([209.85.128.47])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xbDFT-000000002re-3ai9 for openvpn-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 08:42:06 +0000
Received: by mail-wm1-f47.google.com with SMTP id
 5b1f17b1804b1-4bb61185057so3790255e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 09 Dec 2026 00:42:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796805717; x=1797410517; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Qzi0E73oBUQW2bPJwGeiBrlD1hX3YFyGW4Ct1bd9WnQ=;
 b=M2xdKtCh+25s+ezuUddK2BZfQzAso9ydwOClU562cWKOdrkAz42iAzl/Vsz6KlI4DQ
 6IgDneHJfpnLQUACMqXP37Jmkna3lSN9TMJxWZ6p0IRxXeapAJINZmeL36M24byvAlCT
 1TLm/dzZF8+sAj3Usl5Wf5IAHyokW97/A1v/wgksK0YnC/e5M6/aam/30iz0HhJ3ZPQX
 DkMkvcTe1Ch+eVYg9IBzRxdbASC7s85JODyIthxmRYVy0sVWrbKM6DOcbauQeLzRD/LJ
 cE7plYnIz00lHgiprBypXDjKLtguocN17s8oyR6+03GuWKbUp7vYLbqzlyU4JnEnx39C
 dDkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796805717; x=1797410517;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=Qzi0E73oBUQW2bPJwGeiBrlD1hX3YFyGW4Ct1bd9WnQ=;
 b=MP8JJB9enMtSeBRU5onV1q2YcGCIC8NmZ+ZmoxMMCUfxOjjYhk+s/2t7fwRQsdUwMn
 OraPF2l9hvAE7nOJP598qGSDzyj0anFkFq/cwYa542bT5NT3XUfNaKU6cXi6P9LQws86
 jw2LLaG0grGPc0Jw40ocsaG7Bw4GfxtN5zJXR8u26+WtMQnPuwbqn+QFn+HGG4nA8+CI
 oHs1nNnSlephjGtZdzaVOMkaIJjVivUPv1m4HdGT5qd0XMFFz5R2HKWIFIFWu55kqE/P
 tArVzbW1wHTWVg/bYngjwL//+AVn3wI8Ah77v2WheBsb09nA5m3S74jT2uIt8wy609dk
 cW4Q==
X-Gm-Message-State: APuU4Z/uf6J6bNhU5KUEc7QLcEV9V3kk13qYRWf37kiTL5pLZ28uarWd
 0kdZFMqvEgz3CFaI7mJ/ZoquH57b+IELfD7k3zMa9l7vmrVgpwT2KKHZWVtuIRzrHahYDqS9r4m
 58abSmYWMic2z/2XPcpoFDfNnAI6fi789waTJGM3gBwq6daAttSDeK6reFXQCPck36LSF
X-Gm-Gg: AZFdTZcdaB9ByxXqOJc0nZ8w/TezwCJYDThjPdRQrdUzIo6up1bye+yfjX6FguHpEHX
 pZxUaYAK+q2Fy8Hs09SbEnBEJtUqkQCeTDv/56CdbyR3VNLL5qwEAdio/wVPhYp0YmTf9B9TPzu
 cJ023aeTRFs2UhiBtTaocT3vCfbpg+poGzjYDIdCAEYirD1uFk+ims6hRSTjj4PzSZ03sN5L2Tn
 bj9G3V2vyjtgWWKnVAcRcdjrtyoKk0QrZ4EQVC0hACDtE8hPfRXTN3/AVBm2tjDtatTSqlOoETG
 j1rirGuwDyzQeLBjj+3yvzwNb8XGRyD+QBOdlqQ/whE02ktGCDAAAuiZa4BliTt50Kdk9qLz/Sw
 0gDgYYdyB8RdVYksp1qph42nuqhr41IXibGoVYHqGQjEzwTHTJdYaLw9gkd7jHoD3FGMLHx1QZU
 elAui6wDfMb3MT+FTSqS6yc1weGEKYqOlkhmHvC8jk1apb9eJEL17zNyTcBCsnvsMrrUbyPtC9c
 oTWa3HwTkCAKxYQnlYE1wPYT7BCJdErRyI5A+/W8Ojcd88RlKwBf3ypKRHcpgwq5fmJ19FeRIih
 +zQkY7r01LISbf80KiW1LM/ebV82y9Nl8pP3cIisH7tWbFXDdenDRTgGLpCg+drqUiSWTHUu4y2
 RvSP9jQZqeU+zaFxjvL0IqSklE1t0uua1L+4iiz8Ro5am+7fiQqMYF22AiDyecV9fcH3qUg5SUZ
 6es4tAhaVcUIu79A==
X-Received: by 2002:a05:600c:4e55:b0:4b8:4af2:88b3 with SMTP id
 5b1f17b1804b1-4bc0ed3d200mr39428135e9.22.1796805716998; 
 Wed, 09 Dec 2026 00:41:56 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc11c83ca8sm18963635e9.1.2026.12.09.00.41.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 00:41:56 -0800 (PST)
X-Google-Original-From: "Ralf Lici (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 9 Dec 2026 08:41:54 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 4
X-Gerrit-Change-Id: Ic8c83132a4de64f27e6453ddb90ebcf137500db2
X-Gerrit-Change-Number: 1735
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1735?usp=email>
X-Gerrit-Commit: 5294923e51bc46c27b48a628db84a6bf020b4fad
In-Reply-To: <gerrit.1782545314000.Ic8c83132a4de64f27e6453ddb90ebcf137500db2@gerrit.openvpn.net>
References: <gerrit.1782545314000.Ic8c83132a4de64f27e6453ddb90ebcf137500db2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyNTQ1MzE0MDAwLkljOGM4MzEzMmE0ZGU2NGYyN2U2NDUzZGRiOTBlYmNmMTM3NTAwZGIyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <7ceebede3c21457171b37bdf16ba2e4b08a23410-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xbDFT-000000002re-3ai9
Subject: [Openvpn-devel] [M] Change in openvpn[master]: un: create and
 destroy Linux DCO devices with --mktun/--rmtun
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
 openvpn-devel@lists.sourceforge.net, gert@greenie.muc.de
Cc: "Ralf Lici \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============0093133730258640826=="
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0093133730258640826==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="mOWdl8US3BM="; charset=UTF-8

--mOWdl8US3BM=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Gert Doering=2E

Hello =
Arne Schwabe, Gert Doering, 

I'd like you to reexamine a change=2E Please =
visit

    https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1735?usp=3Demail

to =
look at the new patch set (#4)=2E


Change subject: un: create and destroy =
Linux DCO devices with --mktun/--rmtun
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E

un: create and destroy Linux DCO devices with --m=
ktun/--rmtun

When DCO is enabled on Linux for a TUN device, make --mktun c=
reate an
ovpn interface instead of falling back to a userspace TUN device,
=
setting its mode from --mode (MP for server mode, P2P otherwise)=2E Users
c=
an still request the old userspace TUN behavior with --disable-dco=2E

For =
--rmtun under SITNL, query net_iface_type first to make sure the
device we'=
re about to delete is either DCO or TUN/TAP=2E Then remove ovpn
interfaces =
via net_iface_del and let TUN/TAP devices fall through to the
existing TUNS=
ETIFF/TUNSETPERSIST(0) path so the kernel's EBUSY check
still protects inte=
rfaces currently opened by another process=2E

For --mktun without --disabl=
e-dco, print the mode in which the interface
will operate=2E This should ma=
ke it easier to notice that --mktun without
--mode server creates a p2p dev=
ice and refuses to use a config with
--mode server in it later=2E

Extract =
the userspace TUN/TAP persistence ioctls into a tun_set_persist
helper and =
document the Linux DCO behavior in the man page=2E

Change-Id: Ic8c83132a4d=
e64f27e6453ddb90ebcf137500db2
Signed-off-by: Ralf Lici <ralf@mandelbit=2Eco=
m>
---
M doc/man-sections/vpn-network-options=2Erst
M src/openvpn/init=2Ec
=
M src/openvpn/init=2Eh
M src/openvpn/tun=2Ec
M src/openvpn/tun=2Eh
5 files =
changed, 107 insertions(+), 37 deletions(-)


  git pull ssh://gerrit=2Eope=
nvpn=2Enet:29418/openvpn refs/changes/35/1735/4

diff --git a/doc/man-secti=
ons/vpn-network-options=2Erst b/doc/man-sections/vpn-network-options=2Erst
=
index f282982=2E=2Ef871df9 100644
--- a/doc/man-sections/vpn-network-option=
s=2Erst
+++ b/doc/man-sections/vpn-network-options=2Erst
@@ -642,5 +642,16 =
@@
   On some platforms such as Windows, TAP-Win32 tunnels are persistent b=
y
   default=2E
 
+  On Linux with DCO enabled and a TUN device, this creat=
es an ``ovpn`` DCO
+  interface instead of a userspace TUN device, using ``=
--mode server`` to
+  select multipoint (server) mode or point-to-point mod=
e otherwise=2E Use
+  ``--disable-dco`` to create a userspace TUN device in=
stead=2E
+
 --rmtun
   (Standalone) Remove a persistent tunnel=2E
+
+  On L=
inux, this removes both TUN/TAP and ``ovpn`` DCO interfaces=2E Note
+  that=
 unlike userspace TUN/TAP devices (which fail with ``EBUSY`` if
+  currentl=
y opened by another process), an ``ovpn`` DCO interface is
+  deleted immed=
iately even if it is currently in use by an active OpenVPN
+  instance=2E
d=
iff --git a/src/openvpn/init=2Ec b/src/openvpn/init=2Ec
index 49fcaf6=2E=2E=
af3958c 100644
--- a/src/openvpn/init=2Ec
+++ b/src/openvpn/init=2Ec
@@ -10=
46,7 +1046,7 @@
  * Persistent TUN/TAP device management mode?
  */
 bool
-=
do_persist_tuntap(struct options *options, openvpn_net_ctx_t *ctx)
+do_pers=
ist_tuntap(const struct options *options, openvpn_net_ctx_t *ctx)
 {
     i=
f (!options->persist_config)
     {
@@ -1062,28 +1062,10 @@
             "o=
ptions --mktun or --rmtun should only be used together with --dev");
     }=

 
-#if defined(ENABLE_DCO)
-    if (dco_enabled(options))
-    {
-        =
/* creating a DCO interface via --mktun is not supported as it does not
-  =
       * make much sense=2E Since DCO is enabled by default, people may run=
 into
-         * this without knowing, therefore this case should be prope=
rly handled=2E
-         *
-         * Disable DCO if --mktun was provided =
and print a message to let
-         * user know=2E
-         */
-        i=
f (dev_type_enum(options->dev, options->dev_type) =3D=3D DEV_TYPE_TUN)
-   =
     {
-            msg(M_WARN, "Note: --mktun does not support DCO=2E Crea=
ting TUN interface=2E");
-        }
-
-        options->disable_dco =3D tru=
e;
-    }
-#endif
-
 #ifdef ENABLE_FEATURE_TUN_PERSIST
     tuncfg(options-=
>dev, options->dev_type, options->dev_node, options->persist_mode,
-       =
    options->username, options->groupname, &options->tuntap_options, ctx);
=
+           dco_enabled(options), options->mode =3D=3D MODE_SERVER, options=
->username,
+           options->groupname, &options->tuntap_options, ctx);=

     if (options->persist_mode && options->lladdr)
     {
         set_lla=
ddr(ctx, options->dev, options->lladdr, NULL);
diff --git a/src/openvpn/ini=
t=2Eh b/src/openvpn/init=2Eh
index d028280=2E=2E8397fa9 100644
--- a/src/op=
envpn/init=2Eh
+++ b/src/openvpn/init=2Eh
@@ -51,7 +51,7 @@
 
 bool do_genk=
ey(const struct options *options);
 
-bool do_persist_tuntap(struct options=
 *options, openvpn_net_ctx_t *ctx);
+bool do_persist_tuntap(const struct op=
tions *options, openvpn_net_ctx_t *ctx);
 
 bool possibly_become_daemon(con=
st struct options *options);
 
diff --git a/src/openvpn/tun=2Ec b/src/openv=
pn/tun=2Ec
index 904f3b5=2E=2E1e731123 100644
--- a/src/openvpn/tun=2Ec
+++=
 b/src/openvpn/tun=2Ec
@@ -2222,19 +2222,10 @@
 
 #ifdef ENABLE_FEATURE_TUN=
_PERSIST
 
-void
-tuncfg(const char *dev, const char *dev_type, const char =
*dev_node, int persist_mode,
-       const char *username, const char *grou=
pname, const struct tuntap_options *options,
-       openvpn_net_ctx_t *ctx=
)
+static void
+tun_set_persist(struct tuntap *tt, const char *dev, int per=
sist_mode,
+                const char *username, const char *groupname)
 {=

-    struct tuntap *tt;
-
-    ALLOC_OBJ(tt, struct tuntap);
-    clear_tu=
ntap(tt);
-    tt->type =3D dev_type_enum(dev, dev_type);
-    tt->options =
=3D *options;
-
-    open_tun(dev, dev_type, dev_node, tt, ctx);
     if (i=
octl(tt->fd, TUNSETPERSIST, persist_mode) < 0)
     {
         msg(M_ERR, "=
Cannot ioctl TUNSETPERSIST(%d) %s", persist_mode, dev);
@@ -2265,10 +2256,9=
6 @@
             msg(M_ERR, "Cannot ioctl TUNSETGROUP(%s) %s", groupname, =
dev);
         }
     }
-    close_tun(tt, ctx);
     msg(M_INFO, "Persist =
state set to: %s", (persist_mode ? "ON" : "OFF"));
 }
 
+void
+tuncfg(const=
 char *dev, const char *dev_type, const char *dev_node, int persist_mode,
+=
       bool dco, bool server_mode, const char *username, const char *groupn=
ame,
+       const struct tuntap_options *options, openvpn_net_ctx_t *ctx)
=
+{
+#ifdef ENABLE_SITNL
+    if (!persist_mode)
+    {
+        char iftype=
[IFACE_TYPE_LEN_MAX];
+
+        /* match against IFLA_INFO_KIND ("tun" wor=
ks for TAP too) to avoid
+         * deleting other completely unrelated vi=
rtual devices
+         */
+        int ret =3D net_iface_type(ctx, dev, if=
type);
+        if (ret < 0)
+        {
+            msg(M_FATAL, "Cannot r=
emove device %s: %s (%d)", dev, strerror(-ret), ret);
+        }
+        /=
* an ovpn device is deleted here */
+        if (strcmp(iftype, "ovpn") =3D=
=3D 0)
+        {
+            /* there's no way to determine whether the D=
CO iface is in use */
+            ret =3D net_iface_del(ctx, dev);
+      =
      if (ret < 0)
+            {
+                msg(M_FATAL, "Cannot rem=
ove DCO device %s: %s (%d)", dev, strerror(-ret), ret);
+            }
+   =
         msg(M_INFO, "Deleted DCO device %s", dev);
+            return;
+ =
       }
+        if (strcmp(iftype, "tun") !=3D 0)
+        {
+           =
 msg(M_FATAL, "Refusing to remove %s: not a tun/tap or DCO device (type: %s=
)", dev,
+                iftype[0] ? iftype : "unknown");
+        }
+    =
    /* TUN/TAP: don't use net_iface_del, it would remove the device even
+ =
        * while another process has it open=2E Fall through to the TUNSETIF=
F +
+         * TUNSETPERSIST(0) path instead, where the kernel refuses wit=
h EBUSY=2E
+         */
+    }
+#endif
+
+    struct tuntap *tt;
+
+    ALL=
OC_OBJ(tt, struct tuntap);
+    clear_tuntap(tt);
+    tt->type =3D dev_typ=
e_enum(dev, dev_type);
+    tt->options =3D *options;
+    tt->persistent_i=
f =3D persist_mode;
+
+#if defined(ENABLE_DCO)
+    if (persist_mode && dco=
 && tt->type =3D=3D DEV_TYPE_TUN)
+    {
+        /* dco_available autoload=
s the kernel module=2E Use D_DCO_DEBUG
+         * because it could print "=
disabling data channel offload" which is
+         * misleading if you imme=
diately fatal=2E
+         */
+        if (!dco_available(D_DCO_DEBUG))
+  =
      {
+            msg(M_FATAL, "Cannot create DCO device: ovpn kernel su=
pport unavailable=2E "
+                         "Install ovpn or use --dis=
able-dco to create a TUN device=2E");
+        }
+
+        tt->backend_dri=
ver =3D DRIVER_DCO;
+        tt->dco=2Eifmode =3D server_mode ? OVPN_MODE_M=
P : OVPN_MODE_P2P;
+    }
+#else  /* if defined(ENABLE_DCO) */
+    ASSERT(=
!dco);
+#endif /* defined(ENABLE_DCO) */
+
+    open_tun(dev, dev_type, dev=
_node, tt, ctx);
+
+    if (tun_dco_enabled(tt))
+    {
+        msg(M_INFO=
, "DCO device %s mode: %s", tt->actual_name, server_mode ? "server" : "p2p"=
);
+    }
+    else
+    {
+        /* preserve the kernel EBUSY check when=
 another process still has the
+         * TUN/TAP device open
+         */=

+        tun_set_persist(tt, dev, persist_mode, username, groupname);
+   =
 }
+
+    close_tun(tt, ctx);
+}
+
 #endif /* ENABLE_FEATURE_TUN_PERSIST */=

 
 void
diff --git a/src/openvpn/tun=2Eh b/src/openvpn/tun=2Eh
index d8680=
c6=2E=2Ec87c7e7 100644
--- a/src/openvpn/tun=2Eh
+++ b/src/openvpn/tun=2Eh
=
@@ -278,8 +278,8 @@
 
 #ifdef ENABLE_FEATURE_TUN_PERSIST
 void tuncfg(const=
 char *dev, const char *dev_type, const char *dev_node, int persist_mode,
-=
            const char *username, const char *groupname, const struct tunta=
p_options *options,
-            openvpn_net_ctx_t *ctx);
+            bool=
 dco, bool server_mode, const char *username, const char *groupname,
+     =
       const struct tuntap_options *options, openvpn_net_ctx_t *ctx);
 #end=
if
 
 const char *guess_tuntap_dev(const char *dev, const char *dev_type, c=
onst char *dev_node,

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/o=
penvpn/+/1735?usp=3Demail
To unsubscribe, or for help writing mail filters,=
 visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageT=
ype: newpatchset
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Chang=
e-Id: Ic8c83132a4de64f27e6453ddb90ebcf137500db2
Gerrit-Change-Number: 1735
=
Gerrit-PatchSet: 4
Gerrit-Owner: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-Re=
viewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doe=
ring <gert@greenie=2Emuc=2Ede>
Gerrit-CC: openvpn-devel <openvpn-devel@list=
s=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=
=2Eorg>
Gerrit-Attention: Gert Doering <gert@greenie=2Emuc=2Ede>

--mOWdl8US3BM=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Gert Doering=2E </p>
<p>Ralf Lici <stro=
ng>uploaded patch set #4</strong> to this change=2E</p><p><a href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/1735?usp=3Demail">View Change</a></p><=
pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-space=
: pre-wrap;">un: create and destroy Linux DCO devices with --mktun/--rmtun<=
br><br>When DCO is enabled on Linux for a TUN device, make --mktun create a=
n<br>ovpn interface instead of falling back to a userspace TUN device,<br>s=
etting its mode from --mode (MP for server mode, P2P otherwise)=2E Users<br=
>can still request the old userspace TUN behavior with --disable-dco=2E<br>=
<br>For --rmtun under SITNL, query net_iface_type first to make sure the<br=
>device we&#39;re about to delete is either DCO or TUN/TAP=2E Then remove o=
vpn<br>interfaces via net_iface_del and let TUN/TAP devices fall through to=
 the<br>existing TUNSETIFF/TUNSETPERSIST(0) path so the kernel&#39;s EBUSY =
check<br>still protects interfaces currently opened by another process=2E<b=
r><br>For --mktun without --disable-dco, print the mode in which the interf=
ace<br>will operate=2E This should make it easier to notice that --mktun wi=
thout<br>--mode server creates a p2p device and refuses to use a config wit=
h<br>--mode server in it later=2E<br><br>Extract the userspace TUN/TAP pers=
istence ioctls into a tun_set_persist<br>helper and document the Linux DCO =
behavior in the man page=2E<br><br>Change-Id: Ic8c83132a4de64f27e6453ddb90e=
bcf137500db2<br>Signed-off-by: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt;<br>--=
-<br>M doc/man-sections/vpn-network-options=2Erst<br>M src/openvpn/init=2Ec=
<br>M src/openvpn/init=2Eh<br>M src/openvpn/tun=2Ec<br>M src/openvpn/tun=2E=
h<br>5 files changed, 107 insertions(+), 37 deletions(-)<br><br></pre><pre =
class=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pr=
e-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/3=
5/1735/4</pre><pre style=3D"font-family: monospace,monospace; white-space: =
pre-wrap;"><span>diff --git a/doc/man-sections/vpn-network-options=2Erst b/=
doc/man-sections/vpn-network-options=2Erst</span><br><span>index f282982=2E=
=2Ef871df9 100644</span><br><span>--- a/doc/man-sections/vpn-network-option=
s=2Erst</span><br><span>+++ b/doc/man-sections/vpn-network-options=2Erst</s=
pan><br><span>@@ -642,5 +642,16 @@</span><br><span>   On some platforms suc=
h as Windows, TAP-Win32 tunnels are persistent by</span><br><span>   defaul=
t=2E</span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+  On Linux with DCO enabled and a TUN device, this creates an ``ovpn`` D=
CO</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  interface inste=
ad of a userspace TUN device, using ``--mode server`` to</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+  select multipoint (server) mode or p=
oint-to-point mode otherwise=2E Use</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+  ``--disable-dco`` to create a userspace TUN device instea=
d=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><spa=
n> --rmtun</span><br><span>   (Standalone) Remove a persistent tunnel=2E</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+  On Linux, this removes both TUN/TAP and=
 ``ovpn`` DCO interfaces=2E Note</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+  that unlike userspace TUN/TAP devices (which fail with ``EBU=
SY`` if</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  currently =
opened by another process), an ``ovpn`` DCO interface is</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+  deleted immediately even if it is cu=
rrently in use by an active OpenVPN</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+  instance=2E</span><br><span>diff --git a/src/openvpn/init=
=2Ec b/src/openvpn/init=2Ec</span><br><span>index 49fcaf6=2E=2Eaf3958c 1006=
44</span><br><span>--- a/src/openvpn/init=2Ec</span><br><span>+++ b/src/ope=
nvpn/init=2Ec</span><br><span>@@ -1046,7 +1046,7 @@</span><br><span>  * Per=
sistent TUN/TAP device management mode?</span><br><span>  */</span><br><spa=
n> bool</span><br><span style=3D"color: hsl(0, 100%, 40%);">-do_persist_tun=
tap(struct options *options, openvpn_net_ctx_t *ctx)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+do_persist_tuntap(const struct options *o=
ptions, openvpn_net_ctx_t *ctx)</span><br><span> {</span><br><span>     if =
(!options-&gt;persist_config)</span><br><span>     {</span><br><span>@@ -10=
62,28 +1062,10 @@</span><br><span>             &quot;options --mktun or --r=
mtun should only be used together with --dev&quot;);</span><br><span>     }=
</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-#if=
 defined(ENABLE_DCO)</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
   if (dco_enabled(options))</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-    {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        /=
* creating a DCO interface via --mktun is not supported as it does not</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-         * make much sense=
=2E Since DCO is enabled by default, people may run into</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-         * this without knowing, therefo=
re this case should be properly handled=2E</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-         *</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-         * Disable DCO if --mktun was provided and print a messag=
e to let</span><br><span style=3D"color: hsl(0, 100%, 40%);">-         * us=
er know=2E</span><br><span style=3D"color: hsl(0, 100%, 40%);">-         */=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        if (dev_type_=
enum(options-&gt;dev, options-&gt;dev_type) =3D=3D DEV_TYPE_TUN)</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-        {</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-            msg(M_WARN, &quot;Note: --mktun=
 does not support DCO=2E Creating TUN interface=2E&quot;);</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-        }</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-        options-&gt;disable_dco =3D true;</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-    }</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-#endif</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span>=
<br><span> #ifdef ENABLE_FEATURE_TUN_PERSIST</span><br><span>     tuncfg(op=
tions-&gt;dev, options-&gt;dev_type, options-&gt;dev_node, options-&gt;pers=
ist_mode,</span><br><span style=3D"color: hsl(0, 100%, 40%);">-           o=
ptions-&gt;username, options-&gt;groupname, &amp;options-&gt;tuntap_options=
, ctx);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+           d=
co_enabled(options), options-&gt;mode =3D=3D MODE_SERVER, options-&gt;usern=
ame,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+           opti=
ons-&gt;groupname, &amp;options-&gt;tuntap_options, ctx);</span><br><span> =
    if (options-&gt;persist_mode &amp;&amp; options-&gt;lladdr)</span><br><=
span>     {</span><br><span>         set_lladdr(ctx, options-&gt;dev, optio=
ns-&gt;lladdr, NULL);</span><br><span>diff --git a/src/openvpn/init=2Eh b/s=
rc/openvpn/init=2Eh</span><br><span>index d028280=2E=2E8397fa9 100644</span=
><br><span>--- a/src/openvpn/init=2Eh</span><br><span>+++ b/src/openvpn/ini=
t=2Eh</span><br><span>@@ -51,7 +51,7 @@</span><br><span> </span><br><span> =
bool do_genkey(const struct options *options);</span><br><span> </span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-bool do_persist_tuntap(struct op=
tions *options, openvpn_net_ctx_t *ctx);</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+bool do_persist_tuntap(const struct options *options, =
openvpn_net_ctx_t *ctx);</span><br><span> </span><br><span> bool possibly_b=
ecome_daemon(const struct options *options);</span><br><span> </span><br><s=
pan>diff --git a/src/openvpn/tun=2Ec b/src/openvpn/tun=2Ec</span><br><span>=
index 904f3b5=2E=2E1e731123 100644</span><br><span>--- a/src/openvpn/tun=2E=
c</span><br><span>+++ b/src/openvpn/tun=2Ec</span><br><span>@@ -2222,19 +22=
22,10 @@</span><br><span> </span><br><span> #ifdef ENABLE_FEATURE_TUN_PERSI=
ST</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-v=
oid</span><br><span style=3D"color: hsl(0, 100%, 40%);">-tuncfg(const char =
*dev, const char *dev_type, const char *dev_node, int persist_mode,</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-       const char *username, =
const char *groupname, const struct tuntap_options *options,</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-       openvpn_net_ctx_t *ctx)</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+static void</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+tun_set_persist(struct tuntap *tt=
, const char *dev, int persist_mode,</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+                const char *username, const char *groupnam=
e)</span><br><span> {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
    struct tuntap *tt;</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    ALLOC_OBJ(tt, st=
ruct tuntap);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    clea=
r_tuntap(tt);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    tt-&=
gt;type =3D dev_type_enum(dev, dev_type);</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-    tt-&gt;options =3D *options;</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-    open_tun(dev, dev_type, dev_node, tt, ctx);</span><br><span>=
     if (ioctl(tt-&gt;fd, TUNSETPERSIST, persist_mode) &lt; 0)</span><br><s=
pan>     {</span><br><span>         msg(M_ERR, &quot;Cannot ioctl TUNSETPER=
SIST(%d) %s&quot;, persist_mode, dev);</span><br><span>@@ -2265,10 +2256,96=
 @@</span><br><span>             msg(M_ERR, &quot;Cannot ioctl TUNSETGROUP(=
%s) %s&quot;, groupname, dev);</span><br><span>         }</span><br><span> =
    }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    close_tun(tt=
, ctx);</span><br><span>     msg(M_INFO, &quot;Persist state set to: %s&quo=
t;, (persist_mode ? &quot;ON&quot; : &quot;OFF&quot;));</span><br><span> }<=
/span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+vo=
id</span><br><span style=3D"color: hsl(120, 100%, 40%);">+tuncfg(const char=
 *dev, const char *dev_type, const char *dev_node, int persist_mode,</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+       bool dco, bool serv=
er_mode, const char *username, const char *groupname,</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+       const struct tuntap_options *optio=
ns, openvpn_net_ctx_t *ctx)</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#ifdef ENA=
BLE_SITNL</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (!p=
ersist_mode)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        char iftype[I=
FACE_TYPE_LEN_MAX];</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        /* match ag=
ainst IFLA_INFO_KIND (&quot;tun&quot; works for TAP too) to avoid</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+         * deleting other com=
pletely unrelated virtual devices</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+         */</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        int ret =3D net_iface_type(ctx, dev, iftype);</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        if (ret &lt; 0)</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            msg(M_FATAL, &quot;Cannot rem=
ove device %s: %s (%d)&quot;, dev, strerror(-ret), ret);</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        /* an ovpn device is deleted here */</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (strcmp(ifty=
pe, &quot;ovpn&quot;) =3D=3D 0)</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+            /* there&#39;s no way to determine whether the DCO iface is i=
n use */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+           =
 ret =3D net_iface_del(ctx, dev);</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+            if (ret &lt; 0)</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+            {</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+                msg(M_FATAL, &quot;Cannot remove DCO device=
 %s: %s (%d)&quot;, dev, strerror(-ret), ret);</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+            }</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+            msg(M_INFO, &quot;Deleted DCO device %s&qu=
ot;, dev);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         =
   return;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (strcmp(=
iftype, &quot;tun&quot;) !=3D 0)</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+            msg(M_FATAL, &quot;Refusing to remove %s: not a tun/tap or D=
CO device (type: %s)&quot;, dev,</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+                iftype[0] ? iftype : &quot;unknown&quot;);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        /* TUN/TAP: don&#39;t use=
 net_iface_del, it would remove the device even</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+         * while another process has it open=2E=
 Fall through to the TUNSETIFF +</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+         * TUNSETPERSIST(0) path instead, where the kernel ref=
uses with EBUSY=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
        */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    struct tuntap *tt;</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    ALLOC_OBJ(tt, struct tuntap);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    clear_tuntap(tt);</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    tt-&gt;type =3D dev_type_enum(dev, dev_type);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    tt-&gt;options =3D *o=
ptions;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    tt-&gt;p=
ersistent_if =3D persist_mode;</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#if defi=
ned(ENABLE_DCO)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
if (persist_mode &amp;&amp; dco &amp;&amp; tt-&gt;type =3D=3D DEV_TYPE_TUN)=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        /* dco_available autoload=
s the kernel module=2E Use D_DCO_DEBUG</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+         * because it could print &quot;disabling data c=
hannel offload&quot; which is</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+         * misleading if you immediately fatal=2E</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+         */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        if (!dco_available(D_DCO_DEBUG))<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+            msg(M_FATAL, &quot=
;Cannot create DCO device: ovpn kernel support unavailable=2E &quot;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+                         &=
quot;Install ovpn or use --disable-dco to create a TUN device=2E&quot;);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        tt-&gt;backend_driver =3D DRIVER_DCO;</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        tt-&gt;dco=2Eifmo=
de =3D server_mode ? OVPN_MODE_MP : OVPN_MODE_P2P;</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+#else  /* if defined(ENABLE_DCO) */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    ASSERT(!dco);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+#endif /* defined(ENABLE_DCO) */</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    open_tun(dev, dev_type, dev_node, tt, ctx);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    if (tun_dco_enabled(tt))</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        msg(M_INFO, &quot;DCO device %s m=
ode: %s&quot;, tt-&gt;actual_name, server_mode ? &quot;server&quot; : &quot=
;p2p&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    else</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        /* preserve the kernel EBUSY check whe=
n another process still has the</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+         * TUN/TAP device open</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+         */</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        tun_set_persist(tt, dev, persist_mode, username, gro=
upname);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    close_tun(tt, ctx);</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+</span><br><span> #endif /* ENABLE_FEATURE_TUN_PERSIST */<=
/span><br><span> </span><br><span> void</span><br><span>diff --git a/src/op=
envpn/tun=2Eh b/src/openvpn/tun=2Eh</span><br><span>index d8680c6=2E=2Ec87c=
7e7 100644</span><br><span>--- a/src/openvpn/tun=2Eh</span><br><span>+++ b/=
src/openvpn/tun=2Eh</span><br><span>@@ -278,8 +278,8 @@</span><br><span> </=
span><br><span> #ifdef ENABLE_FEATURE_TUN_PERSIST</span><br><span> void tun=
cfg(const char *dev, const char *dev_type, const char *dev_node, int persis=
t_mode,</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            co=
nst char *username, const char *groupname, const struct tuntap_options *opt=
ions,</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            open=
vpn_net_ctx_t *ctx);</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+            bool dco, bool server_mode, const char *username, const char *=
groupname,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         =
   const struct tuntap_options *options, openvpn_net_ctx_t *ctx);</span><br=
><span> #endif</span><br><span> </span><br><span> const char *guess_tuntap_=
dev(const char *dev, const char *dev_type, const char *dev_node,</span><br>=
</pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn=
/+/1735?usp=3Demail">change 1735</a>=2E To unsubscribe, or for help writing=
 mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=
=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg=
/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=
=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/1735?usp=3Demail"/><meta itemprop=3D"name" content=3D"Vi=
ew Change"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: =
newpatchset </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </d=
iv>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D=
"display:none"> Gerrit-Change-Id: Ic8c83132a4de64f27e6453ddb90ebcf137500db2=
 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 1735 </div>
<div=
 style=3D"display:none"> Gerrit-PatchSet: 4 </div>
<div style=3D"display:no=
ne"> Gerrit-Owner: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Gert Doerin=
g &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerri=
t-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
=
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvp=
n@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: G=
ert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>

</body></html>
--mOWdl8US3BM=--


--===============0093133730258640826==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0093133730258640826==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0093133730258640826==--

