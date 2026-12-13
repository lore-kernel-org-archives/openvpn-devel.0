Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25817606A31D
	for <openvpn-devel@archiver.kernel.org>; Sun, 13 Dec 2026 16:39:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Bx8B0Y+R;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=I6ykpGEu;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=DTPvdwkw;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=S7W6i/vW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VXERBAwG4MczEOVgTLRrqJjNM3RxMSc36SqcgzfiUL0=; b=Bx8B0Y+RqX0G7Sy6f6LpTPIGul
	ukyLGj1/glUUoBLmNE65UmolzunRHZ0DzLJUQ1uihAxUhmj+epH5r5OOAa3N+SoNw3kMPcJnEJZbE
	CW2xyyR1T0KyeiPb/Jj14BqL40v+BC4YQtblA2ueNJdiivObHCuXA5BVdcyIbnzPhP1A=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xcmbk-000000000N0-3Vsi;
	Sun, 13 Dec 2026 16:39:32 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xcmbj-000000000Ms-2v3Q
 for openvpn-devel@lists.sourceforge.net;
 Sun, 13 Dec 2026 16:39:31 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=TG46+OUZZBurONuzpFQ2oI0FCeCmAu83/8d8ieeLTTQ=; b=I6ykpGEuKQbE7MAMslUFDu3Zo8
 whW8KXlTwAa/oe/jalj3pqedfpHcZ1IFAgdltYAMG/Sobg31pPHkr3wknjWcALcprArRzIDWhMOFB
 cJW92Xi8eNfgsXqu62GrG/HMSIinUiiMB6U5tHiOJkpxRxl77LGk3lzH9FdHxFu4HBlk=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=TG46+OUZZBurONuzpFQ2oI0FCeCmAu83/8d8ieeLTTQ=; b=DTPvdwkw1dK77g+OeDKl+Rrzlo
 4uU8jbSKALnupUHVa/7UFBKFBKP8qGLkVYN19s8Bdzb7B8YuytC21XBS3t6zLGJmx7t7ppLubKfd8
 c7SoWFx0pK4N/cjivnD3/UljI1nU9I7VFWNzoV5baF+8wHfMTJ9eNKXJ9SVPGGnuxLqw=;
Received: from mail-wm1-f52.google.com ([209.85.128.52])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xcmbi-000000007sQ-0sMM for openvpn-devel@lists.sourceforge.net;
 Sun, 13 Dec 2026 16:39:31 +0000
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bd81927addso1315595e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 13 Dec 2026 08:39:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797179964; x=1797784764; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=TG46+OUZZBurONuzpFQ2oI0FCeCmAu83/8d8ieeLTTQ=;
 b=S7W6i/vWNI1b5TqR1Jyxqtnb0DSo/29TYbAv3tj2frPOT3MFJN+MuLMEcijnAm8B36
 wuOR2eFtr9UXZZjCURlMHSupwD7u3DOUV2kGYjIcPtugGVgCGTzhDBwWk66t8mLFIhcG
 lTsfF5yU2tbetCDD1jgidTQb0Ve3kQynn8puAcJwO9M4IwWCaWS99ciyHhZyJ6kdVWNA
 jwLmEyOkria9yNcfCvLdIvLVL9eIukhnlahtJYHf4MTedSzCcxjyuUDyWFA0pqb2VBDT
 59Ffr/7RH/IaFjJrj6xKH34bw7mp3jN6Euq+CFZoQ4ocz5jZ/mAQk/TQJeEDA3T1Nsv/
 GgPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797179964; x=1797784764;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=TG46+OUZZBurONuzpFQ2oI0FCeCmAu83/8d8ieeLTTQ=;
 b=fdVu9l/30XqKrvocoiI46Myim3zIkeKDTx4dSdaWBZoDFxb6EBkt5YmbAxS6eNPiYl
 DkE9UyakmArYbsh6tvezZLE1z2cVi+vymug/d33L186IWpuGgu8AymV6y0Olg11TCgoa
 dPeu24Eq2/2Z+xmDjYokUNmi092qhDU7P6uKMAZ9CunWVH+683fUUDOU2Ls1u63zHBMY
 0RVr6l+7+b/fbNus2kG1VhaT7C12AVLHL/mwUZzC9TzN5KXg5gOecBwHVPsAisJ4Ixxy
 8L7h/fdE2Ul5+F++1p5IkE18ckiodPST+G3dCxbUV+dzFphLrCjLtQesHz7XBI2hdyZb
 Y9FA==
X-Gm-Message-State: APuU4Z82eb6mRnwlbHUbcOg8B8LEAOJiwL5M6/HyyfR4u0pyZ2BgY6O3
 hGKmc9Z6C5I+9GHo9Ymp3AtLvpbpwiv/UdJNjSbW/Ww1qxaRsQNN+meVi73S2YgqSFSmw647bdq
 gV29hOIDyxD8QkgQuqV7YMYM4A0154deMQeyf7CN67qC7PWn9QyiPefdtLgU2X8vpp6A+
X-Gm-Gg: AZFdTZfnuZ8FHeNUzsCRfgwDXsqv6WZbL3IeOhRDq7Qmj8pxmNpVS1vKHc1XIZJISH1
 xzOSwXXW4N5gKtNTlh4RXnhxViI8JsvOpe6I7+uysHJPqgVmnB3ZVZC+r67g4BWnyP13AYyeqnn
 CpUGIewsj+QaGl1ITJ96muWhTxLkJCnOK9JcCCREos/k89Yy4j8I+ka7sms6Y+FNOlEz9wSgRdS
 sbaxOkcmmAuBx2/qUiOM4h0VI1Yjbjd9ETQ+1wB7qRIb7eTqV8qJrnBVromFoSqTKA5/ulwbfGg
 hxdJL7XaUeEK0Z5dQP8QQ7bPcpIaBdEOxSlwD/2574WgPk6mXHKmOLohZzRrHPz5yZdie3szyHS
 f+QuFGFXEfLIPdWKSdKksU9wqeAH9SV6qh5PkeTvfExffIOJ6h1HfipAwdn8XDSQVZ8Z1yo6oCZ
 COUVyPhtzeW0SLdphCKyNchA34ZvHzlsJq5TGnnPq8KVctsooP9xlXj0MDegEfAxYvshEj2BMxV
 uZ5K7jDhoUQaKzKYNxCbOoSyl76UCnpzmv7mN6MPQrZpIbEJda1063Nq0eTsKiTexvZRKloVb9M
 g8b8/sNRvlEnIJw4PSP4QejFMLL9QSABQ7VY1VWoF+50CuXrUVkx7PWTuvrJQmZHkY+SoLZZf8R
 6bEJeVgyBK7rYUt+TpOIjqzztG35C6DKdk35VhBBVI+ak94ErRM68CIcsy4yNgtckNKd7++txCA
 h2FLxsKmyXLbtk/OujOCu1qdXuP0+i5F/nXgp7g4F4LDi6G5IxPD/LxKRyKQ==
X-Received: by 2002:a05:600c:3f08:b0:4bc:3b44:deab with SMTP id
 5b1f17b1804b1-4bc3b44e488mr43653985e9.29.1797179963374; 
 Sun, 13 Dec 2026 08:39:23 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64a152783sm5085976f8f.6.2026.12.13.08.39.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 08:39:23 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 13 Dec 2026 16:39:20 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>,
 =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I915468068e24d0c8cba96926ac2257815f68d5a9
X-Gerrit-Change-Number: 2417
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2417?usp=email>
X-Gerrit-Commit: b2e286bae62a1f3dc478ec80927dd394e19ac609
In-Reply-To: <gerrit.1796940890000.I915468068e24d0c8cba96926ac2257815f68d5a9@gerrit.openvpn.net>
References: <gerrit.1796940890000.I915468068e24d0c8cba96926ac2257815f68d5a9@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2OTQwODkwMDAwLkk5MTU0NjgwNjhlMjRkMGM4Y2JhOTY5MjZhYzIyNTc4MTVmNjhkNWE5QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <528ff4dfb50488ce29c1ef3e1b96394e59126b24-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xcmbi-000000007sQ-0sMM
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
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============1199110347360442854=="
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1199110347360442854==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="b9hZl5Dop7k="; charset=UTF-8

--b9hZl5Dop7k=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#2) to the change originally cre=
ated by Frank Lichtenheld=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2=
417?usp=3Demail )

The following approvals got outdated and were removed:
C=
ode-Review+2 by R=C4=83zvan Cojocaru


Change subject: tun_afunix: Use size=
_t for read/write to avoid warnings
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E

tun_afunix: Use size_t for read/write to avoid warni=
ngs

This removes warnings from tun_afunix=2Ec but adds one
to forward=2Ec =
in the read case=2E But payload_size is the
final boss of the conversion fi=
xes=2E=2E=2E

Change-Id: I915468068e24d0c8cba96926ac2257815f68d5a9
Signed-o=
ff-by: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Acked-by: Razvan Cojocar=
u <razvanc@mailbox=2Eorg>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/open=
vpn/+/2417
Message-Id: <20261211085834=2E13580-1-gert@greenie=2Emuc=2Ede>
U=
RL: https://lore=2Ekernel=2Eorg/openvpn-devel/20261211085834=2E13580-1-gert=
@greenie=2Emuc=2Ede
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
-=
--
M src/openvpn/forward=2Ec
M src/openvpn/tun_afunix=2Ec
M src/openvpn/tun=
_afunix=2Eh
3 files changed, 8 insertions(+), 17 deletions(-)


  git pull =
ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/17/2417/2

diff --g=
it a/src/openvpn/forward=2Ec b/src/openvpn/forward=2Ec
index 12ba552=2E=2Ef=
b2402b 100644
--- a/src/openvpn/forward=2Ec
+++ b/src/openvpn/forward=2Ec
@=
@ -1931,7 +1931,7 @@
 #else
         if (c->c1=2Etuntap->backend_driver =3D=
=3D DRIVER_AFUNIX)
         {
-            size =3D write_tun_afunix(c->c1=
=2Etuntap, BPTR(&c->c2=2Eto_tun), BLEN(&c->c2=2Eto_tun));
+            size=
 =3D write_tun_afunix(c->c1=2Etuntap, BPTR(&c->c2=2Eto_tun), BLENZ(&c->c2=
=2Eto_tun));
         }
         else
         {
diff --git a/src/openvpn/t=
un_afunix=2Ec b/src/openvpn/tun_afunix=2Ec
index 155bf8d=2E=2Ed6ec66a 10064=
4
--- a/src/openvpn/tun_afunix=2Ec
+++ b/src/openvpn/tun_afunix=2Ec
@@ -48,=
11 +48,6 @@
 #include <stdlib=2Eh>
 
 
-#if defined(__GNUC__) || defined(__=
clang__)
-#pragma GCC diagnostic push
-#pragma GCC diagnostic ignored "-Wsi=
gn-conversion"
-#endif
-
 static void
 tun_afunix_exec_child(const char *de=
v_node, struct tuntap *tt, const struct env_set *env)
 {
@@ -69,7 +64,7 @@
=
 
     /* exit when executing fails to easier spot errors here and treat th=
is
      * command like an external script */
-    int flags =3D S_NOWAITPI=
D | S_SCRIPT | S_FATAL;
+    unsigned int flags =3D S_NOWAITPID | S_SCRIPT =
| S_FATAL;
     tt->afunix=2Echildprocess =3D openvpn_execve_check(&argv, e=
nv, flags, msgprefix);
     if (!openvpn_waitpid_check(tt->afunix=2Echildpr=
ocess, msgprefix, M_WARN))
     {
@@ -151,7 +146,7 @@
 }
 
 ssize_t
-write_=
tun_afunix(struct tuntap *tt, const uint8_t *buf, int len)
+write_tun_afuni=
x(struct tuntap *tt, const uint8_t *buf, size_t len)
 {
     const char *ms=
g =3D "ERROR: failure during write to AF_UNIX socket: ";
     if (!openvpn_=
waitpid_check(tt->afunix=2Echildprocess, msg, M_WARN))
@@ -164,7 +159,7 @@
=
 }
 
 ssize_t
-read_tun_afunix(struct tuntap *tt, uint8_t *buf, int len)
+r=
ead_tun_afunix(struct tuntap *tt, uint8_t *buf, size_t len)
 {
     const c=
har *msg =3D "ERROR: failure during read from AF_UNIX socket: ";
     if (!=
openvpn_waitpid_check(tt->afunix=2Echildprocess, msg, M_WARN))
@@ -177,10 +=
172,6 @@
     return read(tt->fd, buf, len);
 }
 
-#if defined(__GNUC__) ||=
 defined(__clang__)
-#pragma GCC diagnostic pop
-#endif
-
 #else  /* ifndef=
 WIN32 */
 
 // cppcheck-suppress-begin constParameterPointer ; stubs
@@ -1=
99,14 +190,14 @@
 }
 
 ssize_t
-write_tun_afunix(struct tuntap *tt, const u=
int8_t *buf, int len)
+write_tun_afunix(struct tuntap *tt, const uint8_t *b=
uf, size_t len)
 {
     /* should never be called as open_tun_afunix always=
 fails */
     ASSERT(0);
 }
 
 ssize_t
-read_tun_afunix(struct tuntap *tt,=
 uint8_t *buf, int len)
+read_tun_afunix(struct tuntap *tt, uint8_t *buf, s=
ize_t len)
 {
     /* should never be called as open_tun_afunix always fail=
s */
     ASSERT(0);
diff --git a/src/openvpn/tun_afunix=2Eh b/src/openvpn/=
tun_afunix=2Eh
index 5307e31=2E=2Eab1ab66 100644
--- a/src/openvpn/tun_afun=
ix=2Eh
+++ b/src/openvpn/tun_afunix=2Eh
@@ -43,12 +43,12 @@
 /**
  * Writes=
 a packet to a AF_UNIX based tun device=2E
  */
-ssize_t write_tun_afunix(s=
truct tuntap *tt, const uint8_t *buf, int len);
+ssize_t write_tun_afunix(s=
truct tuntap *tt, const uint8_t *buf, size_t len);
 
 /**
  * Reads a packe=
t from a AF_UNIX based tun device=2E
  */
-ssize_t read_tun_afunix(struct t=
untap *tt, uint8_t *buf, int len);
+ssize_t read_tun_afunix(struct tuntap *=
tt, uint8_t *buf, size_t len);
 
 #endif /* AFUNIX_TUN_H */
 

-- 
To view,=
 visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2417?usp=3Demail
To unsub=
scribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2E=
net/settings?usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Project: o=
penvpn
Gerrit-Branch: master
Gerrit-Change-Id: I915468068e24d0c8cba96926ac2=
257815f68d5a9
Gerrit-Change-Number: 2417
Gerrit-PatchSet: 2
Gerrit-Owner: F=
rank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne Schwabe <a=
rne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@m=
ailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=
=2Enet>

--b9hZl5Dop7k=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #2</strong> to the change originally created by Fran=
k Lichtenheld=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2417?usp=3Demail">View Change</a></p><p>The following approvals got outda=
ted and were removed:
Code-Review+2 by R=C4=83zvan Cojocaru</p><pre class=
=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-wra=
p;">tun_afunix: Use size_t for read/write to avoid warnings<br><br>This rem=
oves warnings from tun_afunix=2Ec but adds one<br>to forward=2Ec in the rea=
d case=2E But payload_size is the<br>final boss of the conversion fixes=2E=
=2E=2E<br><br>Change-Id: I915468068e24d0c8cba96926ac2257815f68d5a9<br>Signe=
d-off-by: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt;<br>Acked-by: Ra=
zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>Gerrit URL: https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2417<br>Message-Id: &lt;20261211085834=2E13580=
-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://lore=2Ekernel=2Eorg/openvpn-=
devel/20261211085834=2E13580-1-gert@greenie=2Emuc=2Ede<br>Signed-off-by: Ge=
rt Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M src/openvpn/forward=
=2Ec<br>M src/openvpn/tun_afunix=2Ec<br>M src/openvpn/tun_afunix=2Eh<br>3 f=
iles changed, 8 insertions(+), 17 deletions(-)<br><br></pre><pre class=3D"b=
locks" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">g=
it pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/17/2417/2</=
pre><pre style=3D"font-family: monospace,monospace; white-space: pre-wrap;"=
><span>diff --git a/src/openvpn/forward=2Ec b/src/openvpn/forward=2Ec</span=
><br><span>index 12ba552=2E=2Efb2402b 100644</span><br><span>--- a/src/open=
vpn/forward=2Ec</span><br><span>+++ b/src/openvpn/forward=2Ec</span><br><sp=
an>@@ -1931,7 +1931,7 @@</span><br><span> #else</span><br><span>         if=
 (c-&gt;c1=2Etuntap-&gt;backend_driver =3D=3D DRIVER_AFUNIX)</span><br><spa=
n>         {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-         =
   size =3D write_tun_afunix(c-&gt;c1=2Etuntap, BPTR(&amp;c-&gt;c2=2Eto_tun=
), BLEN(&amp;c-&gt;c2=2Eto_tun));</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+            size =3D write_tun_afunix(c-&gt;c1=2Etuntap, BPTR=
(&amp;c-&gt;c2=2Eto_tun), BLENZ(&amp;c-&gt;c2=2Eto_tun));</span><br><span> =
        }</span><br><span>         else</span><br><span>         {</span><b=
r><span>diff --git a/src/openvpn/tun_afunix=2Ec b/src/openvpn/tun_afunix=2E=
c</span><br><span>index 155bf8d=2E=2Ed6ec66a 100644</span><br><span>--- a/s=
rc/openvpn/tun_afunix=2Ec</span><br><span>+++ b/src/openvpn/tun_afunix=2Ec<=
/span><br><span>@@ -48,11 +48,6 @@</span><br><span> #include &lt;stdlib=2Eh=
&gt;</span><br><span> </span><br><span> </span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-#if defined(__GNUC__) || defined(__clang__)</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-#pragma GCC diagnostic push</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-#pragma GCC diagnostic ignor=
ed &quot;-Wsign-conversion&quot;</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-#endif</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</sp=
an><br><span> static void</span><br><span> tun_afunix_exec_child(const char=
 *dev_node, struct tuntap *tt, const struct env_set *env)</span><br><span> =
{</span><br><span>@@ -69,7 +64,7 @@</span><br><span> </span><br><span>     =
/* exit when executing fails to easier spot errors here and treat this</spa=
n><br><span>      * command like an external script */</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-    int flags =3D S_NOWAITPID | S_SCRIPT |=
 S_FATAL;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    unsign=
ed int flags =3D S_NOWAITPID | S_SCRIPT | S_FATAL;</span><br><span>     tt-=
&gt;afunix=2Echildprocess =3D openvpn_execve_check(&amp;argv, env, flags, m=
sgprefix);</span><br><span>     if (!openvpn_waitpid_check(tt-&gt;afunix=2E=
childprocess, msgprefix, M_WARN))</span><br><span>     {</span><br><span>@@=
 -151,7 +146,7 @@</span><br><span> }</span><br><span> </span><br><span> ssi=
ze_t</span><br><span style=3D"color: hsl(0, 100%, 40%);">-write_tun_afunix(=
struct tuntap *tt, const uint8_t *buf, int len)</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+write_tun_afunix(struct tuntap *tt, const uint8=
_t *buf, size_t len)</span><br><span> {</span><br><span>     const char *ms=
g =3D &quot;ERROR: failure during write to AF_UNIX socket: &quot;;</span><b=
r><span>     if (!openvpn_waitpid_check(tt-&gt;afunix=2Echildprocess, msg, =
M_WARN))</span><br><span>@@ -164,7 +159,7 @@</span><br><span> }</span><br><=
span> </span><br><span> ssize_t</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-read_tun_afunix(struct tuntap *tt, uint8_t *buf, int len)</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+read_tun_afunix(struct tunt=
ap *tt, uint8_t *buf, size_t len)</span><br><span> {</span><br><span>     c=
onst char *msg =3D &quot;ERROR: failure during read from AF_UNIX socket: &q=
uot;;</span><br><span>     if (!openvpn_waitpid_check(tt-&gt;afunix=2Echild=
process, msg, M_WARN))</span><br><span>@@ -177,10 +172,6 @@</span><br><span=
>     return read(tt-&gt;fd, buf, len);</span><br><span> }</span><br><span>=
 </span><br><span style=3D"color: hsl(0, 100%, 40%);">-#if defined(__GNUC__=
) || defined(__clang__)</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-#pragma GCC diagnostic pop</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-#endif</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><=
br><span> #else  /* ifndef WIN32 */</span><br><span> </span><br><span> // c=
ppcheck-suppress-begin constParameterPointer ; stubs</span><br><span>@@ -19=
9,14 +190,14 @@</span><br><span> }</span><br><span> </span><br><span> ssize=
_t</span><br><span style=3D"color: hsl(0, 100%, 40%);">-write_tun_afunix(st=
ruct tuntap *tt, const uint8_t *buf, int len)</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+write_tun_afunix(struct tuntap *tt, const uint8_t=
 *buf, size_t len)</span><br><span> {</span><br><span>     /* should never =
be called as open_tun_afunix always fails */</span><br><span>     ASSERT(0)=
;</span><br><span> }</span><br><span> </span><br><span> ssize_t</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-read_tun_afunix(struct tuntap *tt=
, uint8_t *buf, int len)</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+read_tun_afunix(struct tuntap *tt, uint8_t *buf, size_t len)</span><br=
><span> {</span><br><span>     /* should never be called as open_tun_afunix=
 always fails */</span><br><span>     ASSERT(0);</span><br><span>diff --git=
 a/src/openvpn/tun_afunix=2Eh b/src/openvpn/tun_afunix=2Eh</span><br><span>=
index 5307e31=2E=2Eab1ab66 100644</span><br><span>--- a/src/openvpn/tun_afu=
nix=2Eh</span><br><span>+++ b/src/openvpn/tun_afunix=2Eh</span><br><span>@@=
 -43,12 +43,12 @@</span><br><span> /**</span><br><span>  * Writes a packet =
to a AF_UNIX based tun device=2E</span><br><span>  */</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-ssize_t write_tun_afunix(struct tuntap *tt,=
 const uint8_t *buf, int len);</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+ssize_t write_tun_afunix(struct tuntap *tt, const uint8_t *buf, =
size_t len);</span><br><span> </span><br><span> /**</span><br><span>  * Rea=
ds a packet from a AF_UNIX based tun device=2E</span><br><span>  */</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-ssize_t read_tun_afunix(struc=
t tuntap *tt, uint8_t *buf, int len);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+ssize_t read_tun_afunix(struct tuntap *tt, uint8_t *buf, =
size_t len);</span><br><span> </span><br><span> #endif /* AFUNIX_TUN_H */</=
span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2417?usp=3Demail">change 2417</a>=2E To unsubscribe, or for hel=
p writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/set=
tings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://sch=
ema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http=
://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2417?usp=3Demail"/><meta itemprop=3D"name" con=
tent=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Mes=
sageType: newpatchset </div>
<div style=3D"display:none"> Gerrit-Project: o=
penvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<di=
v style=3D"display:none"> Gerrit-Change-Id: I915468068e24d0c8cba96926ac2257=
815f68d5a9 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2417 <=
/div>
<div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"=
display:none"> Gerrit-Owner: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&=
gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;a=
rne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Re=
viewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div styl=
e=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esour=
ceforge=2Enet&gt; </div>

</body></html>
--b9hZl5Dop7k=--


--===============1199110347360442854==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1199110347360442854==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1199110347360442854==--

