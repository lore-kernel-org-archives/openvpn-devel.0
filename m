Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3E52606A325
	for <openvpn-devel@archiver.kernel.org>; Thu, 10 Dec 2026 22:15:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Xtgl96Yg;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=nJmdp5Pa;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=LhF2T1Sq;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=LfI95nSw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=ArwMw0L+TLWSri2LHJZhslTEbgIX9a0B90FTcsXHznQ=; b=Xtgl96YgZIXZH5iQIpHZEILZv9
	Dl6OTyyVRKjzwoLk47jEV2fBvyA4I7Ji1x9/VJO39Q3yX5MotXMT1cleqwBwAXV0dyR1GAST+g5Nd
	sCKJ2SOOQLKGXywiwNM0M7TgI8g4CFKUOQ3L0jUGnlyXINNEc+wljfbxek9pemBfLb0w=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xbmPr-000000000Tt-2LuL;
	Thu, 10 Dec 2026 22:15:07 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xbmPp-000000000Tm-2gBM
 for openvpn-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 22:15:05 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=dhTav3MkJFZV4Ypyt1LW6MLojRA4rI9Ec/aLY7/Iw2I=; b=nJmdp5Paq8XRR4BPE2rxlStRkD
 4bGOEsPlXocWMhhnCmumXHWJ2isBlvG3QwQtEKrinJ+Cmh2yyhPQeBGe1W72xBIN0mK4NkJn6QTUm
 INrRKecliNw+CoMog5l7CQSQ+Mh268h0KRBGjq+7wPxZaGZiZhiq3etcs4Vu1+THd1ag=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=dhTav3MkJFZV4Ypyt1LW6MLojRA4rI9Ec/aLY7/Iw2I=; b=LhF2T1Sqm9sFhJtVqcwAb/iUmr
 1bOuYcXPWGrW3XuZDNFjLLd4CRMkAKBW966zpat53/leHLZp2RSUlutN1100QjR3BhHPg54aPFHfO
 xf552ZQq07KL/Gw3e6dKGHxF7EsEXx8LJQhnYYgMNd/Oc+JlWaXyikpJunULAQHBpg/I=;
Received: from mail-wr1-f50.google.com ([209.85.221.50])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xbmPm-000000007Wo-2dEa for openvpn-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 22:15:05 +0000
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-4c4b8e58cfeso181870f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 10 Dec 2026 14:15:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796940896; x=1797545696; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=dhTav3MkJFZV4Ypyt1LW6MLojRA4rI9Ec/aLY7/Iw2I=;
 b=LfI95nSwcdFWELhgT6+0+bBNd6djM9nBjJ9TGdNftVnuZxX1RP3GWq8AQx8gUz6k5H
 XbMUH5iP/omWibRmeAm23tONk8aZ3HAJ2nPurkXUb7H7qehKdMJ0ZuWvJ0ULgdjOS6Uq
 61DnFXAvZ7RFOCoZhuKYhSWvMOVoiPDDTy7r+Qg6aKFwCV1HSM68J/eGXo7KbXPlceG4
 r/e4WkUqr2e7N1ymQzvMwyi0F/xPOGDjQWBhSVMiV10nWvoKUZRYkmE5JzXb48UhirL5
 HSEl+IKUuBtIe3+Q6Vy3864Fs/Lae+UYk7ONL6I0K/m95iQDHlBCgIK0KrXl6cKuR5Wg
 s3bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796940896; x=1797545696;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dhTav3MkJFZV4Ypyt1LW6MLojRA4rI9Ec/aLY7/Iw2I=;
 b=ExPJxlQtxZdskdV11O9J6t0ZgcRgW4MfvceVPvCSxCwXWoVPj1z2TexsOUo4BWIHuu
 f3tbnLYNSw1uwAfeep5vqW5MsbNuvwYsPIxhDmKmZydHA/C/i0Go9xkxVBlnpudFMt+Q
 kXVT6VcSL1e7k7VK7K27Lds26wpv/QgxCSQHHIx5BxXrEc4mIol/BH0jXLQj4tNyJtuc
 W3U8uFFY1+w0kSDaMEUa68Us7Mg/sesQVVzhj5tVkbrE0RbngRD4iu/WFhErZLAuOdQD
 BkoBqCDE1z4AONMdCxeasnlF1OmBckL3A7TZpe8MDdUATSqo2t6y85/woM58O6ldPpTR
 VzFw==
X-Gm-Message-State: AB4q+uGPpik8GrIRKsRKhFf10GSPaJGbzwNkv9Gq95hklGxT8kJBE7Hc
 O98Fu9k2Uvego2qfcFEng5WMLkP40T4/bGoi08QKIZk52X6Uu3FYZ4F6g2vUccOol+qWEbWXk0N
 WXuey/Zw1aRIseH0CiAErTpxabHJNafgVX3fGso83JMuJ5qRSGP+A8fv5Mf+ECINgMz1pcqEPGk
 vAF/d6HQ==
X-Gm-Gg: AZFdTZdkvxmb44+19c4RkVnBe3EJwwD6dGivTgTs5qzpbBw3UqTSbYho//p4jHDwU9V
 eYknNgscpzIFGRakmq9OZ2kA6orf4AS4N5I53Np7+bJGxUezu52Uqbos6f9mc+lJVkTwElcil/O
 mDMzllqyLxUVpjYFUOdvgeRd8l/ItkF6mTyqEteRjmltjqg1NQXddHOXCkNwLmzxVT/RmysS31+
 rFq17TsONeZoDuJ8Ku3PIQTJxN6xjYgNfUfV5Zw90gdgVQoXa5oKkmgGT4uVLbReKX7XUzLp9Vk
 u49hA4UUUgTFZaCS1S6x5BU8h+qcXBbhpXvEnxGx7DkVEiaNRTQLxLg8JP0XUTWNmEuwzVltFgu
 wU2oFqvdTuTWkxOO9DKwfTCz16eGUfDyiqmxEDDubAZOvVc3o34HSRk4qYMBym2fF3oq2QwN37d
 SAdS5B0B4yiyjUJJg2VMDbS/rlxM84pG+PVkYzS7pJkamOToJGpUEsYxPtFwLOS87boqv28O0oy
 D3Yy73T6P9iOropf8SzCM5njeeOsQvUqdb1fh7uw7IytgZul4qdb9uVi4/sJsBH4YKAvavd0p7N
 ggZz6lgP9+izsGJ3BYQxx8DRFqUfhhgzOg6TdFWD36IRY0+c6luWj8O7LlgNbs2cW4rlpvj5n1o
 eMjtgvV/9lzvKtCx0Sjv9SDs3tq4rzzZEu5g/h93wLQKbWVs/gATA1GJIH+pim7N0C6zODXJ5co
 4Hg8CsZoZseUkhoZur
X-Received: by 2002:a05:6000:45c1:b0:4e1:d343:2127 with SMTP id
 ffacd0b85a97d-4e33afbe2bemr677463f8f.4.1796940895716; 
 Thu, 10 Dec 2026 14:14:55 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e33f5f9596sm1114659f8f.7.2026.12.10.14.14.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 14:14:55 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 10 Dec 2026 22:14:55 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I915468068e24d0c8cba96926ac2257815f68d5a9
X-Gerrit-Change-Number: 2417
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2417?usp=email>
X-Gerrit-Commit: 8dee2e019da9ff12d9f695221bfce3e667cd86a6
References: <gerrit.1796940890000.I915468068e24d0c8cba96926ac2257815f68d5a9@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2OTQwODkwMDAwLkk5MTU0NjgwNjhlMjRkMGM4Y2JhOTY5MjZhYzIyNTc4MTVmNjhkNWE5QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <5bacfdbd3edf37c1af74c8c6f9430aa3e2e02cd3-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xbmPm-000000007Wo-2dEa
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
From: "Frank Lichtenheld \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: frank@lichtenheld.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Frank Lichtenheld \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============4545088985763176061=="
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4545088985763176061==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="Mjx25ZZEA9U="; charset=UTF-8

--Mjx25ZZEA9U=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2417?usp=3Demail

to review the following change=2E
=


Change subject: tun_afunix: Use size_t for read/write to avoid warnings
=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

tun_afunix: U=
se size_t for read/write to avoid warnings

This removes warnings from tun_=
afunix=2Ec but adds one
to forward=2Ec in the read case=2E But payload_size=
 is the
final boss of the conversion fixes=2E=2E=2E

Change-Id: I915468068e=
24d0c8cba96926ac2257815f68d5a9
Signed-off-by: Frank Lichtenheld <frank@lich=
tenheld=2Ecom>
---
M src/openvpn/forward=2Ec
M src/openvpn/tun_afunix=2Ec
M=
 src/openvpn/tun_afunix=2Eh
3 files changed, 8 insertions(+), 17 deletions(=
-)



  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/17=
/2417/1

diff --git a/src/openvpn/forward=2Ec b/src/openvpn/forward=2Ec
ind=
ex 12ba552=2E=2Efb2402b 100644
--- a/src/openvpn/forward=2Ec
+++ b/src/open=
vpn/forward=2Ec
@@ -1931,7 +1931,7 @@
 #else
         if (c->c1=2Etuntap->b=
ackend_driver =3D=3D DRIVER_AFUNIX)
         {
-            size =3D write_=
tun_afunix(c->c1=2Etuntap, BPTR(&c->c2=2Eto_tun), BLEN(&c->c2=2Eto_tun));
+=
            size =3D write_tun_afunix(c->c1=2Etuntap, BPTR(&c->c2=2Eto_tun)=
, BLENZ(&c->c2=2Eto_tun));
         }
         else
         {
diff --git a=
/src/openvpn/tun_afunix=2Ec b/src/openvpn/tun_afunix=2Ec
index 155bf8d=2E=
=2Ed6ec66a 100644
--- a/src/openvpn/tun_afunix=2Ec
+++ b/src/openvpn/tun_af=
unix=2Ec
@@ -48,11 +48,6 @@
 #include <stdlib=2Eh>
 
 
-#if defined(__GNUC_=
_) || defined(__clang__)
-#pragma GCC diagnostic push
-#pragma GCC diagnost=
ic ignored "-Wsign-conversion"
-#endif
-
 static void
 tun_afunix_exec_chil=
d(const char *dev_node, struct tuntap *tt, const struct env_set *env)
 {
@@=
 -69,7 +64,7 @@
 
     /* exit when executing fails to easier spot errors h=
ere and treat this
      * command like an external script */
-    int flag=
s =3D S_NOWAITPID | S_SCRIPT | S_FATAL;
+    unsigned int flags =3D S_NOWAI=
TPID | S_SCRIPT | S_FATAL;
     tt->afunix=2Echildprocess =3D openvpn_execv=
e_check(&argv, env, flags, msgprefix);
     if (!openvpn_waitpid_check(tt->=
afunix=2Echildprocess, msgprefix, M_WARN))
     {
@@ -151,7 +146,7 @@
 }
 
=
 ssize_t
-write_tun_afunix(struct tuntap *tt, const uint8_t *buf, int len)
=
+write_tun_afunix(struct tuntap *tt, const uint8_t *buf, size_t len)
 {
   =
  const char *msg =3D "ERROR: failure during write to AF_UNIX socket: ";
  =
   if (!openvpn_waitpid_check(tt->afunix=2Echildprocess, msg, M_WARN))
@@ -=
164,7 +159,7 @@
 }
 
 ssize_t
-read_tun_afunix(struct tuntap *tt, uint8_t *=
buf, int len)
+read_tun_afunix(struct tuntap *tt, uint8_t *buf, size_t len)=

 {
     const char *msg =3D "ERROR: failure during read from AF_UNIX socke=
t: ";
     if (!openvpn_waitpid_check(tt->afunix=2Echildprocess, msg, M_WAR=
N))
@@ -177,10 +172,6 @@
     return read(tt->fd, buf, len);
 }
 
-#if defi=
ned(__GNUC__) || defined(__clang__)
-#pragma GCC diagnostic pop
-#endif
-
 =
#else  /* ifndef WIN32 */
 
 // cppcheck-suppress-begin constParameterPoint=
er ; stubs
@@ -199,14 +190,14 @@
 }
 
 ssize_t
-write_tun_afunix(struct tun=
tap *tt, const uint8_t *buf, int len)
+write_tun_afunix(struct tuntap *tt, =
const uint8_t *buf, size_t len)
 {
     /* should never be called as open_t=
un_afunix always fails */
     ASSERT(0);
 }
 
 ssize_t
-read_tun_afunix(st=
ruct tuntap *tt, uint8_t *buf, int len)
+read_tun_afunix(struct tuntap *tt,=
 uint8_t *buf, size_t len)
 {
     /* should never be called as open_tun_af=
unix always fails */
     ASSERT(0);
diff --git a/src/openvpn/tun_afunix=2E=
h b/src/openvpn/tun_afunix=2Eh
index 5307e31=2E=2Eab1ab66 100644
--- a/src/=
openvpn/tun_afunix=2Eh
+++ b/src/openvpn/tun_afunix=2Eh
@@ -43,12 +43,12 @@=

 /**
  * Writes a packet to a AF_UNIX based tun device=2E
  */
-ssize_t wr=
ite_tun_afunix(struct tuntap *tt, const uint8_t *buf, int len);
+ssize_t wr=
ite_tun_afunix(struct tuntap *tt, const uint8_t *buf, size_t len);
 
 /**
 =
 * Reads a packet from a AF_UNIX based tun device=2E
  */
-ssize_t read_tun=
_afunix(struct tuntap *tt, uint8_t *buf, int len);
+ssize_t read_tun_afunix=
(struct tuntap *tt, uint8_t *buf, size_t len);
 
 #endif /* AFUNIX_TUN_H */=

 

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2417?usp=
=3Demail
To unsubscribe, or for help writing mail filters, visit https://ge=
rrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newchange
Ge=
rrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I915468068e24=
d0c8cba96926ac2257815f68d5a9
Gerrit-Change-Number: 2417
Gerrit-PatchSet: 1
=
Gerrit-Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: =
Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn=
-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-open=
vpn@rfc2549=2Eorg>

--Mjx25ZZEA9U=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Frank Lichtenheld would like =
Arne Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2417?usp=3Demail">View Change</a><=
/p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-s=
pace: pre-wrap;">tun_afunix: Use size_t for read/write to avoid warnings<br=
><br>This removes warnings from tun_afunix=2Ec but adds one<br>to forward=
=2Ec in the read case=2E But payload_size is the<br>final boss of the conve=
rsion fixes=2E=2E=2E<br><br>Change-Id: I915468068e24d0c8cba96926ac2257815f6=
8d5a9<br>Signed-off-by: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt;<b=
r>---<br>M src/openvpn/forward=2Ec<br>M src/openvpn/tun_afunix=2Ec<br>M src=
/openvpn/tun_afunix=2Eh<br>3 files changed, 8 insertions(+), 17 deletions(-=
)<br><br></pre><pre class=3D"blocks" style=3D"font-family: monospace,monosp=
ace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/op=
envpn refs/changes/17/2417/1</pre><pre style=3D"font-family: monospace,mono=
space; white-space: pre-wrap;"><span>diff --git a/src/openvpn/forward=2Ec b=
/src/openvpn/forward=2Ec</span><br><span>index 12ba552=2E=2Efb2402b 100644<=
/span><br><span>--- a/src/openvpn/forward=2Ec</span><br><span>+++ b/src/ope=
nvpn/forward=2Ec</span><br><span>@@ -1931,7 +1931,7 @@</span><br><span> #el=
se</span><br><span>         if (c-&gt;c1=2Etuntap-&gt;backend_driver =3D=3D=
 DRIVER_AFUNIX)</span><br><span>         {</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-            size =3D write_tun_afunix(c-&gt;c1=2Etunta=
p, BPTR(&amp;c-&gt;c2=2Eto_tun), BLEN(&amp;c-&gt;c2=2Eto_tun));</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+            size =3D write_tun_=
afunix(c-&gt;c1=2Etuntap, BPTR(&amp;c-&gt;c2=2Eto_tun), BLENZ(&amp;c-&gt;c2=
=2Eto_tun));</span><br><span>         }</span><br><span>         else</span=
><br><span>         {</span><br><span>diff --git a/src/openvpn/tun_afunix=
=2Ec b/src/openvpn/tun_afunix=2Ec</span><br><span>index 155bf8d=2E=2Ed6ec66=
a 100644</span><br><span>--- a/src/openvpn/tun_afunix=2Ec</span><br><span>+=
++ b/src/openvpn/tun_afunix=2Ec</span><br><span>@@ -48,11 +48,6 @@</span><b=
r><span> #include &lt;stdlib=2Eh&gt;</span><br><span> </span><br><span> </s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-#if defined(__GNUC__) ||=
 defined(__clang__)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#p=
ragma GCC diagnostic push</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-#pragma GCC diagnostic ignored &quot;-Wsign-conversion&quot;</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-#endif</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-</span><br><span> static void</span><br><span> =
tun_afunix_exec_child(const char *dev_node, struct tuntap *tt, const struct=
 env_set *env)</span><br><span> {</span><br><span>@@ -69,7 +64,7 @@</span><=
br><span> </span><br><span>     /* exit when executing fails to easier spot=
 errors here and treat this</span><br><span>      * command like an externa=
l script */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    int fl=
ags =3D S_NOWAITPID | S_SCRIPT | S_FATAL;</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    unsigned int flags =3D S_NOWAITPID | S_SCRIPT | S=
_FATAL;</span><br><span>     tt-&gt;afunix=2Echildprocess =3D openvpn_execv=
e_check(&amp;argv, env, flags, msgprefix);</span><br><span>     if (!openvp=
n_waitpid_check(tt-&gt;afunix=2Echildprocess, msgprefix, M_WARN))</span><br=
><span>     {</span><br><span>@@ -151,7 +146,7 @@</span><br><span> }</span>=
<br><span> </span><br><span> ssize_t</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-write_tun_afunix(struct tuntap *tt, const uint8_t *buf, int =
len)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+write_tun_afuni=
x(struct tuntap *tt, const uint8_t *buf, size_t len)</span><br><span> {</sp=
an><br><span>     const char *msg =3D &quot;ERROR: failure during write to =
AF_UNIX socket: &quot;;</span><br><span>     if (!openvpn_waitpid_check(tt-=
&gt;afunix=2Echildprocess, msg, M_WARN))</span><br><span>@@ -164,7 +159,7 @=
@</span><br><span> }</span><br><span> </span><br><span> ssize_t</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-read_tun_afunix(struct tuntap *tt=
, uint8_t *buf, int len)</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+read_tun_afunix(struct tuntap *tt, uint8_t *buf, size_t len)</span><br=
><span> {</span><br><span>     const char *msg =3D &quot;ERROR: failure dur=
ing read from AF_UNIX socket: &quot;;</span><br><span>     if (!openvpn_wai=
tpid_check(tt-&gt;afunix=2Echildprocess, msg, M_WARN))</span><br><span>@@ -=
177,10 +172,6 @@</span><br><span>     return read(tt-&gt;fd, buf, len);</sp=
an><br><span> }</span><br><span> </span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-#if defined(__GNUC__) || defined(__clang__)</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-#pragma GCC diagnostic pop</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-#endif</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-</span><br><span> #else  /* ifndef WIN32 */</span><=
br><span> </span><br><span> // cppcheck-suppress-begin constParameterPointe=
r ; stubs</span><br><span>@@ -199,14 +190,14 @@</span><br><span> }</span><b=
r><span> </span><br><span> ssize_t</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-write_tun_afunix(struct tuntap *tt, const uint8_t *buf, int le=
n)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+write_tun_afunix(=
struct tuntap *tt, const uint8_t *buf, size_t len)</span><br><span> {</span=
><br><span>     /* should never be called as open_tun_afunix always fails *=
/</span><br><span>     ASSERT(0);</span><br><span> }</span><br><span> </spa=
n><br><span> ssize_t</span><br><span style=3D"color: hsl(0, 100%, 40%);">-r=
ead_tun_afunix(struct tuntap *tt, uint8_t *buf, int len)</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+read_tun_afunix(struct tuntap *tt, uin=
t8_t *buf, size_t len)</span><br><span> {</span><br><span>     /* should ne=
ver be called as open_tun_afunix always fails */</span><br><span>     ASSER=
T(0);</span><br><span>diff --git a/src/openvpn/tun_afunix=2Eh b/src/openvpn=
/tun_afunix=2Eh</span><br><span>index 5307e31=2E=2Eab1ab66 100644</span><br=
><span>--- a/src/openvpn/tun_afunix=2Eh</span><br><span>+++ b/src/openvpn/t=
un_afunix=2Eh</span><br><span>@@ -43,12 +43,12 @@</span><br><span> /**</spa=
n><br><span>  * Writes a packet to a AF_UNIX based tun device=2E</span><br>=
<span>  */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-ssize_t wri=
te_tun_afunix(struct tuntap *tt, const uint8_t *buf, int len);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+ssize_t write_tun_afunix(struct =
tuntap *tt, const uint8_t *buf, size_t len);</span><br><span> </span><br><s=
pan> /**</span><br><span>  * Reads a packet from a AF_UNIX based tun device=
=2E</span><br><span>  */</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-ssize_t read_tun_afunix(struct tuntap *tt, uint8_t *buf, int len);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+ssize_t read_tun_afunix(s=
truct tuntap *tt, uint8_t *buf, size_t len);</span><br><span> </span><br><s=
pan> #endif /* AFUNIX_TUN_H */</span><br></pre><p>To view, visit <a href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2417?usp=3Demail">change 2417</=
a>=2E To unsubscribe, or for help writing mail filters, visit <a href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div =
itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope item=
prop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=
=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2417?usp=3Demai=
l"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div sty=
le=3D"display:none"> Gerrit-MessageType: newchange </div>
<div style=3D"dis=
play:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Ger=
rit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I9=
15468068e24d0c8cba96926ac2257815f68d5a9 </div>
<div style=3D"display:none">=
 Gerrit-Change-Number: 2417 </div>
<div style=3D"display:none"> Gerrit-Patc=
hSet: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: Frank Lichtenheld=
 &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit=
-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div styl=
e=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esour=
ceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arn=
e Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--Mjx25ZZEA9U=--


--===============4545088985763176061==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4545088985763176061==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4545088985763176061==--

