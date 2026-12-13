Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AC2C606A31D
	for <openvpn-devel@archiver.kernel.org>; Sun, 13 Dec 2026 16:39:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=m4PXI0WT;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=ku2HXWRi;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=ZyWxVI4m;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=cKeXiB+Z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qUdERTPyzNFbcRR8hdPCKpoUMGrwtNBaRNNKTajswf0=; b=m4PXI0WTmlplmyvTKQrTkx5NZP
	pTKfEgN92Au98aIrIo0JPOxFh+t+Y2EuGv9rr9juBUYH8mHqPVAsWSJlbU+c0kffvlFhWGd+iNWT6
	MTaBL/T2HSRE2Xqt3yE98D8U1/UZy/8xGHtz1XU7saAE9VD6O/BAU5l3UXnUVLBbV/8U=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xcmbm-000000001dh-0Z3g;
	Sun, 13 Dec 2026 16:39:34 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xcmbk-000000001dS-1NgW
 for openvpn-devel@lists.sourceforge.net;
 Sun, 13 Dec 2026 16:39:32 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ycO4XjcNavDE/DfeNGoqatxj7E5zSLn2OaAQTsVaz+w=; b=ku2HXWRi0uyo+8M5kq3PkVMYq+
 g+5Hm8AJFyEiB4BNFzZqIPiFuVA2jmI+yKQHCLOuI8jCvdvmnHEP+9Dg5orYZCWuKZ/CCfbqv9X7y
 yiBddaCYauHdvfTzXC1xion3Kyjw/ENOZ35MDYbumRxGkm3GucSbDWP2QbeCL3fK7KrY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ycO4XjcNavDE/DfeNGoqatxj7E5zSLn2OaAQTsVaz+w=; b=ZyWxVI4m3AbYgui3pRpAsg6qmp
 TMAwhCoWqcV9ZRrc4XSBOsUGRIl+Dg0fUnaE9+Mmv0FwynJNsKt5v/zqAMOk+g7lj/yneFCslRQr3
 5mo1gt5m3vm6zEUDkX0mWKoWJQXJ2hLknX4t0s+MR1jbwkZy7PLJk6sHtFXTaPqJuinE=;
Received: from mail-wr1-f46.google.com ([209.85.221.46])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xcmbj-000000007sa-1EUU for openvpn-devel@lists.sourceforge.net;
 Sun, 13 Dec 2026 16:39:32 +0000
Received: by mail-wr1-f46.google.com with SMTP id
 ffacd0b85a97d-491971ac844so1969184f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 13 Dec 2026 08:39:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797179965; x=1797784765; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=ycO4XjcNavDE/DfeNGoqatxj7E5zSLn2OaAQTsVaz+w=;
 b=cKeXiB+ZgR2FejEZEji8upZRKTmXi1hvb0QQIVm8LbPpWScoSfBHemWzCKOW1nwGLt
 Ej5iKud8tT7Ixb03IDqpD3nStWbHCBFpT768iP8RbW5eCe35YB8w1ZjDJx7x905FKytv
 6mw+wytvi2YvzaOn5SogaQmlsWy2toBETYbYyu9l4FaJgLnh27IRTUeR/gGmfcua//SX
 hu40N1kRXbv9EvF9imiGVLhHxKxowRoMvFE+8wo2q51AsQ9ZUCX/xdMR7PVeRlgpydFB
 H1VEnv+i67EmzFApvtRjUGRdLiNNBAWPV0yF50EfmuIIefXs9luQB4q9gTMSRzox/Va1
 jBUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797179965; x=1797784765;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=ycO4XjcNavDE/DfeNGoqatxj7E5zSLn2OaAQTsVaz+w=;
 b=T+3BAXHwTSIr+EAdzMtFZj4rQHEb1z1VVGYeiIXWd8sKc97lHpc+ne5sg1TZWBTlx4
 4Xd/HsKfL+PuoeduVcSUJGjtljEqdGWaKhAOVm/svHIWf9xeoeZ5bTONE3FtTP+qVByQ
 T2z/uAsWpG7BqIJL1PWp0pUjcbGOA9RmZT51geU4fjspHYnczcN2wUwTV5E/K02j4FUM
 gxJ+Ljy7eAUXqWvl+lw79I6RN+EEB7kFLE3REVXMaa3LuYVi8wj973pe3HmOU2/DuzaB
 4VekG73jadmjyZ2qgfu0P9iquZSCE2c+7BJ6WPUm02Ss1ODx682SYY0ZgFnCMpNRtqhK
 5yPg==
X-Forwarded-Encrypted: i=1;
 AL+hErFHgGYm1YNHk++RdeoX3pbdYDoFsSYBv5a4elG68Bt45oEO1Pm2x0SjzCxc4JoAWAUUXfQFXhq6W24+X2tH@lists.sourceforge.net
X-Gm-Message-State: AB4q+uEVOZ0vbW8SapSoJdkhZwV/vN/N6IIGtL/zNOhKDbKmgW6ecBgq
 rJm9JMdUCNTGJTGXYuxgl0bHxwMdQvVBhzPscfI4AQ18r2RP5TlL6WDPe95yGZA8TsQB6uUpl12
 3swnP0DqkSvVzJ0OEuru8LAvYIm/HlySHjo/XJVS1juCMDsR1cPTEL+IKCP4cCGDt1OIAePZuD7
 tn38agpw==
X-Gm-Gg: AZFdTZfklkTuo7LeYMMicUxb+zOx8cKXKc8oOcngLGnD0TJZrpk8jJql2uFGbswKph4
 t9VYGmx1Kt/Qvgh/3ihI2tm+JQ7CUtVWfr/O98t2FrEPMWQJsf9vBLH2RB61p+6AMOKp/f8CzNG
 pL6czxMFE0yEe+CxUXlxiqw775N4PmBygXBrvp4LIOj1aRWPvYbNRPTelWoQ2NeQPn9O4Q+WwtZ
 4mOujMwaMaHXf6JFFjJdmjOjbfVLihRtvQ4zy6N7h6DJOM5F0QjED6y5zDKf5YxstSJV87lFLSF
 kHPKU41tFkq57MJ353XE3sN1APgwjAtQZLqXV1VFux8W/jccxJHjA5GK6tPwyqInUZNCxxtZuMy
 UV9OLiO42/1E6o0jA6wUm2BxSeiOfTHVl+qHtSqYBov4qfivO+fZh6PzDY2DGhZE8PGChhTmLnu
 SD4sH9cWVmanH4bpNP7JYm/fyIqq3sPU2gQHfnfU1rKKUrjZn0cyvI7tGw4nufqtstZ0hyyfSze
 qZXFv2aVMSXKpp2q1qA7bwW+a8EPnTkplEl9EOAOQm3Be32U5jGpefvhnov3Z72Of1CWlr3tzTR
 9YgM6pWytfkxQ7uuo7T9fa7VQDWqUnLBwxnbEaAXxQoxPxym2KTZlLI8jc4PNlrI1uWHvJPSrql
 2/tZmPXXxpYWClwyXQtFswL7pLzRJXPzy8YQgq2ne2K3GJIOrYtPlNx4Zh3rxCC+0C3QdDAA5IV
 iky4GjX2XccTA5m7IUD6awtjPbhM/iJvCReD+/
X-Received: by 2002:a5d:5d0d:0:b0:4a7:7bec:e16d with SMTP id
 ffacd0b85a97d-4e559c4f574mr6209605f8f.20.1797179964133; 
 Sun, 13 Dec 2026 08:39:24 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e646d48d00sm4642371f8f.0.2026.12.13.08.39.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 08:39:23 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 13 Dec 2026 16:39:23 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I915468068e24d0c8cba96926ac2257815f68d5a9
X-Gerrit-Change-Number: 2417
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2417?usp=email>
X-Gerrit-Commit: b2e286bae62a1f3dc478ec80927dd394e19ac609
In-Reply-To: <gerrit.1796940890000.I915468068e24d0c8cba96926ac2257815f68d5a9@gerrit.openvpn.net>
References: <gerrit.1796940890000.I915468068e24d0c8cba96926ac2257815f68d5a9@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2OTQwODkwMDAwLkk5MTU0NjgwNjhlMjRkMGM4Y2JhOTY5MjZhYzIyNTc4MTVmNjhkNWE5QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <528ff4dfb50488ce29c1ef3e1b96394e59126b24-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xcmbj-000000007sa-1EUU
Subject: [Openvpn-devel] [S] Change in openvpn[master]: tun_afunix: Use
 size_t for read/write to avoid warnings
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
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============3273801333048222869=="
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3273801333048222869==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="0zBJjseBUdc="; charset=UTF-8

--0zBJjseBUdc=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2417?usp=3Demail )

Change subject: tun_afunix: Use size_t for =
read/write to avoid warnings
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E

tun_afunix: Use size_t for read/write to avoid warnings

T=
his removes warnings from tun_afunix=2Ec but adds one
to forward=2Ec in the=
 read case=2E But payload_size is the
final boss of the conversion fixes=2E=
=2E=2E

Change-Id: I915468068e24d0c8cba96926ac2257815f68d5a9
Signed-off-by:=
 Frank Lichtenheld <frank@lichtenheld=2Ecom>
Acked-by: Razvan Cojocaru <raz=
vanc@mailbox=2Eorg>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/=
2417
Message-Id: <20261211085834=2E13580-1-gert@greenie=2Emuc=2Ede>
URL: ht=
tps://lore=2Ekernel=2Eorg/openvpn-devel/20261211085834=2E13580-1-gert@green=
ie=2Emuc=2Ede
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M s=
rc/openvpn/forward=2Ec
M src/openvpn/tun_afunix=2Ec
M src/openvpn/tun_afuni=
x=2Eh
3 files changed, 8 insertions(+), 17 deletions(-)




diff --git a/sr=
c/openvpn/forward=2Ec b/src/openvpn/forward=2Ec
index 12ba552=2E=2Efb2402b =
100644
--- a/src/openvpn/forward=2Ec
+++ b/src/openvpn/forward=2Ec
@@ -1931=
,7 +1931,7 @@
 #else
         if (c->c1=2Etuntap->backend_driver =3D=3D DRI=
VER_AFUNIX)
         {
-            size =3D write_tun_afunix(c->c1=2Etunta=
p, BPTR(&c->c2=2Eto_tun), BLEN(&c->c2=2Eto_tun));
+            size =3D wri=
te_tun_afunix(c->c1=2Etuntap, BPTR(&c->c2=2Eto_tun), BLENZ(&c->c2=2Eto_tun)=
);
         }
         else
         {
diff --git a/src/openvpn/tun_afunix=
=2Ec b/src/openvpn/tun_afunix=2Ec
index 155bf8d=2E=2Ed6ec66a 100644
--- a/s=
rc/openvpn/tun_afunix=2Ec
+++ b/src/openvpn/tun_afunix=2Ec
@@ -48,11 +48,6 =
@@
 #include <stdlib=2Eh>
 
 
-#if defined(__GNUC__) || defined(__clang__)
=
-#pragma GCC diagnostic push
-#pragma GCC diagnostic ignored "-Wsign-conver=
sion"
-#endif
-
 static void
 tun_afunix_exec_child(const char *dev_node, s=
truct tuntap *tt, const struct env_set *env)
 {
@@ -69,7 +64,7 @@
 
     /*=
 exit when executing fails to easier spot errors here and treat this
      =
* command like an external script */
-    int flags =3D S_NOWAITPID | S_SCR=
IPT | S_FATAL;
+    unsigned int flags =3D S_NOWAITPID | S_SCRIPT | S_FATAL=
;
     tt->afunix=2Echildprocess =3D openvpn_execve_check(&argv, env, flags=
, msgprefix);
     if (!openvpn_waitpid_check(tt->afunix=2Echildprocess, ms=
gprefix, M_WARN))
     {
@@ -151,7 +146,7 @@
 }
 
 ssize_t
-write_tun_afuni=
x(struct tuntap *tt, const uint8_t *buf, int len)
+write_tun_afunix(struct =
tuntap *tt, const uint8_t *buf, size_t len)
 {
     const char *msg =3D "ER=
ROR: failure during write to AF_UNIX socket: ";
     if (!openvpn_waitpid_c=
heck(tt->afunix=2Echildprocess, msg, M_WARN))
@@ -164,7 +159,7 @@
 }
 
 ssi=
ze_t
-read_tun_afunix(struct tuntap *tt, uint8_t *buf, int len)
+read_tun_a=
funix(struct tuntap *tt, uint8_t *buf, size_t len)
 {
     const char *msg =
=3D "ERROR: failure during read from AF_UNIX socket: ";
     if (!openvpn_w=
aitpid_check(tt->afunix=2Echildprocess, msg, M_WARN))
@@ -177,10 +172,6 @@
=
     return read(tt->fd, buf, len);
 }
 
-#if defined(__GNUC__) || defined(=
__clang__)
-#pragma GCC diagnostic pop
-#endif
-
 #else  /* ifndef WIN32 */=

 
 // cppcheck-suppress-begin constParameterPointer ; stubs
@@ -199,14 +19=
0,14 @@
 }
 
 ssize_t
-write_tun_afunix(struct tuntap *tt, const uint8_t *b=
uf, int len)
+write_tun_afunix(struct tuntap *tt, const uint8_t *buf, size_=
t len)
 {
     /* should never be called as open_tun_afunix always fails */=

     ASSERT(0);
 }
 
 ssize_t
-read_tun_afunix(struct tuntap *tt, uint8_t =
*buf, int len)
+read_tun_afunix(struct tuntap *tt, uint8_t *buf, size_t len=
)
 {
     /* should never be called as open_tun_afunix always fails */
    =
 ASSERT(0);
diff --git a/src/openvpn/tun_afunix=2Eh b/src/openvpn/tun_afuni=
x=2Eh
index 5307e31=2E=2Eab1ab66 100644
--- a/src/openvpn/tun_afunix=2Eh
++=
+ b/src/openvpn/tun_afunix=2Eh
@@ -43,12 +43,12 @@
 /**
  * Writes a packet=
 to a AF_UNIX based tun device=2E
  */
-ssize_t write_tun_afunix(struct tun=
tap *tt, const uint8_t *buf, int len);
+ssize_t write_tun_afunix(struct tun=
tap *tt, const uint8_t *buf, size_t len);
 
 /**
  * Reads a packet from a =
AF_UNIX based tun device=2E
  */
-ssize_t read_tun_afunix(struct tuntap *tt=
, uint8_t *buf, int len);
+ssize_t read_tun_afunix(struct tuntap *tt, uint8=
_t *buf, size_t len);
 
 #endif /* AFUNIX_TUN_H */
 

-- 
To view, visit ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2417?usp=3Demail
To unsubscribe, o=
r for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/setti=
ngs?usp=3Demail

Gerrit-MessageType: merged
Gerrit-Project: openvpn
Gerrit-=
Branch: master
Gerrit-Change-Id: I915468068e24d0c8cba96926ac2257815f68d5a9
=
Gerrit-Change-Number: 2417
Gerrit-PatchSet: 2
Gerrit-Owner: Frank Lichtenhe=
ld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rf=
c2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
=
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>

--0zBJjseBUdc=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2417?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">tun_afunix: Use size_t for read/wr=
ite to avoid warnings<br><br>This removes warnings from tun_afunix=2Ec but =
adds one<br>to forward=2Ec in the read case=2E But payload_size is the<br>f=
inal boss of the conversion fixes=2E=2E=2E<br><br>Change-Id: I915468068e24d=
0c8cba96926ac2257815f68d5a9<br>Signed-off-by: Frank Lichtenheld &lt;frank@l=
ichtenheld=2Ecom&gt;<br>Acked-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg=
&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2417<br>Mess=
age-Id: &lt;20261211085834=2E13580-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: ht=
tps://lore=2Ekernel=2Eorg/openvpn-devel/20261211085834=2E13580-1-gert@green=
ie=2Emuc=2Ede<br>Signed-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt=
;<br>---<br>M src/openvpn/forward=2Ec<br>M src/openvpn/tun_afunix=2Ec<br>M =
src/openvpn/tun_afunix=2Eh<br>3 files changed, 8 insertions(+), 17 deletion=
s(-)<br><br></pre>
<pre style=3D"font-family: monospace,monospace; white-sp=
ace: pre-wrap;"><span>diff --git a/src/openvpn/forward=2Ec b/src/openvpn/fo=
rward=2Ec</span><br><span>index 12ba552=2E=2Efb2402b 100644</span><br><span=
>--- a/src/openvpn/forward=2Ec</span><br><span>+++ b/src/openvpn/forward=2E=
c</span><br><span>@@ -1931,7 +1931,7 @@</span><br><span> #else</span><br><s=
pan>         if (c-&gt;c1=2Etuntap-&gt;backend_driver =3D=3D DRIVER_AFUNIX)=
</span><br><span>         {</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-            size =3D write_tun_afunix(c-&gt;c1=2Etuntap, BPTR(&amp;c-=
&gt;c2=2Eto_tun), BLEN(&amp;c-&gt;c2=2Eto_tun));</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+            size =3D write_tun_afunix(c-&gt;c1=
=2Etuntap, BPTR(&amp;c-&gt;c2=2Eto_tun), BLENZ(&amp;c-&gt;c2=2Eto_tun));</s=
pan><br><span>         }</span><br><span>         else</span><br><span>    =
     {</span><br><span>diff --git a/src/openvpn/tun_afunix=2Ec b/src/openvp=
n/tun_afunix=2Ec</span><br><span>index 155bf8d=2E=2Ed6ec66a 100644</span><b=
r><span>--- a/src/openvpn/tun_afunix=2Ec</span><br><span>+++ b/src/openvpn/=
tun_afunix=2Ec</span><br><span>@@ -48,11 +48,6 @@</span><br><span> #include=
 &lt;stdlib=2Eh&gt;</span><br><span> </span><br><span> </span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-#if defined(__GNUC__) || defined(__clang_=
_)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#pragma GCC diagnos=
tic push</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#pragma GCC d=
iagnostic ignored &quot;-Wsign-conversion&quot;</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-#endif</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-</span><br><span> static void</span><br><span> tun_afunix_exec_c=
hild(const char *dev_node, struct tuntap *tt, const struct env_set *env)</s=
pan><br><span> {</span><br><span>@@ -69,7 +64,7 @@</span><br><span> </span>=
<br><span>     /* exit when executing fails to easier spot errors here and =
treat this</span><br><span>      * command like an external script */</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-    int flags =3D S_NOWAITP=
ID | S_SCRIPT | S_FATAL;</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    unsigned int flags =3D S_NOWAITPID | S_SCRIPT | S_FATAL;</span><br=
><span>     tt-&gt;afunix=2Echildprocess =3D openvpn_execve_check(&amp;argv=
, env, flags, msgprefix);</span><br><span>     if (!openvpn_waitpid_check(t=
t-&gt;afunix=2Echildprocess, msgprefix, M_WARN))</span><br><span>     {</sp=
an><br><span>@@ -151,7 +146,7 @@</span><br><span> }</span><br><span> </span=
><br><span> ssize_t</span><br><span style=3D"color: hsl(0, 100%, 40%);">-wr=
ite_tun_afunix(struct tuntap *tt, const uint8_t *buf, int len)</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+write_tun_afunix(struct tuntap *=
tt, const uint8_t *buf, size_t len)</span><br><span> {</span><br><span>    =
 const char *msg =3D &quot;ERROR: failure during write to AF_UNIX socket: &=
quot;;</span><br><span>     if (!openvpn_waitpid_check(tt-&gt;afunix=2Echil=
dprocess, msg, M_WARN))</span><br><span>@@ -164,7 +159,7 @@</span><br><span=
> }</span><br><span> </span><br><span> ssize_t</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-read_tun_afunix(struct tuntap *tt, uint8_t *buf, i=
nt len)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+read_tun_afu=
nix(struct tuntap *tt, uint8_t *buf, size_t len)</span><br><span> {</span><=
br><span>     const char *msg =3D &quot;ERROR: failure during read from AF_=
UNIX socket: &quot;;</span><br><span>     if (!openvpn_waitpid_check(tt-&gt=
;afunix=2Echildprocess, msg, M_WARN))</span><br><span>@@ -177,10 +172,6 @@<=
/span><br><span>     return read(tt-&gt;fd, buf, len);</span><br><span> }</=
span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-#if d=
efined(__GNUC__) || defined(__clang__)</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-#pragma GCC diagnostic pop</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-#endif</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-</span><br><span> #else  /* ifndef WIN32 */</span><br><span> </span>=
<br><span> // cppcheck-suppress-begin constParameterPointer ; stubs</span><=
br><span>@@ -199,14 +190,14 @@</span><br><span> }</span><br><span> </span><=
br><span> ssize_t</span><br><span style=3D"color: hsl(0, 100%, 40%);">-writ=
e_tun_afunix(struct tuntap *tt, const uint8_t *buf, int len)</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+write_tun_afunix(struct tuntap *tt=
, const uint8_t *buf, size_t len)</span><br><span> {</span><br><span>     /=
* should never be called as open_tun_afunix always fails */</span><br><span=
>     ASSERT(0);</span><br><span> }</span><br><span> </span><br><span> ssiz=
e_t</span><br><span style=3D"color: hsl(0, 100%, 40%);">-read_tun_afunix(st=
ruct tuntap *tt, uint8_t *buf, int len)</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+read_tun_afunix(struct tuntap *tt, uint8_t *buf, size_t=
 len)</span><br><span> {</span><br><span>     /* should never be called as =
open_tun_afunix always fails */</span><br><span>     ASSERT(0);</span><br><=
span>diff --git a/src/openvpn/tun_afunix=2Eh b/src/openvpn/tun_afunix=2Eh</=
span><br><span>index 5307e31=2E=2Eab1ab66 100644</span><br><span>--- a/src/=
openvpn/tun_afunix=2Eh</span><br><span>+++ b/src/openvpn/tun_afunix=2Eh</sp=
an><br><span>@@ -43,12 +43,12 @@</span><br><span> /**</span><br><span>  * W=
rites a packet to a AF_UNIX based tun device=2E</span><br><span>  */</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-ssize_t write_tun_afunix(str=
uct tuntap *tt, const uint8_t *buf, int len);</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+ssize_t write_tun_afunix(struct tuntap *tt, const=
 uint8_t *buf, size_t len);</span><br><span> </span><br><span> /**</span><b=
r><span>  * Reads a packet from a AF_UNIX based tun device=2E</span><br><sp=
an>  */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-ssize_t read_t=
un_afunix(struct tuntap *tt, uint8_t *buf, int len);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ssize_t read_tun_afunix(struct tuntap *tt=
, uint8_t *buf, size_t len);</span><br><span> </span><br><span> #endif /* A=
FUNIX_TUN_H */</span><br></pre><p>To view, visit <a href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2417?usp=3Demail">change 2417</a>=2E To unsubs=
cribe, or for help writing mail filters, visit <a href=3D"https://gerrit=2E=
openvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemt=
ype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action"=
 itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2417?usp=3Demail"/><meta itempr=
op=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display:no=
ne"> Gerrit-MessageType: merged </div>
<div style=3D"display:none"> Gerrit-=
Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master =
</div>
<div style=3D"display:none"> Gerrit-Change-Id: I915468068e24d0c8cba9=
6926ac2257815f68d5a9 </div>
<div style=3D"display:none"> Gerrit-Change-Numb=
er: 2417 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div=
 style=3D"display:none"> Gerrit-Owner: Frank Lichtenheld &lt;frank@lichtenh=
eld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Sch=
wabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none">=
 Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>=

<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@li=
sts=2Esourceforge=2Enet&gt; </div>

</body></html>
--0zBJjseBUdc=--


--===============3273801333048222869==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3273801333048222869==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3273801333048222869==--

