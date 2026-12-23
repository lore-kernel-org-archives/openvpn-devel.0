Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 890A7606A333
	for <openvpn-devel@archiver.kernel.org>; Wed, 23 Dec 2026 00:34:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=aAhQXHY7;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Qt0dENcW;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=je9r/olw;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=hQYhJSSO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=M6wGn2gX5KNXhxf7GMTcY9wiEeouNjjudmI9tD5mGVo=; b=aAhQXHY7Zev1JWRuZW+xdHgQMp
	yBc0+cgbIXhSXW+I9D3c0Pzw2ucJL5qSdt09PPNlvDsyN2PlzBuvKgurrfOww/Y8eqFQ8fRTKL9yc
	afIqCukt6DPAYJhrbP2aC3FRVE6twYzje3d5NEdurc/OroOrFtm+3vyZQQ36QHdmzdC0=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xgAJP-000000001lr-0qdJ;
	Wed, 23 Dec 2026 00:34:35 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xgAJO-000000001lk-04HG
 for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 00:34:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=+nn2CVPUCKGStSuZY3uxj7P0kDHGioFu77g6EZ6MGiY=; b=Qt0dENcWAmQOPt10rHSiYFlQGZ
 lWReRKV28THhRWaQqLcA8etW9nJZiH+qF2foCIRpWJCLLGUX/Ru0gp7TaV31G9bRpSq4/ABWkFYEb
 VV6CekSNYWFTNOlp7DJsL7kYZgep4x5W3D24NCyAl6dMuCjSumY5bsNKRwNhavffuYrQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=+nn2CVPUCKGStSuZY3uxj7P0kDHGioFu77g6EZ6MGiY=; b=je9r/olwYBJ936VdS9XZvc1VdC
 ld0Qw1vSnvc5NPCdMWl0iysF227xuGZaFOHmOlwUEnNvhJrBW0iqxrFd/2ZYBNwyxtnzxtA512pRa
 Vg6a3QXEm4qwKswKHVjByyuncEwc/tu8zH+eGoqit3gEjSl+AKpgLGrqS97RHA/o7E+A=;
Received: from mail-wm1-f44.google.com ([209.85.128.44])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xgAJM-00000000399-1Va2 for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 00:34:33 +0000
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4bbd2c5931bso9120385e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 22 Dec 2026 16:34:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797986066; x=1798590866; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=+nn2CVPUCKGStSuZY3uxj7P0kDHGioFu77g6EZ6MGiY=;
 b=hQYhJSSOOLt+K+NtpZoGdhVJNuG9msa4ef7T/2B0rxIzWtpURtJot4Somx/gORPGI4
 uj1L3vQ/36ZJJLl+luaFbzuW1kZxZuQvJpmIF9vVoNyAzkWC3tkAJW4YbiFPP5WkMyYJ
 LmbaW5DzJ6YDxeb+oCy/dKiHZ2ITE+4M4oBdhkdCQJN6mXPV9Fefs/DJVPo04JOzBC4+
 J/T+inGtKR5gziBqwHQz4wEAw9RSQHvyambVyLrGBodovfWrRk6+fRf8iJLuaAV32CvZ
 m683MPsucupsx9f5R8pO0LCmbeT4FsFrU4YLI1bTFE7DZOpvaA0f4Y0f+e2CxcqUSBCY
 J2XQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797986066; x=1798590866;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+nn2CVPUCKGStSuZY3uxj7P0kDHGioFu77g6EZ6MGiY=;
 b=B94D+/CCvQqPM8SIQ0/LHL5r8ZzVwwuxSe7D22Jc0Zh5IFabqZ6cX/haRZECSFB3lK
 ZzbbuoVjD0FWnLhuf3NTH6upUAaO9WZ5EkdcjhkAculv/Abp/Id4PhWqXv2WTiMVmLvn
 Gloz7vmmHLJKIp6JIu6YNulqGOOufvPxCD3k3glp5Wd39B2Csq+lDbi8RJSpJlOPEs7m
 R/A0Hc262RKUDsk9IDAo394bI+VC8tDvGu3Ne+5GCHb68QLH4uljwgiyglXVU5Y6B6M/
 j3d0UfmVcITGfH1wP+kOkQyywSdY76od2wVv1CMl3xX23PYAGarfBYDw8bxw5YcfLHgs
 87dg==
X-Gm-Message-State: AB4q+uExmhXWqzCg4D7X7jaenrl00vXh+bx7n5nxcAJ0cqXToyCqp+1S
 alL1OyyvFn0p4CZGKKsefI05yO/xrFJDqt1u1f4tCZCgGPhufdu0MZkCUhWosQ2MBb2/RNhk1fO
 UkiAVXJdbcspcPoukxa6R4h/k42HV8d8GlWFznZVs/BghscDs9SXVAr/xUMG42lVBrXR9/4O2i1
 HtzE2Xyg==
X-Gm-Gg: AZFdTZf3OfxA9hDyL9GoHI1f0IeXn2NLLLfbvjpZEJWfMvtW2E8sPEXJavsrQo7om8L
 B8fshtU/9Tpq2N6flLmpWyo4ipHHa0tqFGe5Wtl9VputeTiGXUvWBGHs6w3vhkrJkj0alD0fztb
 zTHHCC6FmB2Mhz8pj3aStSyJDPwSCehXXkyJti6M6qtc2N+sC9na3dqduPn0VAeylXT8iweWdoN
 IMCeJ1qzvy+wL4X97s9Ush6Lld2QIP0ds0Teq5hxrY8YYiVcJ76Kznuu0aM6F0QMYT1BfakmuW/
 8k+ehAfrZD9BsUtNLajvxFoG5xAzY5t0DHTGRudRxj3qe/kKoo1H+ABv3nNoicEg4Y9ONODjGGF
 +/WwvLVJGuvAJ0SWdfcbr6Jo8GjFI3leO+i3q4UuKqLZHcLVhWm38I8d16125NFX97oW/dA2ecy
 igwzfRkv+Zv3Mk6VgCNh2nC2q7VobwzQu7AZvKLK942n3wwJjpOb55du5yrjDU2nG2mGqbX43Mn
 WUz6YMLj4Z/gIecVaxo2UoFEsDlduU+QpY0V1CaMEaMg2qMLchakrOAcskiZuvpZIMu9oC3r1Yt
 B7CUj9f2tMstbgDw5V36XwePDSlTK5PDIdjGGr4df2hXiwl30PDxAOv2H4awRWzdQ8cSb3BsDmg
 JQ2mrZQ9kweEWl2bU+5ZrgBalirrnKc4eLD7aAyKFhK054B3orvGSm7z9PpgjzC7OTdAyH71mqG
 eTpHJjiTFkTeIRbOz7GQcwDaZz90e8usM2kIv1LA==
X-Received: by 2002:a05:600c:470d:b0:4bd:96bb:ce59 with SMTP id
 5b1f17b1804b1-4bdcf8e3af8mr69232045e9.26.1797986065513; 
 Tue, 22 Dec 2026 16:34:25 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda46d19f1sm160240335e9.2.2026.12.22.16.34.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 16:34:25 -0800 (PST)
X-Google-Original-From: "Herman Semenoff (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 23 Dec 2026 00:34:24 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Ida88fd08fbe4ffb1dd9438698e878c9e33b95444
X-Gerrit-Change-Number: 2470
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2470?usp=email>
X-Gerrit-Commit: 9a72539e39679a7f8b43e2e7323c44cb8a227643
References: <gerrit.1797986063000.Ida88fd08fbe4ffb1dd9438698e878c9e33b95444@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3OTg2MDYzMDAwLklkYTg4ZmQwOGZiZTRmZmIxZGQ5NDM4Njk4ZTg3OGM5ZTMzYjk1NDQ0QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <769aeea243e3ebf9eb7af2ca471d778bd0e759c7-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xgAJM-00000000399-1Va2
Subject: [Openvpn-devel] [M] Change in openvpn[master]: Reduce idle and peak
 RSS memory usage by deferring TLS/netlink alloca...
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Herman Semenoff \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: arne-openvpn@rfc2549.org, openvpn-devel@lists.sourceforge.net
Cc: "Herman Semenoff \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============2602435965377572706=="
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2602435965377572706==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="FGSSKRa+ZK4="; charset=UTF-8

--FGSSKRa+ZK4=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2470?usp=3Demail

to review the following change=2E
=


Change subject: Reduce idle and peak RSS memory usage by deferring TLS/ne=
tlink allocations
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E

Reduce idle and peak RSS memory usage by deferring TLS/netlink allocat=
ions

Reduce OpenVPN's idle and peak private memory usage (RssAnon/VmData/V=
mHWM)
on memory-constrained systems (e=2Eg=2E, OpenWrt / musl / mbedTLS) wi=
thout
changing compile flags or disabling features:

- ssl: defer key_state=
_ssl_init(), key_src allocation, and
  plaintext_read_buf from key_state_in=
it() to session_move_pre_start() so
  idle S_INITIAL sessions (e=2Eg=2E, TM=
_INITIAL after promotion) do not hold
  an unused mbedTLS SSL context (~44 =
KiB)=2E Free key_src immediately after
  key generation and release ks_lame=
 plaintext buffers on soft reset
  (keeping ks_lame->ks_ssl until key_state=
_free())=2E
- networking_sitnl: allocate the 16 KiB netlink reply buffer in=

  sitnl_send() via calloc/free instead of on the main thread stack so musl=

  returns the temporary 16 KiB mmap directly to the kernel instead of
  pe=
rmanently faulting 4 stack pages=2E

Measured 3-run median on OpenWrt 24=2E=
10=2E5 (mipsel_24kc, musl, mbedTLS):
- Idle RssAnon: 320 kB -> 276 kB (-44 =
kB / -13=2E8%)
- Idle VmData:  316 kB -> 248 kB (-68 kB / -21=2E5%)
- Peak =
RssAnon: 320 kB -> 280 kB (-40 kB / -12=2E5%)
- Peak VmData:  316 kB -> 264=
 kB (-52 kB / -16=2E5%)
- Peak VmHWM:   1988 kB -> 1948 kB (-40 kB)

Change=
-Id: Ida88fd08fbe4ffb1dd9438698e878c9e33b95444
---
M src/openvpn/networking=
_sitnl=2Ec
M src/openvpn/ssl=2Ec
2 files changed, 37 insertions(+), 17 dele=
tions(-)



  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/chan=
ges/70/2470/1

diff --git a/src/openvpn/networking_sitnl=2Ec b/src/openvpn/=
networking_sitnl=2Ec
index af4ed27=2E=2Eecdbb9a 100644
--- a/src/openvpn/ne=
tworking_sitnl=2Ec
+++ b/src/openvpn/networking_sitnl=2Ec
@@ -260,7 +260,8 =
@@
     struct sockaddr_nl nladdr;
     struct nlmsgerr *err;
     struct n=
lmsghdr *h;
-    char buf[1024 * 16];
+    const size_t buf_size =3D 1024 *=
 16;
+    char *buf =3D NULL;
     struct iovec iov =3D {
         =2Eiov_b=
ase =3D payload,
         =2Eiov_len =3D payload->nlmsg_len,
@@ -318,7 +319=
,12 @@
     }
 
     /* prepare buffer to store RTNL replies */
-    memset=
(buf, 0, sizeof(buf));
+    buf =3D calloc(1, buf_size);
+    if (!buf)
+  =
  {
+        ret =3D -ENOMEM;
+        goto out;
+    }
     iov=2Eiov_base=
 =3D buf;
 
     while (1)
@@ -328,7 +334,7 @@
          * using it again
 =
         */
         msg(D_RTNL, "%s: checking for received messages", __fu=
nc__);
-        iov=2Eiov_len =3D sizeof(buf);
+        iov=2Eiov_len =3D b=
uf_size;
         ssize_t rcv_len =3D recvmsg(fd, &nlmsg, 0);
         msg(=
D_RTNL, "%s: rtnl: received %zd bytes", __func__, rcv_len);
         if (rc=
v_len < 0)
@@ -465,6 +471,7 @@
         }
     }
 out:
+    free(buf);
    =
 close(fd);
 
     return ret;
diff --git a/src/openvpn/ssl=2Ec b/src/openv=
pn/ssl=2Ec
index 86543e8=2E=2Ea7b865c 100644
--- a/src/openvpn/ssl=2Ec
+++ =
b/src/openvpn/ssl=2Ec
@@ -834,12 +834,6 @@
 
     CLEAR(*ks);
 
-    /*
-  =
   * Build TLS object that reads/writes ciphertext
-     * to/from memory B=
IOs=2E
-     */
-    key_state_ssl_init(&ks->ks_ssl, session->opt->ssl_ctx,=
 session->opt->server, session);
-
     /* Set control-channel initiation m=
ode */
     ks->initial_opcode =3D session->initial_opcode;
     session->i=
nitial_opcode =3D P_CONTROL_SOFT_RESET_V1;
@@ -857,9 +851,6 @@
         ses=
sion->key_id =3D 1;
     }
 
-    /* allocate key source material object */=

-    ALLOC_OBJ_CLEAR(ks->key_src, struct key_source2);
-
     /* allocate =
reliability objects */
     ALLOC_OBJ_CLEAR(ks->send_reliable, struct relia=
ble);
     ALLOC_OBJ_CLEAR(ks->rec_reliable, struct reliable);
@@ -867,7 +8=
58,6 @@
     ALLOC_OBJ_CLEAR(ks->lru_acks, struct reliable_ack);
 
     /* =
allocate buffers */
-    ks->plaintext_read_buf =3D alloc_buf(TLS_CHANNEL_B=
UF_SIZE);
     ks->plaintext_write_buf =3D alloc_buf(TLS_CHANNEL_BUF_SIZE);=

     ks->ack_write_buf =3D alloc_buf(BUF_SIZE(&session->opt->frame));
    =
 reliable_init(ks->send_reliable, BUF_SIZE(&session->opt->frame),
@@ -932,8=
 +922,11 @@
     free(ks->lru_acks);
     if (ks->key_src)
     {
+        =
if (ks->key_src)
+    {
         secure_memzero(ks->key_src, sizeof(*ks->ke=
y_src));
     }
+    }
     free(ks->key_src);
 
     packet_id_free(&ks->c=
rypto_options=2Epacket_id);
@@ -1630,7 +1623,15 @@
     ks->state =3D S_GEN=
ERATED_KEYS;
 
 cleanup:
-    secure_memzero(ks->key_src, sizeof(*ks->key_s=
rc));
+    if (ks->key_src)
+    {
+        if (ks->key_src)
+    {
+      =
  secure_memzero(ks->key_src, sizeof(*ks->key_src));
+    }
+        free(k=
s->key_src);
+        ks->key_src =3D NULL;
+    }
     return ret;
 }
 
@@=
 -1829,6 +1830,8 @@
     ks->must_die =3D now + session->opt->transition_wi=
ndow;    /* remaining lifetime of old key */
     key_state_free(ks_lame, f=
alse);
     *ks_lame =3D *ks;
+    free_buf(&ks_lame->plaintext_read_buf);
=
+    free_buf(&ks_lame->plaintext_write_buf);
 
     key_state_init(session=
, ks);
     ks->session_id_remote =3D ks_lame->session_id_remote;
@@ -2286,=
7 +2289,10 @@
 
 error:
     msg(D_TLS_ERRORS, "TLS Error: Key Method #2 wr=
ite failed");
-    secure_memzero(ks->key_src, sizeof(*ks->key_src));
+    =
if (ks->key_src)
+    {
+        secure_memzero(ks->key_src, sizeof(*ks->ke=
y_src));
+    }
     return false;
 }
 
@@ -2506,7 +2512,10 @@
 
 error:
  =
   ks->authenticated =3D KS_AUTH_FALSE;
-    secure_memzero(ks->key_src, si=
zeof(*ks->key_src));
+    if (ks->key_src)
+    {
+        secure_memzero(k=
s->key_src, sizeof(*ks->key_src));
+    }
     if (up)
     {
         secu=
re_memzero(up, sizeof(*up));
@@ -2536,7 +2545,7 @@
  * @return if the state=
 change was succesful
  */
 static bool
-session_move_pre_start(const struc=
t tls_session *session, struct key_state *ks,
+session_move_pre_start(struc=
t tls_session *session, struct key_state *ks,
                        bool =
skip_initial_send)
 {
     struct buffer *buf =3D reliable_get_buf_output_s=
equenced(ks->send_reliable);
@@ -2545,6 +2554,10 @@
         return false;
=
     }
 
+    key_state_ssl_init(&ks->ks_ssl, session->opt->ssl_ctx, sessio=
n->opt->server, session);
+    ALLOC_OBJ_CLEAR(ks->key_src, struct key_sour=
ce2);
+    ks->plaintext_read_buf =3D alloc_buf(TLS_CHANNEL_BUF_SIZE);
+
  =
   ks->initial =3D now;
     ks->must_negotiate =3D now + session->opt->han=
dshake_window;
     ks->auth_deferred_expire =3D now + auth_deferred_expire=
_window(session->opt);

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c=
/openvpn/+/2470?usp=3Demail
To unsubscribe, or for help writing mail filter=
s, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-Messag=
eType: newchange
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Chang=
e-Id: Ida88fd08fbe4ffb1dd9438698e878c9e33b95444
Gerrit-Change-Number: 2470
=
Gerrit-PatchSet: 1
Gerrit-Owner: Herman Semenoff
Gerrit-Reviewer: Arne Schw=
abe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@li=
sts=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc25=
49=2Eorg>

--FGSSKRa+ZK4=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Herman Semenoff would like Ar=
ne Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"http=
s://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2470?usp=3Demail">View Change</a></p=
><pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-spa=
ce: pre-wrap;">Reduce idle and peak RSS memory usage by deferring TLS/netli=
nk allocations<br><br>Reduce OpenVPN&#39;s idle and peak private memory usa=
ge (RssAnon/VmData/VmHWM)<br>on memory-constrained systems (e=2Eg=2E, OpenW=
rt / musl / mbedTLS) without<br>changing compile flags or disabling feature=
s:<br><br>- ssl: defer key_state_ssl_init(), key_src allocation, and<br>  p=
laintext_read_buf from key_state_init() to session_move_pre_start() so<br> =
 idle S_INITIAL sessions (e=2Eg=2E, TM_INITIAL after promotion) do not hold=
<br>  an unused mbedTLS SSL context (~44 KiB)=2E Free key_src immediately a=
fter<br>  key generation and release ks_lame plaintext buffers on soft rese=
t<br>  (keeping ks_lame-&gt;ks_ssl until key_state_free())=2E<br>- networki=
ng_sitnl: allocate the 16 KiB netlink reply buffer in<br>  sitnl_send() via=
 calloc/free instead of on the main thread stack so musl<br>  returns the t=
emporary 16 KiB mmap directly to the kernel instead of<br>  permanently fau=
lting 4 stack pages=2E<br><br>Measured 3-run median on OpenWrt 24=2E10=2E5 =
(mipsel_24kc, musl, mbedTLS):<br>- Idle RssAnon: 320 kB -&gt; 276 kB (-44 k=
B / -13=2E8%)<br>- Idle VmData:  316 kB -&gt; 248 kB (-68 kB / -21=2E5%)<br=
>- Peak RssAnon: 320 kB -&gt; 280 kB (-40 kB / -12=2E5%)<br>- Peak VmData: =
 316 kB -&gt; 264 kB (-52 kB / -16=2E5%)<br>- Peak VmHWM:   1988 kB -&gt; 1=
948 kB (-40 kB)<br><br>Change-Id: Ida88fd08fbe4ffb1dd9438698e878c9e33b95444=
<br>---<br>M src/openvpn/networking_sitnl=2Ec<br>M src/openvpn/ssl=2Ec<br>2=
 files changed, 37 insertions(+), 17 deletions(-)<br><br></pre><pre class=
=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-wra=
p;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/70/247=
0/1</pre><pre style=3D"font-family: monospace,monospace; white-space: pre-w=
rap;"><span>diff --git a/src/openvpn/networking_sitnl=2Ec b/src/openvpn/net=
working_sitnl=2Ec</span><br><span>index af4ed27=2E=2Eecdbb9a 100644</span><=
br><span>--- a/src/openvpn/networking_sitnl=2Ec</span><br><span>+++ b/src/o=
penvpn/networking_sitnl=2Ec</span><br><span>@@ -260,7 +260,8 @@</span><br><=
span>     struct sockaddr_nl nladdr;</span><br><span>     struct nlmsgerr *=
err;</span><br><span>     struct nlmsghdr *h;</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-    char buf[1024 * 16];</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    const size_t buf_size =3D 1024 * 16;</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    char *buf =3D NULL;</=
span><br><span>     struct iovec iov =3D {</span><br><span>         =2Eiov_=
base =3D payload,</span><br><span>         =2Eiov_len =3D payload-&gt;nlmsg=
_len,</span><br><span>@@ -318,7 +319,12 @@</span><br><span>     }</span><br=
><span> </span><br><span>     /* prepare buffer to store RTNL replies */</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-    memset(buf, 0, sizeo=
f(buf));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    buf =3D=
 calloc(1, buf_size);</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    if (!buf)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        ret =3D -E=
NOMEM;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        goto =
out;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br=
><span>     iov=2Eiov_base =3D buf;</span><br><span> </span><br><span>     =
while (1)</span><br><span>@@ -328,7 +334,7 @@</span><br><span>          * u=
sing it again</span><br><span>          */</span><br><span>         msg(D_R=
TNL, &quot;%s: checking for received messages&quot;, __func__);</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-        iov=2Eiov_len =3D sizeof(=
buf);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        iov=2E=
iov_len =3D buf_size;</span><br><span>         ssize_t rcv_len =3D recvmsg(=
fd, &amp;nlmsg, 0);</span><br><span>         msg(D_RTNL, &quot;%s: rtnl: re=
ceived %zd bytes&quot;, __func__, rcv_len);</span><br><span>         if (rc=
v_len &lt; 0)</span><br><span>@@ -465,6 +471,7 @@</span><br><span>         =
}</span><br><span>     }</span><br><span> out:</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    free(buf);</span><br><span>     close(fd);</=
span><br><span> </span><br><span>     return ret;</span><br><span>diff --gi=
t a/src/openvpn/ssl=2Ec b/src/openvpn/ssl=2Ec</span><br><span>index 86543e8=
=2E=2Ea7b865c 100644</span><br><span>--- a/src/openvpn/ssl=2Ec</span><br><s=
pan>+++ b/src/openvpn/ssl=2Ec</span><br><span>@@ -834,12 +834,6 @@</span><b=
r><span> </span><br><span>     CLEAR(*ks);</span><br><span> </span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-    /*</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-     * Build TLS object that reads/writes ciphertex=
t</span><br><span style=3D"color: hsl(0, 100%, 40%);">-     * to/from memor=
y BIOs=2E</span><br><span style=3D"color: hsl(0, 100%, 40%);">-     */</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-    key_state_ssl_init(&am=
p;ks-&gt;ks_ssl, session-&gt;opt-&gt;ssl_ctx, session-&gt;opt-&gt;server, s=
ession);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><s=
pan>     /* Set control-channel initiation mode */</span><br><span>     ks-=
&gt;initial_opcode =3D session-&gt;initial_opcode;</span><br><span>     ses=
sion-&gt;initial_opcode =3D P_CONTROL_SOFT_RESET_V1;</span><br><span>@@ -85=
7,9 +851,6 @@</span><br><span>         session-&gt;key_id =3D 1;</span><br>=
<span>     }</span><br><span> </span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-    /* allocate key source material object */</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-    ALLOC_OBJ_CLEAR(ks-&gt;key_src, struct=
 key_source2);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span>=
<br><span>     /* allocate reliability objects */</span><br><span>     ALLO=
C_OBJ_CLEAR(ks-&gt;send_reliable, struct reliable);</span><br><span>     AL=
LOC_OBJ_CLEAR(ks-&gt;rec_reliable, struct reliable);</span><br><span>@@ -86=
7,7 +858,6 @@</span><br><span>     ALLOC_OBJ_CLEAR(ks-&gt;lru_acks, struct =
reliable_ack);</span><br><span> </span><br><span>     /* allocate buffers *=
/</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    ks-&gt;plaintext=
_read_buf =3D alloc_buf(TLS_CHANNEL_BUF_SIZE);</span><br><span>     ks-&gt;=
plaintext_write_buf =3D alloc_buf(TLS_CHANNEL_BUF_SIZE);</span><br><span>  =
   ks-&gt;ack_write_buf =3D alloc_buf(BUF_SIZE(&amp;session-&gt;opt-&gt;fra=
me));</span><br><span>     reliable_init(ks-&gt;send_reliable, BUF_SIZE(&am=
p;session-&gt;opt-&gt;frame),</span><br><span>@@ -932,8 +922,11 @@</span><b=
r><span>     free(ks-&gt;lru_acks);</span><br><span>     if (ks-&gt;key_src=
)</span><br><span>     {</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+        if (ks-&gt;key_src)</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    {</span><br><span>         secure_memzero(ks-&gt;key_src, =
sizeof(*ks-&gt;key_src));</span><br><span>     }</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    }</span><br><span>     free(ks-&gt;key_src=
);</span><br><span> </span><br><span>     packet_id_free(&amp;ks-&gt;crypto=
_options=2Epacket_id);</span><br><span>@@ -1630,7 +1623,15 @@</span><br><sp=
an>     ks-&gt;state =3D S_GENERATED_KEYS;</span><br><span> </span><br><spa=
n> cleanup:</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    secure=
_memzero(ks-&gt;key_src, sizeof(*ks-&gt;key_src));</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    if (ks-&gt;key_src)</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+        if (ks-&gt;key_src)</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        secure_memzero(ks-&gt;key_src, sizeof(*ks-&gt;key_sr=
c));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+        free(ks-&gt;key_src);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        ks-&gt;key_=
src =3D NULL;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }<=
/span><br><span>     return ret;</span><br><span> }</span><br><span> </span=
><br><span>@@ -1829,6 +1830,8 @@</span><br><span>     ks-&gt;must_die =3D n=
ow + session-&gt;opt-&gt;transition_window;    /* remaining lifetime of old=
 key */</span><br><span>     key_state_free(ks_lame, false);</span><br><spa=
n>     *ks_lame =3D *ks;</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    free_buf(&amp;ks_lame-&gt;plaintext_read_buf);</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    free_buf(&amp;ks_lame-&gt;plaintext=
_write_buf);</span><br><span> </span><br><span>     key_state_init(session,=
 ks);</span><br><span>     ks-&gt;session_id_remote =3D ks_lame-&gt;session=
_id_remote;</span><br><span>@@ -2286,7 +2289,10 @@</span><br><span> </span>=
<br><span> error:</span><br><span>     msg(D_TLS_ERRORS, &quot;TLS Error: K=
ey Method #2 write failed&quot;);</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-    secure_memzero(ks-&gt;key_src, sizeof(*ks-&gt;key_src));</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (ks-&gt;key_src=
)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        secure_memzero(ks-&gt;ke=
y_src, sizeof(*ks-&gt;key_src));</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    }</span><br><span>     return false;</span><br><span> }</s=
pan><br><span> </span><br><span>@@ -2506,7 +2512,10 @@</span><br><span> </s=
pan><br><span> error:</span><br><span>     ks-&gt;authenticated =3D KS_AUTH=
_FALSE;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    secure_mem=
zero(ks-&gt;key_src, sizeof(*ks-&gt;key_src));</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    if (ks-&gt;key_src)</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+        secure_memzero(ks-&gt;key_src, sizeof(*ks-&gt;key_=
src));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><=
br><span>     if (up)</span><br><span>     {</span><br><span>         secur=
e_memzero(up, sizeof(*up));</span><br><span>@@ -2536,7 +2545,7 @@</span><br=
><span>  * @return if the state change was succesful</span><br><span>  */</=
span><br><span> static bool</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-session_move_pre_start(const struct tls_session *session, struct key_=
state *ks,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+session_m=
ove_pre_start(struct tls_session *session, struct key_state *ks,</span><br>=
<span>                        bool skip_initial_send)</span><br><span> {</s=
pan><br><span>     struct buffer *buf =3D reliable_get_buf_output_sequenced=
(ks-&gt;send_reliable);</span><br><span>@@ -2545,6 +2554,10 @@</span><br><s=
pan>         return false;</span><br><span>     }</span><br><span> </span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    key_state_ssl_init(&amp=
;ks-&gt;ks_ssl, session-&gt;opt-&gt;ssl_ctx, session-&gt;opt-&gt;server, se=
ssion);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ALLOC_OB=
J_CLEAR(ks-&gt;key_src, struct key_source2);</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    ks-&gt;plaintext_read_buf =3D alloc_buf(TLS_CH=
ANNEL_BUF_SIZE);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</s=
pan><br><span>     ks-&gt;initial =3D now;</span><br><span>     ks-&gt;must=
_negotiate =3D now + session-&gt;opt-&gt;handshake_window;</span><br><span>=
     ks-&gt;auth_deferred_expire =3D now + auth_deferred_expire_window(sess=
ion-&gt;opt);</span><br></pre><p>To view, visit <a href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2470?usp=3Demail">change 2470</a>=2E To unsubs=
cribe, or for help writing mail filters, visit <a href=3D"https://gerrit=2E=
openvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemt=
ype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action"=
 itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2470?usp=3Demail"/><meta itempr=
op=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display:no=
ne"> Gerrit-MessageType: newchange </div>
<div style=3D"display:none"> Gerr=
it-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: mast=
er </div>
<div style=3D"display:none"> Gerrit-Change-Id: Ida88fd08fbe4ffb1d=
d9438698e878c9e33b95444 </div>
<div style=3D"display:none"> Gerrit-Change-N=
umber: 2470 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 1 </div>
<=
div style=3D"display:none"> Gerrit-Owner: Herman Semenoff </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt=
;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:n=
one"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </d=
iv>

</body></html>
--FGSSKRa+ZK4=--


--===============2602435965377572706==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2602435965377572706==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2602435965377572706==--

