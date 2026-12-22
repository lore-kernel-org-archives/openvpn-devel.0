Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83244606A33D
	for <openvpn-devel@archiver.kernel.org>; Tue, 22 Dec 2026 23:06:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=jfs82rTA;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=QqC5KMTR;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=eTwpbD53;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Lunn+ZzE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=YM9j38KLKOab/P20ETwB3SG1cVT+CnRRa7MZE4jP2dQ=; b=jfs82rTA34lwkpHUWTtcblAV4Q
	0txuK5no7kBIICPki7IpVLAoN5RCwFHseGgjJswG5mhdsYyrtsO6BcRj0gozw4McdC0AgLYfdXJoa
	yAE9mNZWJgck6M+5BKxW5uD6kj1ZFJqYIw8TZJ3eoDmJxh8zEcNqUmwUdMcczg6SVxMc=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xg8vf-0000000007D-21XL;
	Tue, 22 Dec 2026 23:05:59 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xg8vb-00000000071-0MOM
 for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 23:05:55 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=5rLz7xLNmgHL2itd0v7dv9tukTvwAPUX7NlZ91iLwVM=; b=QqC5KMTRZey8vtEC1k7xSjJyVj
 TtTOWw3WhyqCDDQKDaThdO+BSCFzD754YMyamW75bq/8Mjm/wZiDVK+hxeioveyKzpAgLT8gDeBjI
 RsEpX2WyKDrlKyl5oFds7BCR4Mf0iaH2SwNbmNmoFZMuqNmW4lfa8QN5PD0mh+ohlyLc=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=5rLz7xLNmgHL2itd0v7dv9tukTvwAPUX7NlZ91iLwVM=; b=eTwpbD53yLTsZwc+ASq0YZC9XJ
 f6ZeJ5GA1CVmbgh/Rx12NNTvji72vcCoowjzEITOUYmgyqTxVqUn/Oxmft4tZ1eXfD9ehwd62drmm
 9DY/mf4msRF3pJMO6rtS1dyzt87g7qidbo61Adk18Hao4uif+UHgsic8vXxiR5hnrtA4=;
Received: from mail-wr1-f50.google.com ([209.85.221.50])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xg8vZ-000000002uh-1oPH for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 23:05:55 +0000
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-4ee39ea767aso1033472f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 22 Dec 2026 15:05:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797980747; x=1798585547; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=5rLz7xLNmgHL2itd0v7dv9tukTvwAPUX7NlZ91iLwVM=;
 b=Lunn+ZzEYepVD8luU7Pv2YYqCMEF/w14RGeCzR20CW2Acu86JdDajn5inAvh9pVwf7
 M8ODtXVev4Wp48OOyycCOGtT14VJ3xNPZUrkWsYynPTt3efZlVz7v46ughrmW+V0oXRM
 yKutqO8a4meFhTaGK3h5YT4KfFT0lfQ/aA6QhPPMkWdYPoFk+dS8HoGdPXOQjfQSQVlv
 hWDiMVqws5eFQLAKcEgzm9ge0nAg3wxoKDY+oo0DbWWfGCVeT6y/vLyRwbddU8HJ9Qpq
 JvkIzpBJ37slwF3XqLE2JUWYuQrMyfOhPOar8rhil9PiNmpu86d/CRXthiU9zRO1Zhxx
 vSQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797980747; x=1798585547;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5rLz7xLNmgHL2itd0v7dv9tukTvwAPUX7NlZ91iLwVM=;
 b=lXUkD6FG5bgQJ6E8d1Cx3840O1kK+cGr2wUTiWzJSG0KpJA8xumVHQMhfpCdIzOYXO
 IKT+K7nNLQGdHJgKNdhtC83rIDkD3DkwuepIIyRL0yFJYFOTmGNTZGtEcetgkZfaF9ZK
 m+lENgtUFy8N6/9IpC4VhB91Y0ebVjroBaWXdGmhhjByeQfrTdZ9YnOSzKB6YoFAsKrH
 4Ck22KZN5jp9mWxDTDSZx7tOJjQ9MctZUq90neTbLHFumMb8t4V2jFpJt/UloIAmB6v4
 J0BJFw7RmQYNdby4J8ZL0T8f2+qlrEw7fP9AgrHivm2EQxFH4GztMACybK9Pw59h23Vy
 qWLQ==
X-Gm-Message-State: AB4q+uFAp55IYzL9cDbmN5yDbtTfo6p7YnjdM3aW+M1CRwWw5IThfqAQ
 GBUZ70r68DAPV8B+IIJRKWE8x52BXG0mK4INgriSXzFOBHKyiFUoR7kaoaNJzA3DHCqAkLbuJqE
 97Eku8SjJyULZTsiU3I+dnuHmEwskdJFlQGwHFNl1Rs7BYWdEs8JbM8gKWiHxhorqiRHV75T3Ft
 9MUxq6TA==
X-Gm-Gg: AZFdTZdBCYAiq2xlfPN1FfzVEivFz2wM4FyMs6JE7UuiY7Kqq5aFEJQAFZWemadUqfy
 lzj6mJBzkfym9xln0JekW1JNxqqLmiEFz+C8uXhJihx3EbMXILGR2vGhQjuv+V3hOUFhEzdTnBe
 0ln3x3c8Jhd3QIXzgVdR7yxbPh46PIlyE3u9XseMGlRBlV9MJDCBiB1JY9wiuEqY5H/kTbANadH
 fTdNPN46bd/TzDNLREXLW9L6MQZCFYjFx90Ay2n8Xyp56Q0QkIn6ZlYnuFqCx+7qAMmJD0HHylo
 bcvt8wl4rgaH+KDM3Y9BghlwI0kOdW8qx+ACG3WL3B2g9vOURG8NcxSZDkSBJY78ftFMtPIiEA2
 2rJfYuX+W6jX/CA1MqEHFQoyORz648KxwJZTWZOMpRzX6lGq8SOSlRY1G6Ht8VYR3pQZaxhQBRr
 U1On0EwzXnzIy3dqBG62coXf4AA7K/eNkpi3/g9vp3NFemfjHLsKoOyZh9M75cepBfgJBSPytGm
 fqUP1cN3R4/ewnzbIRWKGkhNFdOhH8TJNoKM/1ob5bPAzua6T32pPW034p9gJJ5fIA2Sxbb4l6o
 v/K2/uRZr9ttUPXhwVwNDI3mKLKj4oauApcTNHKYkbjWUWggK+LDPw+uN0+VcoOuJOCf14bFpgK
 ZpMxnH48qUbrZB0vq8qUmIVg170mZ6Nqo+FSYmwdYld/waNn/saWLrfSz+82Mvgqq9hLTUnsmjE
 PDwaLaYuoGspNfqn58GTTdmlglafr4ruOCeqY18A==
X-Received: by 2002:a05:6000:40db:b0:4a3:8b21:51c1 with SMTP id
 ffacd0b85a97d-4f00e1d937dmr6729252f8f.53.1797980746716; 
 Tue, 22 Dec 2026 15:05:46 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eff9fd21dasm9061610f8f.47.2026.12.22.15.05.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 15:05:46 -0800 (PST)
X-Google-Original-From: "Herman Semenoff (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 22 Dec 2026 23:05:46 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Icb13d514b1258eedfcf59d2be8c4626840626e24
X-Gerrit-Change-Number: 2468
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2468?usp=email>
X-Gerrit-Commit: 1708e794934328a5b7c6e5ca64f72d964929fe3e
References: <gerrit.1797980745000.Icb13d514b1258eedfcf59d2be8c4626840626e24@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3OTgwNzQ1MDAwLkljYjEzZDUxNGIxMjU4ZWVkZmNmNTlkMmJlOGM0NjI2ODQwNjI2ZTI0QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <6778eca0bf048f7ee64bdfe97948dd28ec486e9e-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xg8vZ-000000002uh-1oPH
Subject: [Openvpn-devel] [S] Change in openvpn[master]: Reduce idle and peak
 RSS memory usage via lazy buffer allocation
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
Content-Type: multipart/mixed; boundary="===============8847663635348864555=="
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8847663635348864555==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="98BJ0pmolhw="; charset=UTF-8

--98BJ0pmolhw=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2468?usp=3Demail

to review the following change=2E
=


Change subject: Reduce idle and peak RSS memory usage via lazy buffer all=
ocation
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

Redu=
ce idle and peak RSS memory usage via lazy buffer allocation

Lazily alloca=
te rarely used buffers instead of preallocating them
unconditionally, reduc=
ing private heap usage on memory-constrained
systems (e=2Eg=2E, OpenWrt / m=
usl) with no compile-flag changes and no
features disabled:

- reliable: st=
op preallocating all RELIABLE_CAPACITY (6 send + 12 rec)
  buffers in relia=
ble_init(); allocate on demand in reliable_get_buf()
  and free via free_bu=
f(&e->buf) when marked inactive/deleted=2E
- ssl: stop preallocating plaint=
ext_write_buf and ack_write_buf in
  key_state_init(); allocate plaintext_w=
rite_buf on demand when writing
  key_method_2 (and free once active and em=
pty), and use a temporary
  buffer for dedicated ACKs=2E
- init, forward: s=
kip preallocating compress_buf and decompress_buf in
  init_context_buffers=
(); allocate on demand in forward=2Ec only when
  c->c2=2Ecomp_context is a=
ctive=2E

Measured 3-run median on OpenWrt 24=2E10=2E5 (mipsel_24kc, musl, =
mbedTLS):
- Idle RssAnon: 320 kB -> 232 kB (-88 kB / -27=2E5%)
- Idle VmDat=
a:  316 kB -> 216 kB (-100 kB / -31=2E6%)
- Peak RssAnon: 320 kB -> 236 kB =
(-84 kB / -26=2E3%)
- Peak VmData:  316 kB -> 216 kB (-100 kB / -31=2E6%)

=
Change-Id: Icb13d514b1258eedfcf59d2be8c4626840626e24
---
M src/openvpn/forw=
ard=2Ec
M src/openvpn/init=2Ec
M src/openvpn/reliable=2Ec
M src/openvpn/rel=
iable=2Eh
M src/openvpn/ssl=2Ec
5 files changed, 26 insertions(+), 14 delet=
ions(-)



  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/chang=
es/68/2468/1

diff --git a/src/openvpn/forward=2Ec b/src/openvpn/forward=2E=
c
index e952663=2E=2E1f964b6 100644
--- a/src/openvpn/forward=2Ec
+++ b/src=
/openvpn/forward=2Ec
@@ -680,6 +680,10 @@
         /* Compress the packet=
=2E */
         if (c->c2=2Ecomp_context)
         {
+            if (!buf_=
defined(&b->compress_buf))
+            {
+                b->compress_buf =
=3D alloc_buf(BUF_SIZE(&c->c2=2Eframe));
+            }
             (*c->c=
2=2Ecomp_context->alg=2Ecompress)(&c->c2=2Ebuf, b->compress_buf, c->c2=2Eco=
mp_context,
                                                 &c->c2=2Eframe=
);
         }
@@ -1164,6 +1168,10 @@
         /* decompress the incoming pa=
cket */
         if (c->c2=2Ecomp_context)
         {
+            if (!buf=
_defined(&c->c2=2Ebuffers->decompress_buf))
+            {
+               =
 c->c2=2Ebuffers->decompress_buf =3D alloc_buf(BUF_SIZE(&c->c2=2Eframe));
+=
            }
             (*c->c2=2Ecomp_context->alg=2Edecompress)(&c->c2=
=2Ebuf, c->c2=2Ebuffers->decompress_buf,
                                  =
                 c->c2=2Ecomp_context, &c->c2=2Eframe);
         }
diff --g=
it a/src/openvpn/init=2Ec b/src/openvpn/init=2Ec
index fdb26ab=2E=2E908f18a=
 100644
--- a/src/openvpn/init=2Ec
+++ b/src/openvpn/init=2Ec
@@ -3587,11 +=
3587,6 @@
     b->encrypt_buf =3D alloc_buf(buf_size);
     b->decrypt_buf =
=3D alloc_buf(buf_size);
 
-#ifdef USE_COMP
-    b->compress_buf =3D alloc_=
buf(buf_size);
-    b->decompress_buf =3D alloc_buf(buf_size);
-#endif
-
  =
   return b;
 }
 
diff --git a/src/openvpn/reliable=2Ec b/src/openvpn/relia=
ble=2Ec
index 21aed2f=2E=2E1236786 100644
--- a/src/openvpn/reliable=2Ec
++=
+ b/src/openvpn/reliable=2Ec
@@ -323,13 +323,8 @@
     ASSERT(array_size > =
0 && array_size <=3D RELIABLE_CAPACITY);
     rel->hold =3D hold;
     rel-=
>size =3D array_size;
+    rel->buf_size =3D buf_size;
     rel->offset =3D=
 offset;
-    for (int i =3D 0; i < rel->size; ++i)
-    {
-        struct =
reliable_entry *e =3D &rel->array[i];
-        e->buf =3D alloc_buf(buf_siz=
e);
-        ASSERT(buf_init(&e->buf, offset));
-    }
 }
 
 void
@@ -410,6=
 +405,7 @@
                 }
 #endif
                 e->active =3D false;=

+                free_buf(&e->buf);
             }
 
             /* Order=
 the two by their distance below rel->packet_id, as
@@ -537,6 +533,10 @@
  =
       struct reliable_entry *e =3D &rel->array[i];
         if (!e->active=
)
         {
+            if (!buf_defined(&e->buf))
+            {
+      =
          e->buf =3D alloc_buf(rel->buf_size);
+            }
             =
ASSERT(buf_init(&e->buf, rel->offset));
             return &e->buf;
      =
   }
@@ -829,6 +829,7 @@
         if (buf =3D=3D &e->buf)
         {
      =
       e->active =3D false;
+            free_buf(&e->buf);
             re=
l->packet_id =3D e->packet_id + 1;
             return;
         }
diff --g=
it a/src/openvpn/reliable=2Eh b/src/openvpn/reliable=2Eh
index 7f05d3e=2E=
=2E9da4ab6 100644
--- a/src/openvpn/reliable=2Eh
+++ b/src/openvpn/reliable=
=2Eh
@@ -104,6 +104,7 @@
 struct reliable
 {
     int size;
+    size_t buf=
_size;
     interval_t initial_timeout;
     packet_id_type packet_id; /**<=
 Packet ID for the next packet to be sent out=2E */
     int offset;       =
        /**< Offset of the bufs in the reliable_entry array */
diff --git a=
/src/openvpn/ssl=2Ec b/src/openvpn/ssl=2Ec
index 86543e8=2E=2Ecdd6d24 10064=
4
--- a/src/openvpn/ssl=2Ec
+++ b/src/openvpn/ssl=2Ec
@@ -868,8 +868,6 @@
 =

     /* allocate buffers */
     ks->plaintext_read_buf =3D alloc_buf(TLS_=
CHANNEL_BUF_SIZE);
-    ks->plaintext_write_buf =3D alloc_buf(TLS_CHANNEL_B=
UF_SIZE);
-    ks->ack_write_buf =3D alloc_buf(BUF_SIZE(&session->opt->fram=
e));
     reliable_init(ks->send_reliable, BUF_SIZE(&session->opt->frame),
=
                   session->opt->frame=2Ebuf=2Eheadroom, TLS_RELIABLE_N_SEN=
D_BUFFERS,
                   ks->key_id ? false : session->opt->xmit_hold)=
;
@@ -2992,6 +2990,10 @@
         && ((ks->state =3D=3D S_START && !session=
->opt->server)
             || (ks->state =3D=3D S_GOT_KEY && session->opt-=
>server)))
     {
+        if (!buf_defined(buf))
+        {
+            *=
buf =3D alloc_buf(TLS_CHANNEL_BUF_SIZE);
+        }
         if (!key_metho=
d_2_write(buf, multi, session))
         {
             goto error;
@@ -302=
8,6 +3030,10 @@
             msg(D_TLS_ERRORS, "TLS ERROR: Outgoing Plainte=
xt -> TLS object write error");
             goto error;
         }
+      =
  if (ks->state >=3D S_ACTIVE && !buf->len)
+        {
+            free_bu=
f(buf);
+        }
         if (status =3D=3D 1)
         {
             co=
ntinue_tls_process =3D true;
@@ -3233,10 +3239,11 @@
         }
         el=
se
         {
-            struct buffer buf =3D ks->ack_write_buf;
+      =
      struct buffer buf =3D alloc_buf(BUF_SIZE(&multi->opt=2Eframe));
     =
        ASSERT(buf_init(&buf, multi->opt=2Eframe=2Ebuf=2Eheadroom));
      =
       write_control_auth(session, ks, &buf, &multi->to_link_buf, to_link_a=
ddr, P_ACK_V1,
                                RELIABLE_ACK_SIZE, false);
+=
            free_buf(&buf);
             *to_link =3D multi->to_link_buf;
 =
            dmsg(D_TLS_DEBUG, "Dedicated ACK -> TCP/UDP");
         }

-- 
=
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2468?usp=3Demail
=
To unsubscribe, or for help writing mail filters, visit https://gerrit=2Eop=
envpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newchange
Gerrit-Proj=
ect: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Icb13d514b1258eedfcf59=
d2be8c4626840626e24
Gerrit-Change-Number: 2468
Gerrit-PatchSet: 1
Gerrit-Ow=
ner: Herman Semenoff
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2E=
org>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Ger=
rit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>

--98BJ0pmolhw=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Herman Semenoff would like Ar=
ne Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"http=
s://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2468?usp=3Demail">View Change</a></p=
><pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-spa=
ce: pre-wrap;">Reduce idle and peak RSS memory usage via lazy buffer alloca=
tion<br><br>Lazily allocate rarely used buffers instead of preallocating th=
em<br>unconditionally, reducing private heap usage on memory-constrained<br=
>systems (e=2Eg=2E, OpenWrt / musl) with no compile-flag changes and no<br>=
features disabled:<br><br>- reliable: stop preallocating all RELIABLE_CAPAC=
ITY (6 send + 12 rec)<br>  buffers in reliable_init(); allocate on demand i=
n reliable_get_buf()<br>  and free via free_buf(&amp;e-&gt;buf) when marked=
 inactive/deleted=2E<br>- ssl: stop preallocating plaintext_write_buf and a=
ck_write_buf in<br>  key_state_init(); allocate plaintext_write_buf on dema=
nd when writing<br>  key_method_2 (and free once active and empty), and use=
 a temporary<br>  buffer for dedicated ACKs=2E<br>- init, forward: skip pre=
allocating compress_buf and decompress_buf in<br>  init_context_buffers(); =
allocate on demand in forward=2Ec only when<br>  c-&gt;c2=2Ecomp_context is=
 active=2E<br><br>Measured 3-run median on OpenWrt 24=2E10=2E5 (mipsel_24kc=
, musl, mbedTLS):<br>- Idle RssAnon: 320 kB -&gt; 232 kB (-88 kB / -27=2E5%=
)<br>- Idle VmData:  316 kB -&gt; 216 kB (-100 kB / -31=2E6%)<br>- Peak Rss=
Anon: 320 kB -&gt; 236 kB (-84 kB / -26=2E3%)<br>- Peak VmData:  316 kB -&g=
t; 216 kB (-100 kB / -31=2E6%)<br><br>Change-Id: Icb13d514b1258eedfcf59d2be=
8c4626840626e24<br>---<br>M src/openvpn/forward=2Ec<br>M src/openvpn/init=
=2Ec<br>M src/openvpn/reliable=2Ec<br>M src/openvpn/reliable=2Eh<br>M src/o=
penvpn/ssl=2Ec<br>5 files changed, 26 insertions(+), 14 deletions(-)<br><br=
></pre><pre class=3D"blocks" style=3D"font-family: monospace,monospace; whi=
te-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn re=
fs/changes/68/2468/1</pre><pre style=3D"font-family: monospace,monospace; w=
hite-space: pre-wrap;"><span>diff --git a/src/openvpn/forward=2Ec b/src/ope=
nvpn/forward=2Ec</span><br><span>index e952663=2E=2E1f964b6 100644</span><b=
r><span>--- a/src/openvpn/forward=2Ec</span><br><span>+++ b/src/openvpn/for=
ward=2Ec</span><br><span>@@ -680,6 +680,10 @@</span><br><span>         /* C=
ompress the packet=2E */</span><br><span>         if (c-&gt;c2=2Ecomp_conte=
xt)</span><br><span>         {</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+            if (!buf_defined(&amp;b-&gt;compress_buf))</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+            {</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+                b-&gt;compress_buf =
=3D alloc_buf(BUF_SIZE(&amp;c-&gt;c2=2Eframe));</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+            }</span><br><span>             (*c-=
&gt;c2=2Ecomp_context-&gt;alg=2Ecompress)(&amp;c-&gt;c2=2Ebuf, b-&gt;compre=
ss_buf, c-&gt;c2=2Ecomp_context,</span><br><span>                          =
                       &amp;c-&gt;c2=2Eframe);</span><br><span>         }</=
span><br><span>@@ -1164,6 +1168,10 @@</span><br><span>         /* decompres=
s the incoming packet */</span><br><span>         if (c-&gt;c2=2Ecomp_conte=
xt)</span><br><span>         {</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+            if (!buf_defined(&amp;c-&gt;c2=2Ebuffers-&gt;decompr=
ess_buf))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          =
  {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                =
c-&gt;c2=2Ebuffers-&gt;decompress_buf =3D alloc_buf(BUF_SIZE(&amp;c-&gt;c2=
=2Eframe));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
    }</span><br><span>             (*c-&gt;c2=2Ecomp_context-&gt;alg=2Edeco=
mpress)(&amp;c-&gt;c2=2Ebuf, c-&gt;c2=2Ebuffers-&gt;decompress_buf,</span><=
br><span>                                                   c-&gt;c2=2Ecomp=
_context, &amp;c-&gt;c2=2Eframe);</span><br><span>         }</span><br><spa=
n>diff --git a/src/openvpn/init=2Ec b/src/openvpn/init=2Ec</span><br><span>=
index fdb26ab=2E=2E908f18a 100644</span><br><span>--- a/src/openvpn/init=2E=
c</span><br><span>+++ b/src/openvpn/init=2Ec</span><br><span>@@ -3587,11 +3=
587,6 @@</span><br><span>     b-&gt;encrypt_buf =3D alloc_buf(buf_size);</s=
pan><br><span>     b-&gt;decrypt_buf =3D alloc_buf(buf_size);</span><br><sp=
an> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-#ifdef USE_COMP</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-    b-&gt;compress_buf =
=3D alloc_buf(buf_size);</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-    b-&gt;decompress_buf =3D alloc_buf(buf_size);</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-#endif</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-</span><br><span>     return b;</span><br><span> }</span><=
br><span> </span><br><span>diff --git a/src/openvpn/reliable=2Ec b/src/open=
vpn/reliable=2Ec</span><br><span>index 21aed2f=2E=2E1236786 100644</span><b=
r><span>--- a/src/openvpn/reliable=2Ec</span><br><span>+++ b/src/openvpn/re=
liable=2Ec</span><br><span>@@ -323,13 +323,8 @@</span><br><span>     ASSERT=
(array_size &gt; 0 &amp;&amp; array_size &lt;=3D RELIABLE_CAPACITY);</span>=
<br><span>     rel-&gt;hold =3D hold;</span><br><span>     rel-&gt;size =3D=
 array_size;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    rel=
-&gt;buf_size =3D buf_size;</span><br><span>     rel-&gt;offset =3D offset;=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    for (int i =3D 0;=
 i &lt; rel-&gt;size; ++i)</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-    {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        str=
uct reliable_entry *e =3D &amp;rel-&gt;array[i];</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-        e-&gt;buf =3D alloc_buf(buf_size);</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-        ASSERT(buf_init(&am=
p;e-&gt;buf, offset));</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-    }</span><br><span> }</span><br><span> </span><br><span> void</span><br=
><span>@@ -410,6 +405,7 @@</span><br><span>                 }</span><br><sp=
an> #endif</span><br><span>                 e-&gt;active =3D false;</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+                free_buf(&a=
mp;e-&gt;buf);</span><br><span>             }</span><br><span> </span><br><=
span>             /* Order the two by their distance below rel-&gt;packet_i=
d, as</span><br><span>@@ -537,6 +533,10 @@</span><br><span>         struct =
reliable_entry *e =3D &amp;rel-&gt;array[i];</span><br><span>         if (!=
e-&gt;active)</span><br><span>         {</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+            if (!buf_defined(&amp;e-&gt;buf))</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+            {</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+                e-&gt;buf =3D allo=
c_buf(rel-&gt;buf_size);</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+            }</span><br><span>             ASSERT(buf_init(&amp;e-&gt;=
buf, rel-&gt;offset));</span><br><span>             return &amp;e-&gt;buf;<=
/span><br><span>         }</span><br><span>@@ -829,6 +829,7 @@</span><br><s=
pan>         if (buf =3D=3D &amp;e-&gt;buf)</span><br><span>         {</spa=
n><br><span>             e-&gt;active =3D false;</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+            free_buf(&amp;e-&gt;buf);</span><b=
r><span>             rel-&gt;packet_id =3D e-&gt;packet_id + 1;</span><br><=
span>             return;</span><br><span>         }</span><br><span>diff -=
-git a/src/openvpn/reliable=2Eh b/src/openvpn/reliable=2Eh</span><br><span>=
index 7f05d3e=2E=2E9da4ab6 100644</span><br><span>--- a/src/openvpn/reliabl=
e=2Eh</span><br><span>+++ b/src/openvpn/reliable=2Eh</span><br><span>@@ -10=
4,6 +104,7 @@</span><br><span> struct reliable</span><br><span> {</span><br=
><span>     int size;</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    size_t buf_size;</span><br><span>     interval_t initial_timeout;</sp=
an><br><span>     packet_id_type packet_id; /**&lt; Packet ID for the next =
packet to be sent out=2E */</span><br><span>     int offset;               =
/**&lt; Offset of the bufs in the reliable_entry array */</span><br><span>d=
iff --git a/src/openvpn/ssl=2Ec b/src/openvpn/ssl=2Ec</span><br><span>index=
 86543e8=2E=2Ecdd6d24 100644</span><br><span>--- a/src/openvpn/ssl=2Ec</spa=
n><br><span>+++ b/src/openvpn/ssl=2Ec</span><br><span>@@ -868,8 +868,6 @@</=
span><br><span> </span><br><span>     /* allocate buffers */</span><br><spa=
n>     ks-&gt;plaintext_read_buf =3D alloc_buf(TLS_CHANNEL_BUF_SIZE);</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-    ks-&gt;plaintext_write_=
buf =3D alloc_buf(TLS_CHANNEL_BUF_SIZE);</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-    ks-&gt;ack_write_buf =3D alloc_buf(BUF_SIZE(&amp;ses=
sion-&gt;opt-&gt;frame));</span><br><span>     reliable_init(ks-&gt;send_re=
liable, BUF_SIZE(&amp;session-&gt;opt-&gt;frame),</span><br><span>         =
          session-&gt;opt-&gt;frame=2Ebuf=2Eheadroom, TLS_RELIABLE_N_SEND_B=
UFFERS,</span><br><span>                   ks-&gt;key_id ? false : session-=
&gt;opt-&gt;xmit_hold);</span><br><span>@@ -2992,6 +2990,10 @@</span><br><s=
pan>         &amp;&amp; ((ks-&gt;state =3D=3D S_START &amp;&amp; !session-&=
gt;opt-&gt;server)</span><br><span>             || (ks-&gt;state =3D=3D S_G=
OT_KEY &amp;&amp; session-&gt;opt-&gt;server)))</span><br><span>     {</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (!buf_defined=
(buf))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+            *buf =3D al=
loc_buf(TLS_CHANNEL_BUF_SIZE);</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+        }</span><br><span>         if (!key_method_2_write(buf, =
multi, session))</span><br><span>         {</span><br><span>             go=
to error;</span><br><span>@@ -3028,6 +3030,10 @@</span><br><span>          =
   msg(D_TLS_ERRORS, &quot;TLS ERROR: Outgoing Plaintext -&gt; TLS object w=
rite error&quot;);</span><br><span>             goto error;</span><br><span=
>         }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
if (ks-&gt;state &gt;=3D S_ACTIVE &amp;&amp; !buf-&gt;len)</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+            free_buf(buf);</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span>         if (=
status =3D=3D 1)</span><br><span>         {</span><br><span>             co=
ntinue_tls_process =3D true;</span><br><span>@@ -3233,10 +3239,11 @@</span>=
<br><span>         }</span><br><span>         else</span><br><span>        =
 {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            struct =
buffer buf =3D ks-&gt;ack_write_buf;</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+            struct buffer buf =3D alloc_buf(BUF_SIZE(&amp;=
multi-&gt;opt=2Eframe));</span><br><span>             ASSERT(buf_init(&amp;=
buf, multi-&gt;opt=2Eframe=2Ebuf=2Eheadroom));</span><br><span>            =
 write_control_auth(session, ks, &amp;buf, &amp;multi-&gt;to_link_buf, to_l=
ink_addr, P_ACK_V1,</span><br><span>                                RELIABL=
E_ACK_SIZE, false);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
            free_buf(&amp;buf);</span><br><span>             *to_link =3D m=
ulti-&gt;to_link_buf;</span><br><span>             dmsg(D_TLS_DEBUG, &quot;=
Dedicated ACK -&gt; TCP/UDP&quot;);</span><br><span>         }</span><br></=
pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+=
/2468?usp=3Demail">change 2468</a>=2E To unsubscribe, or for help writing m=
ail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=
=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg=
/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=
=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2468?usp=3Demail"/><meta itemprop=3D"name" content=3D"Vi=
ew Change"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: =
newchange </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div=
>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"d=
isplay:none"> Gerrit-Change-Id: Icb13d514b1258eedfcf59d2be8c4626840626e24 <=
/div>
<div style=3D"display:none"> Gerrit-Change-Number: 2468 </div>
<div s=
tyle=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none=
"> Gerrit-Owner: Herman Semenoff </div>
<div style=3D"display:none"> Gerrit=
-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div styl=
e=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esour=
ceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arn=
e Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--98BJ0pmolhw=--


--===============8847663635348864555==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8847663635348864555==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8847663635348864555==--

