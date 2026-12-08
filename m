Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CD78606A32D
	for <openvpn-devel@archiver.kernel.org>; Tue,  8 Dec 2026 20:56:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=QLu2hT4F;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=FtWobx0Y;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=VIXfy6nj;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=J7zHUDIH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EfIZGRmE8UoQ5rhRgmUbEV5Ad+uPILX8LJx6g1eNuXc=; b=QLu2hT4FArCQyyZ+7dPi66zkm7
	PRQeOTnGaTY57Qc3tLg25vYLXNuyU4Cz6bvjKOGWNGbE+HHD8Ys6qe0PeSiSurBIGybMv2A1WkpHs
	+zb9NLpPI7mJlONhFG5zt/7hcf0ihGxZVmKkwk8OYEjznJIQEPZDxnU2SkWLl+wUIevU=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xb2ET-000000007W2-3NRg;
	Tue, 08 Dec 2026 20:56:17 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xb2ES-000000007Vv-36Ze
 for openvpn-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 20:56:16 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=2GDEcbMhyp+hpPjxLJv+38CZKGWZrsz4kGwc3sS4mw8=; b=FtWobx0Yak0V27DoqaIRstnEVN
 xGsvdQkDdlAc77mCNBUQ1lkrZgXdR18GttghKizrp6nWrRdPWfmLxieSJ3U6YpvprO73uleAFFnzJ
 5c3YbeaFA+/pRuV8BkRleJxt61jLvzo90mt8i2NEeAMdnoKScYy6gaR9k2TUcm/xgVfo=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=2GDEcbMhyp+hpPjxLJv+38CZKGWZrsz4kGwc3sS4mw8=; b=VIXfy6njGLxybJ9h7MbeP5XDeI
 lEio0enIS5M9/8kW24209QPxURX1SgkzMK1QcJh66HsXfjeXhmgrolKejr8M3A5irtV7wxdXIf4dU
 YH9vhtecUZmbPcVnCwVNS9xJHz3Q5QSc8He95K27g1fN45OseZP3c3yFi4O22CC2Ay5M=;
Received: from mail-wm1-f54.google.com ([209.85.128.54])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xb2ER-000000003z6-0V59 for openvpn-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 20:56:16 +0000
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4b467581b98so147515e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 08 Dec 2026 12:56:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796763368; x=1797368168; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=2GDEcbMhyp+hpPjxLJv+38CZKGWZrsz4kGwc3sS4mw8=;
 b=J7zHUDIHRS6RGaj5eLv0wg9wa7b6nw0jlx23wy1YkNy5oPEKRR7cJ7aph2FYD5ryev
 yo7m0A1fDWU9tceo77kJAf+FqUhArkuoM3VV4PgGm7Zn/srzzEwfrDuJIN8ST+B9oRK0
 3tHvdSESxp4his1kqj0tyVBice6t8UzBoi/KF0RYywvyWGhSoxT2p9sxD5O4l1pN3bYn
 7dmAfSiv8FDNQLviL/W5GkK90XRLW9n3Pavp6eW4xRStNRtTmdHmB8cxFJbMpXlCBImb
 z2rDhEZX59beQ8TZotfuPL8EhVo4vVzaSrC5u8asT2OSibDnkPyRpx8XDZDy2Jy9UDa6
 kCTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796763368; x=1797368168;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=2GDEcbMhyp+hpPjxLJv+38CZKGWZrsz4kGwc3sS4mw8=;
 b=FCSVmFbYHjEzzuHlzcJ3w/lcPhYPbKEKh5s9pmQejLVR3RX/1NQoVUZ7ExWe6QlYFH
 xE3oU2a5o/AwhhkvgSPtAY0I/XWz4pHfso5BkcUWJ8OlrAp/G6uPuM+1zYZQLSPRvTKk
 LGlY+/83cWBvRM4MreimfD3QlAxdcg2wJyYH6nlREfXEgTPie3gdswZhzSOrQKThQBDx
 7/GKkMQ5lS2Nr1qrBz8H3zOuuRWr+tzEGQlqTL7Bk9RhI2cMd2A9oF5eRSsmZoEFavZ/
 iIqCaoNrT1GlB8IX/VkgpST5AQq6Jf9Xaa6mwzhoKBOezuIuxQ8RzmY5R3sjRRy4cpt5
 s8YQ==
X-Gm-Message-State: APuU4Z+TNkeph33Qbqw3paX2AC++l4yVyM+V5hRZOuzQgvG36YCmIY4j
 I45b7Sm18qiRozNhwhLJSeWm6Qo8nSePOkbgzNIvPUwNIETy++d/0/1okrSzca/i/r2zyij1nDw
 /lP3mR/Nsj96eAREKp6H21IAtghXRuVQjwOZ3k2clababmhxBBhMfpsWapaY/zoXZ/dPAJp6Uqj
 /sqlcMNQ==
X-Gm-Gg: AZFdTZfMYqsgO4APa52j6Z6b2vzrWnGqMHbtJ9Rl3gVQ1Pv3Tonz8YQNhAdQSNyRlsz
 NBbSWopxyrG2iQuN9q+O6PcX80C5dwGvizEukZV2zNrgVB6Xy1EDSSkB36Q6R8/Dkmic4kHcyp/
 R5D9r0M9tzEXBfQxC/bNtP84RTd/BnXuoYAsFGRivpCvnt20G8cbRBjF+4Yzvwm4IqtgG0o5gQ3
 t7OQdifICYLL0FJreycpb7jHwCSj+sJLhaj49r+jhRoOvyv32MQPTQLHkQhSAeE+V+Aqpkf5eaL
 KbVykeKp0t7d6LNR0/tpjWX0D/1vIHm1JNUf9p/TspyLWYVgj7Lkg6Uc04x98WVY+IZmDperUIy
 bhDpHImIpacUxLZK2RU6SukJp1LzJ1cVi9vVr/iQ/ZF9kHViix6Sl4IDTS8r2+u/pMW+ebfQ1YA
 xAxcQfer8kkoV7syb3YlaGZTmyliZBL94GHXSQoPp0RWZtG4SM9cW1bao8/gGsc8dYj1b2MEiyv
 e7v/LRY10zqC+ukZYtVHTQ6ytN6N4pFVMwoFJMC3NWcCKKkt4hM4zMqHeBK6CqriXvAuqQy+ztu
 55E6/ULzXlHzZtGEboXaQ+5HfX9YFMeiWcj75mCHVH27orJJeaTYMtIWiad2tvsCTYf/+aDdxwX
 40gXNXbcNbLZWTLdUCrfVfJ6pSORA/4Njf1PQ8yL5oxHLG7ioQcJHTilwai05Fq1sWx5uNXeZJo
 umLSbQhdc8IYoCfD2ORIm7TnOFomLIao4nf8w=
X-Received: by 2002:a05:600c:3e0c:b0:4bb:6c71:b268 with SMTP id
 5b1f17b1804b1-4bc0ed12484mr12433145e9.6.1796763368287; 
 Tue, 08 Dec 2026 12:56:08 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc0ecb97a8sm10027555e9.12.2026.12.08.12.56.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 12:56:06 -0800 (PST)
X-Google-Original-From: "Ralf Lici (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 8 Dec 2026 20:55:57 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: Ic8c83132a4de64f27e6453ddb90ebcf137500db2
X-Gerrit-Change-Number: 1735
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1735?usp=email>
X-Gerrit-Commit: c49b4985d3b951e79ede05f81314b6c9c51d2371
In-Reply-To: <gerrit.1782545314000.Ic8c83132a4de64f27e6453ddb90ebcf137500db2@gerrit.openvpn.net>
References: <gerrit.1782545314000.Ic8c83132a4de64f27e6453ddb90ebcf137500db2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyNTQ1MzE0MDAwLkljOGM4MzEzMmE0ZGU2NGYyN2U2NDUzZGRiOTBlYmNmMTM3NTAwZGIyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <aae65420e6476aaa970e2a8a62342b8d05f6d419-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xb2ER-000000003z6-0V59
Subject: [Openvpn-devel] [M] Change in openvpn[master]: tun: create and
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
Content-Type: multipart/mixed; boundary="===============8622989535265105689=="
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8622989535265105689==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="ZYzY753MgMU="; charset=UTF-8

--ZYzY753MgMU=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Gert Doering, Ralf Lici=
=2E

Hello Arne Schwabe, Gert Doering, 

I'd like you to reexamine a change=
=2E Please visit

    https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1735?usp=
=3Demail

to look at the new patch set (#3)=2E

The following approvals got=
 outdated and were removed:
Code-Review-1 by Gert Doering


Change subject:=
 tun: create and destroy Linux DCO devices with --mktun/--rmtun
=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

tun: create and destro=
y Linux DCO devices with --mktun/--rmtun

When DCO is enabled on Linux for =
a TUN device, make --mktun create an
ovpn interface instead of falling back=
 to a userspace TUN device,
setting its mode from --mode (MP for server mod=
e, P2P otherwise)=2E Users
can still request the old userspace TUN behavior=
 with --disable-dco=2E

Unify --rmtun to delete TUN, TAP, and DCO interface=
s through
net_iface_del instead of ioctl(TUNSETPERSIST, 0)=2E Under SITNL, =
check
net_iface_type beforehand to refuse removing unrelated devices=2E Ext=
ract
the remaining userspace TUN/TAP persistence ioctls into a
tun_set_pers=
ist helper=2E

Change-Id: Ic8c83132a4de64f27e6453ddb90ebcf137500db2
Signed-=
off-by: Ralf Lici <ralf@mandelbit=2Ecom>
---
M src/openvpn/init=2Ec
M src/o=
penvpn/init=2Eh
M src/openvpn/tun=2Ec
M src/openvpn/tun=2Eh
4 files changed=
, 81 insertions(+), 39 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2En=
et:29418/openvpn refs/changes/35/1735/3

diff --git a/src/openvpn/init=2Ec =
b/src/openvpn/init=2Ec
index 49fcaf6=2E=2Eaf3958c 100644
--- a/src/openvpn/=
init=2Ec
+++ b/src/openvpn/init=2Ec
@@ -1046,7 +1046,7 @@
  * Persistent TU=
N/TAP device management mode?
  */
 bool
-do_persist_tuntap(struct options =
*options, openvpn_net_ctx_t *ctx)
+do_persist_tuntap(const struct options *=
options, openvpn_net_ctx_t *ctx)
 {
     if (!options->persist_config)
    =
 {
@@ -1062,28 +1062,10 @@
             "options --mktun or --rmtun should =
only be used together with --dev");
     }
 
-#if defined(ENABLE_DCO)
-    =
if (dco_enabled(options))
-    {
-        /* creating a DCO interface via -=
-mktun is not supported as it does not
-         * make much sense=2E Since=
 DCO is enabled by default, people may run into
-         * this without kn=
owing, therefore this case should be properly handled=2E
-         *
-     =
    * Disable DCO if --mktun was provided and print a message to let
-     =
    * user know=2E
-         */
-        if (dev_type_enum(options->dev, op=
tions->dev_type) =3D=3D DEV_TYPE_TUN)
-        {
-            msg(M_WARN, "=
Note: --mktun does not support DCO=2E Creating TUN interface=2E");
-       =
 }
-
-        options->disable_dco =3D true;
-    }
-#endif
-
 #ifdef ENABL=
E_FEATURE_TUN_PERSIST
     tuncfg(options->dev, options->dev_type, options-=
>dev_node, options->persist_mode,
-           options->username, options->g=
roupname, &options->tuntap_options, ctx);
+           dco_enabled(options),=
 options->mode =3D=3D MODE_SERVER, options->username,
+           options->=
groupname, &options->tuntap_options, ctx);
     if (options->persist_mode &=
& options->lladdr)
     {
         set_lladdr(ctx, options->dev, options->l=
laddr, NULL);
diff --git a/src/openvpn/init=2Eh b/src/openvpn/init=2Eh
inde=
x d028280=2E=2E8397fa9 100644
--- a/src/openvpn/init=2Eh
+++ b/src/openvpn/=
init=2Eh
@@ -51,7 +51,7 @@
 
 bool do_genkey(const struct options *options)=
;
 
-bool do_persist_tuntap(struct options *options, openvpn_net_ctx_t *ctx=
);
+bool do_persist_tuntap(const struct options *options, openvpn_net_ctx_t=
 *ctx);
 
 bool possibly_become_daemon(const struct options *options);
 
di=
ff --git a/src/openvpn/tun=2Ec b/src/openvpn/tun=2Ec
index 904f3b5=2E=2E23b=
4366 100644
--- a/src/openvpn/tun=2Ec
+++ b/src/openvpn/tun=2Ec
@@ -2222,22=
 +2222,12 @@
 
 #ifdef ENABLE_FEATURE_TUN_PERSIST
 
-void
-tuncfg(const cha=
r *dev, const char *dev_type, const char *dev_node, int persist_mode,
-    =
   const char *username, const char *groupname, const struct tuntap_options=
 *options,
-       openvpn_net_ctx_t *ctx)
+static void
+tun_set_persist(st=
ruct tuntap *tt, const char *dev, const char *username, const char *groupna=
me)
 {
-    struct tuntap *tt;
-
-    ALLOC_OBJ(tt, struct tuntap);
-    cl=
ear_tuntap(tt);
-    tt->type =3D dev_type_enum(dev, dev_type);
-    tt->op=
tions =3D *options;
-
-    open_tun(dev, dev_type, dev_node, tt, ctx);
-   =
 if (ioctl(tt->fd, TUNSETPERSIST, persist_mode) < 0)
+    if (ioctl(tt->fd,=
 TUNSETPERSIST, 1) < 0)
     {
-        msg(M_ERR, "Cannot ioctl TUNSETPERS=
IST(%d) %s", persist_mode, dev);
+        msg(M_ERR, "Cannot ioctl TUNSETPE=
RSIST(1) %s", dev);
     }
     if (username !=3D NULL)
     {
@@ -2265,8 +=
2255,78 @@
             msg(M_ERR, "Cannot ioctl TUNSETGROUP(%s) %s", group=
name, dev);
         }
     }
+    msg(M_INFO, "Persist state set to: ON");=

+}
+
+void
+tuncfg(const char *dev, const char *dev_type, const char *dev_=
node, int persist_mode,
+       bool dco, bool server_mode, const char *use=
rname, const char *groupname,
+       const struct tuntap_options *options,=
 openvpn_net_ctx_t *ctx)
+{
+    if (!persist_mode)
+    {
+        int ret=
;
+#ifdef ENABLE_SITNL
+        char iftype[IFACE_TYPE_LEN_MAX];
+        r=
et =3D net_iface_type(ctx, dev, iftype);
+        if (ret < 0)
+        {
+=
            msg(M_FATAL, "Cannot remove device %s: %s (%d)", dev, strerror(=
-ret), ret);
+        }
+        /* match against IFLA_INFO_KIND ("tun" wor=
ks for TAP too) so we don't
+         * risk deleting unrelated virtual dev=
ices
+         */
+        if (strcmp(iftype, "tun") !=3D 0 && strcmp(iftyp=
e, "ovpn") !=3D 0)
+        {
+            msg(M_FATAL, "Refusing to remove=
 %s: not a tun/tap or DCO device (type: %s)", dev,
+                iftype[=
0] ? iftype : "unknown");
+        }
+#endif
+        ret =3D net_iface_del=
(ctx, dev);
+        if (ret < 0)
+        {
+            msg(M_FATAL, "Can=
not remove device %s: %s (%d)", dev, strerror(-ret), ret);
+        }
+    =
    msg(M_INFO, "Deleted device %s", dev);
+        return;
+    }
+
+    s=
truct tuntap *tt;
+
+    ALLOC_OBJ(tt, struct tuntap);
+    clear_tuntap(tt=
);
+    tt->type =3D dev_type_enum(dev, dev_type);
+    tt->options =3D *op=
tions;
+    tt->persistent_if =3D true;
+
+#if defined(ENABLE_DCO)
+    if =
(dco && tt->type =3D=3D DEV_TYPE_TUN)
+    {
+        /* dco_available auto=
loads the kernel module=2E Use D_DCO_DEBUG
+         * because it could pri=
nt "disabling data channel offload" which is
+         * misleading if you =
immediately fatal=2E
+         */
+        if (!dco_available(D_DCO_DEBUG))=

+        {
+            msg(M_FATAL, "Cannot create DCO device: ovpn kerne=
l support unavailable=2E "
+                         "Install ovpn or use -=
-disable-dco to create a TUN device=2E");
+        }
+
+        tt->backend=
_driver =3D DRIVER_DCO;
+        tt->dco=2Eifmode =3D server_mode ? OVPN_MO=
DE_MP : OVPN_MODE_P2P;
+    }
+#else  /* if defined(ENABLE_DCO) */
+    ASS=
ERT(!dco);
+#endif /* defined(ENABLE_DCO) */
+
+    open_tun(dev, dev_type,=
 dev_node, tt, ctx);
+
+    if (!tun_dco_enabled(tt))
+    {
+        tun_s=
et_persist(tt, dev, username, groupname);
+    }
+
     close_tun(tt, ctx);=

-    msg(M_INFO, "Persist state set to: %s", (persist_mode ? "ON" : "OFF")=
);
 }
 
 #endif /* ENABLE_FEATURE_TUN_PERSIST */
diff --git a/src/openvpn/t=
un=2Eh b/src/openvpn/tun=2Eh
index d8680c6=2E=2Ec87c7e7 100644
--- a/src/op=
envpn/tun=2Eh
+++ b/src/openvpn/tun=2Eh
@@ -278,8 +278,8 @@
 
 #ifdef ENABL=
E_FEATURE_TUN_PERSIST
 void tuncfg(const char *dev, const char *dev_type, c=
onst char *dev_node, int persist_mode,
-            const char *username, c=
onst char *groupname, const struct tuntap_options *options,
-            op=
envpn_net_ctx_t *ctx);
+            bool dco, bool server_mode, const char =
*username, const char *groupname,
+            const struct tuntap_options =
*options, openvpn_net_ctx_t *ctx);
 #endif
 
 const char *guess_tuntap_dev(=
const char *dev, const char *dev_type, const char *dev_node,

-- 
To view, =
visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1735?usp=3Demail
To unsubs=
cribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2En=
et/settings?usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Project: op=
envpn
Gerrit-Branch: master
Gerrit-Change-Id: Ic8c83132a4de64f27e6453ddb90e=
bcf137500db2
Gerrit-Change-Number: 1735
Gerrit-PatchSet: 3
Gerrit-Owner: Ra=
lf Lici <ralf@mandelbit=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@=
rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerr=
it-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Atten=
tion: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-Attention: Arne Schwabe <arne=
-openvpn@rfc2549=2Eorg>
Gerrit-Attention: Gert Doering <gert@greenie=2Emuc=
=2Ede>

--ZYzY753MgMU=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Gert Doering, Ralf Lici=2E </p>
<p>Ralf=
 Lici <strong>uploaded patch set #3</strong> to this change=2E</p><p><a hre=
f=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1735?usp=3Demail">View Chan=
ge</a></p><p>The following approvals got outdated and were removed:
Code-Re=
view-1 by Gert Doering</p><pre class=3D"blocks" style=3D"font-family: monos=
pace,monospace; white-space: pre-wrap;">tun: create and destroy Linux DCO d=
evices with --mktun/--rmtun<br><br>When DCO is enabled on Linux for a TUN d=
evice, make --mktun create an<br>ovpn interface instead of falling back to =
a userspace TUN device,<br>setting its mode from --mode (MP for server mode=
, P2P otherwise)=2E Users<br>can still request the old userspace TUN behavi=
or with --disable-dco=2E<br><br>Unify --rmtun to delete TUN, TAP, and DCO i=
nterfaces through<br>net_iface_del instead of ioctl(TUNSETPERSIST, 0)=2E Un=
der SITNL, check<br>net_iface_type beforehand to refuse removing unrelated =
devices=2E Extract<br>the remaining userspace TUN/TAP persistence ioctls in=
to a<br>tun_set_persist helper=2E<br><br>Change-Id: Ic8c83132a4de64f27e6453=
ddb90ebcf137500db2<br>Signed-off-by: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt;=
<br>---<br>M src/openvpn/init=2Ec<br>M src/openvpn/init=2Eh<br>M src/openvp=
n/tun=2Ec<br>M src/openvpn/tun=2Eh<br>4 files changed, 81 insertions(+), 39=
 deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2E=
net:29418/openvpn refs/changes/35/1735/3</pre><pre style=3D"font-family: mo=
nospace,monospace; white-space: pre-wrap;"><span>diff --git a/src/openvpn/i=
nit=2Ec b/src/openvpn/init=2Ec</span><br><span>index 49fcaf6=2E=2Eaf3958c 1=
00644</span><br><span>--- a/src/openvpn/init=2Ec</span><br><span>+++ b/src/=
openvpn/init=2Ec</span><br><span>@@ -1046,7 +1046,7 @@</span><br><span>  * =
Persistent TUN/TAP device management mode?</span><br><span>  */</span><br><=
span> bool</span><br><span style=3D"color: hsl(0, 100%, 40%);">-do_persist_=
tuntap(struct options *options, openvpn_net_ctx_t *ctx)</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+do_persist_tuntap(const struct options =
*options, openvpn_net_ctx_t *ctx)</span><br><span> {</span><br><span>     i=
f (!options-&gt;persist_config)</span><br><span>     {</span><br><span>@@ -=
1062,28 +1062,10 @@</span><br><span>             &quot;options --mktun or -=
-rmtun should only be used together with --dev&quot;);</span><br><span>    =
 }</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-#=
if defined(ENABLE_DCO)</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-    if (dco_enabled(options))</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-    {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-       =
 /* creating a DCO interface via --mktun is not supported as it does not</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-         * make much sen=
se=2E Since DCO is enabled by default, people may run into</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-         * this without knowing, there=
fore this case should be properly handled=2E</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-         *</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-         * Disable DCO if --mktun was provided and print a mess=
age to let</span><br><span style=3D"color: hsl(0, 100%, 40%);">-         * =
user know=2E</span><br><span style=3D"color: hsl(0, 100%, 40%);">-         =
*/</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        if (dev_typ=
e_enum(options-&gt;dev, options-&gt;dev_type) =3D=3D DEV_TYPE_TUN)</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-        {</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-            msg(M_WARN, &quot;Note: --mktu=
n does not support DCO=2E Creating TUN interface=2E&quot;);</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-        }</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-        options-&gt;disable_dco =3D true;</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-    }</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-#endif</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span=
><br><span> #ifdef ENABLE_FEATURE_TUN_PERSIST</span><br><span>     tuncfg(o=
ptions-&gt;dev, options-&gt;dev_type, options-&gt;dev_node, options-&gt;per=
sist_mode,</span><br><span style=3D"color: hsl(0, 100%, 40%);">-           =
options-&gt;username, options-&gt;groupname, &amp;options-&gt;tuntap_option=
s, ctx);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+           =
dco_enabled(options), options-&gt;mode =3D=3D MODE_SERVER, options-&gt;user=
name,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+           opt=
ions-&gt;groupname, &amp;options-&gt;tuntap_options, ctx);</span><br><span>=
     if (options-&gt;persist_mode &amp;&amp; options-&gt;lladdr)</span><br>=
<span>     {</span><br><span>         set_lladdr(ctx, options-&gt;dev, opti=
ons-&gt;lladdr, NULL);</span><br><span>diff --git a/src/openvpn/init=2Eh b/=
src/openvpn/init=2Eh</span><br><span>index d028280=2E=2E8397fa9 100644</spa=
n><br><span>--- a/src/openvpn/init=2Eh</span><br><span>+++ b/src/openvpn/in=
it=2Eh</span><br><span>@@ -51,7 +51,7 @@</span><br><span> </span><br><span>=
 bool do_genkey(const struct options *options);</span><br><span> </span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-bool do_persist_tuntap(struct o=
ptions *options, openvpn_net_ctx_t *ctx);</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+bool do_persist_tuntap(const struct options *options,=
 openvpn_net_ctx_t *ctx);</span><br><span> </span><br><span> bool possibly_=
become_daemon(const struct options *options);</span><br><span> </span><br><=
span>diff --git a/src/openvpn/tun=2Ec b/src/openvpn/tun=2Ec</span><br><span=
>index 904f3b5=2E=2E23b4366 100644</span><br><span>--- a/src/openvpn/tun=2E=
c</span><br><span>+++ b/src/openvpn/tun=2Ec</span><br><span>@@ -2222,22 +22=
22,12 @@</span><br><span> </span><br><span> #ifdef ENABLE_FEATURE_TUN_PERSI=
ST</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-v=
oid</span><br><span style=3D"color: hsl(0, 100%, 40%);">-tuncfg(const char =
*dev, const char *dev_type, const char *dev_node, int persist_mode,</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-       const char *username, =
const char *groupname, const struct tuntap_options *options,</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-       openvpn_net_ctx_t *ctx)</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+static void</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+tun_set_persist(struct tuntap *tt=
, const char *dev, const char *username, const char *groupname)</span><br><=
span> {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    struct tun=
tap *tt;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-    ALLOC_OBJ(tt, struct tuntap);<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-    clear_tuntap(tt);<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-    tt-&gt;type =3D de=
v_type_enum(dev, dev_type);</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-    tt-&gt;options =3D *options;</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    =
open_tun(dev, dev_type, dev_node, tt, ctx);</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-    if (ioctl(tt-&gt;fd, TUNSETPERSIST, persist_mode)=
 &lt; 0)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (ioc=
tl(tt-&gt;fd, TUNSETPERSIST, 1) &lt; 0)</span><br><span>     {</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-        msg(M_ERR, &quot;Cannot io=
ctl TUNSETPERSIST(%d) %s&quot;, persist_mode, dev);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        msg(M_ERR, &quot;Cannot ioctl TUN=
SETPERSIST(1) %s&quot;, dev);</span><br><span>     }</span><br><span>     i=
f (username !=3D NULL)</span><br><span>     {</span><br><span>@@ -2265,8 +2=
255,78 @@</span><br><span>             msg(M_ERR, &quot;Cannot ioctl TUNSET=
GROUP(%s) %s&quot;, groupname, dev);</span><br><span>         }</span><br><=
span>     }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    msg(=
M_INFO, &quot;Persist state set to: ON&quot;);</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+tuncfg(const char *dev, c=
onst char *dev_type, const char *dev_node, int persist_mode,</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+       bool dco, bool server_mode,=
 const char *username, const char *groupname,</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+       const struct tuntap_options *options, open=
vpn_net_ctx_t *ctx)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (!persist_m=
ode)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+        int ret;</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+#ifdef ENABLE_SITNL</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        char iftype[IFACE_TYPE_L=
EN_MAX];</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        ret=
 =3D net_iface_type(ctx, dev, iftype);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+        if (ret &lt; 0)</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+            msg(M_FATAL, &quot;Cannot remove device %s: %s (%d=
)&quot;, dev, strerror(-ret), ret);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        /* match against IFLA_INFO_KIND (&quot;tun&quot; works for TA=
P too) so we don&#39;t</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+         * risk deleting unrelated virtual devices</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+         */</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+        if (strcmp(iftype, &quot;tun&quot;) !=3D =
0 &amp;&amp; strcmp(iftype, &quot;ovpn&quot;) !=3D 0)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+            msg(M_FATAL, &quot;Refusing to remove %=
s: not a tun/tap or DCO device (type: %s)&quot;, dev,</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                iftype[0] ? iftype : &quo=
t;unknown&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        ret =3D net_iface=
_del(ctx, dev);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
    if (ret &lt; 0)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          =
  msg(M_FATAL, &quot;Cannot remove device %s: %s (%d)&quot;, dev, strerror(=
-ret), ret);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
 }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        msg(M_INF=
O, &quot;Deleted device %s&quot;, dev);</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        return;</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct tuntap=
 *tt;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    ALLOC_OBJ(tt, struct tuntap);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    clear_tuntap(tt=
);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    tt-&gt;type =
=3D dev_type_enum(dev, dev_type);</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    tt-&gt;options =3D *options;</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    tt-&gt;persistent_if =3D true;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+#if defined(ENABLE_DCO)</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    if (dco &amp;&amp; tt-&gt;type =3D=3D DEV_TY=
PE_TUN)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+        /* dco_available a=
utoloads the kernel module=2E Use D_DCO_DEBUG</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+         * because it could print &quot;disabling=
 data channel offload&quot; which is</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+         * misleading if you immediately fatal=2E</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+         */</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        if (!dco_available(D_DCO_DEB=
UG))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+            msg(M_FATAL, =
&quot;Cannot create DCO device: ovpn kernel support unavailable=2E &quot;</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+                     =
    &quot;Install ovpn or use --disable-dco to create a TUN device=2E&quot;=
);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        tt-&gt;backend_driver =3D DRIVER_DCO;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        tt-&gt;dco=
=2Eifmode =3D server_mode ? OVPN_MODE_MP : OVPN_MODE_P2P;</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+#else  /* if defined(ENABLE_DCO) */</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    ASSERT(!dco);</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+#endif /* defined(ENABLE_DCO) */</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    open_tun(dev, dev_type, dev_node, tt,=
 ctx);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    if (!tun_dco_enabled(tt))</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        tun_set_persist(tt, dev, use=
rname, groupname);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><spa=
n>     close_tun(tt, ctx);</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-    msg(M_INFO, &quot;Persist state set to: %s&quot;, (persist_mode ? =
&quot;ON&quot; : &quot;OFF&quot;));</span><br><span> }</span><br><span> </s=
pan><br><span> #endif /* ENABLE_FEATURE_TUN_PERSIST */</span><br><span>diff=
 --git a/src/openvpn/tun=2Eh b/src/openvpn/tun=2Eh</span><br><span>index d8=
680c6=2E=2Ec87c7e7 100644</span><br><span>--- a/src/openvpn/tun=2Eh</span><=
br><span>+++ b/src/openvpn/tun=2Eh</span><br><span>@@ -278,8 +278,8 @@</spa=
n><br><span> </span><br><span> #ifdef ENABLE_FEATURE_TUN_PERSIST</span><br>=
<span> void tuncfg(const char *dev, const char *dev_type, const char *dev_n=
ode, int persist_mode,</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-            const char *username, const char *groupname, const struct tunt=
ap_options *options,</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
           openvpn_net_ctx_t *ctx);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+            bool dco, bool server_mode, const char *usernam=
e, const char *groupname,</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+            const struct tuntap_options *options, openvpn_net_ctx_t *=
ctx);</span><br><span> #endif</span><br><span> </span><br><span> const char=
 *guess_tuntap_dev(const char *dev, const char *dev_type, const char *dev_n=
ode,</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/1735?usp=3Demail">change 1735</a>=2E To unsubscribe, or =
for help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2E=
net/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"htt=
p://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=
=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/1735?usp=3Demail"/><meta itemprop=3D"nam=
e" content=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerr=
it-MessageType: newpatchset </div>
<div style=3D"display:none"> Gerrit-Proj=
ect: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </di=
v>
<div style=3D"display:none"> Gerrit-Change-Id: Ic8c83132a4de64f27e6453dd=
b90ebcf137500db2 </div>
<div style=3D"display:none"> Gerrit-Change-Number: =
1735 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 3 </div>
<div sty=
le=3D"display:none"> Gerrit-Owner: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; <=
/div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-o=
penvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewe=
r: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"displa=
y:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2En=
et&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Ralf Lici &lt;=
ralf@mandelbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Attenti=
on: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"di=
splay:none"> Gerrit-Attention: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;=
 </div>

</body></html>
--ZYzY753MgMU=--


--===============8622989535265105689==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8622989535265105689==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8622989535265105689==--

