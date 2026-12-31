Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C920E606A31F
	for <openvpn-devel@archiver.kernel.org>; Thu, 31 Dec 2026 03:09:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=L/v6I0ar;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=ciZfFATF;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=MA5wUXie;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=bUa/Vvgd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=dq+1+fi9EDtGbN8FifHYCDQ/oDguuQ9K39boDVenQoU=; b=L/v6I0arwWiyF9uWiZZuvg3hM1
	zq3N/FGRXUX7EQdGproky+s66fXfon5bWiHIaWdlri/W6Ks9ks5hWvs3O9CeeKJlyJh3MIbAk+/2q
	+C4dIKezLv+bdHv9PUhGH4QDyTpO3T643AS9765o2G5fVolFNYJmc59eUezdaF83zzWs=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xj6Xv-000000002iO-1roV;
	Thu, 31 Dec 2026 03:09:43 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xj6Xr-000000002iF-0Qxd
 for openvpn-devel@lists.sourceforge.net;
 Thu, 31 Dec 2026 03:09:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=6NZlqmdNOJJcaQrQ0KUQPxO/JROaWlMNRYNF5HTA0Tg=; b=ciZfFATF9NKqyl5IVBQZq4+9Lo
 dpnbpNeaokJ+iL9qWqhQE/WfqwZIIAYNWCAl+R4NAW6szqSHikpFV0S9lU5JwgK4cnl1gDCR+FbaV
 XwZvhJEETjE9xiNa2BseSuym7HsuiP3ZLwIapuFGFPYq/DXf9eKFRaOHvbkcVREvL3C4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=6NZlqmdNOJJcaQrQ0KUQPxO/JROaWlMNRYNF5HTA0Tg=; b=MA5wUXie3Oz8B68v9dSrXTJmbX
 l6U6EB20m/80Ok55i96Dsaad17b9r3uv+Io9hhxQCE2a07DUw1Z4+blP+c0eRDxa49mq6Z16LQuuX
 tIL4l10jtVCiLe4kB9Z5Df+wV1S3fw560lvTEnK7DhZkFcHb3XJ4AM5cZmaDx82b+WWA=;
Received: from mail-wr1-f53.google.com ([209.85.221.53])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xj6Xp-000000002Ro-2tZb for openvpn-devel@lists.sourceforge.net;
 Thu, 31 Dec 2026 03:09:39 +0000
Received: by mail-wr1-f53.google.com with SMTP id
 ffacd0b85a97d-4f1507310a7so3332409f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 30 Dec 2026 19:09:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798686571; x=1799291371; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=6NZlqmdNOJJcaQrQ0KUQPxO/JROaWlMNRYNF5HTA0Tg=;
 b=bUa/VvgdDYPT1pbfA01nx3G2grvxg5HvqHhKLNVetLPMHLxh1f51PFl95lzwa6InIm
 m8D7RsG+Kv+Y2z0aMM1jQQFHH6CedyZVlaBjKNsth2ZFuGlEppuYxjOaCgeKapLeEs/M
 cnFt5Rm074zSF/fpwauy7TZbyaCzbN2JTipN+sX+QpjppfuVxMVMZsE9zfEmU4VQV1g9
 oTzhR8E3/7JO5T23qX8JsagC+6j2nFxMV7MQ9nGDm8g72edACHYxSw/hQYPMHHCkn66s
 6xoIyOuHSR3S6MTPlk4/Z+e799YwQFFQYKytpywwsuFVVNPiIeSMiPy6jJ5jG4hqZybm
 U38Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798686571; x=1799291371;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6NZlqmdNOJJcaQrQ0KUQPxO/JROaWlMNRYNF5HTA0Tg=;
 b=vBJLiU29pJcrCZpVgUt/KY06Z3yT9LrXHYVlw/gS8zVp+X+tK6xIW6ZsTkEegFfzHO
 /WsCJXYHkb58BPaoHr8++lErPQBGmkZ7rJdWFzSEluc25wYqjRomVwNN+Dq2F0sgHiB0
 p9JhXto6EKuCRVX6yLN79if70DrgkHilotSG+rqNwC1gkysfwwwhY84jvalcaRGOLbdy
 078kX2uhrBCpwobOdeEjd3QqT00l2WJBfIn+fQRCblY/bjYVmci7pWwUJiLJeoXWssOX
 1m+btb0ehRYxduEapf21Ra7V7PMEljCRNXHbeJIS4iveXFa+U6dJv+/rZydGHX/nxDlH
 +Org==
X-Gm-Message-State: AB4q+uHFLUSzuFllQBGIqQr3nR4xMMpOSRQxKmXpWX7QDCtEk2NsL4z2
 rQy06SMJffJ8/MmSn97qUdpDds2oUFTKPrxMKcQ1Z/OB74KqhKt+WcPAceaLz8bTuOJEdk+pK8c
 HPyeS6pVn5E60qYoDDuoM9V4skQEPXZB5UWcB/H/Otk0b4gCRUUI/e2lCP2sRrQUB7gr2Z0JJWa
 cjsAwUMw==
X-Gm-Gg: AZFdTZf8XGrfuVVoyzsmRfAe8ps/3WkN0MVysA6/HU+DW4K73b7bDfJ8Sfa40T1eohw
 XLQb66eNtCVu43IxOjWnHM+Fvn0o0JPFCvsic6PA9jaTmZz6Kx7FJdRZa8EW3RxxNhGnqHWVuRO
 v5G7agUuRpY/0mSPbhEBEbqv2eroGZS6nC4qZ2fRN+uqM+icDWNJvk+ntYY5HT5jCMX/gIcYj2a
 sPOj64AWk9LSJYgtSWlpHI0HSE3fifpatLk92nV/lCra284r+16/TwXmX70aSEeDXryQrFxpFAq
 t0BrM7kbrqemDG/op8lc610FYz4+Irtt0bXLRNQorkLvvGejkzO53vN8V4222GDemX5uBrGuE/F
 H6BzKjbUMeYJwsHL1KLglEldlDA7snHxw7YWzPdIqGNdCbxny/LelKKQGzvljQnhocWYkm0k5dp
 xhMhCgE6YAK7DsXhgOWjrTBjQQf+IvHzXW2nHHzSG9KogG+d2K4hHXgERLfDgart82/i1O6BARN
 0AOpWJ4cMs876C7JbQEvW21qk3kQ3ip9g8iBI2ZRolrGmO2p6+8WqSybx3mQDDvUCiAPEGNWpxe
 3O4zwFR0/2geYKaYxQPeFh3a0p76ebT/vzEtCneqDFvd6HTamlubWqCUJRjd9VAzUzvA3iA02HC
 8pLf2QAitcjM9qlVmLAEFGSF4z8S1/jZeosgv8A5JN1WosV1Y0AtmG6Q3Fg3PRSkXoe9TK7Hc6k
 QMaCGx4U4NTfv4jgoE9nOSS5EF4rRZ+ei1Tps3Qw==
X-Received: by 2002:a5d:5c89:0:b0:4f1:4dd4:d4de with SMTP id
 ffacd0b85a97d-4f14dd4d588mr43856995f8f.14.1798686570892; 
 Wed, 30 Dec 2026 19:09:30 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f17c8b435asm7116018f8f.53.2026.12.30.19.09.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 19:09:30 -0800 (PST)
X-Google-Original-From: "Hansaem Wi (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 31 Dec 2026 03:09:30 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Iba1508fab0d8bebfef2cacd319383a1a5b9bf8dd
X-Gerrit-Change-Number: 2517
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2517?usp=email>
X-Gerrit-Commit: b861691345880fa18d66e4b6792ea35f66249345
References: <gerrit.1798686568000.Iba1508fab0d8bebfef2cacd319383a1a5b9bf8dd@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4Njg2NTY4MDAwLkliYTE1MDhmYWIwZDhiZWJmZWYyY2FjZDMxOTM4M2ExYTViOWJmOGRkQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <965be003cede045bcf4d9d411880f2931270c33f-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xj6Xp-000000002Ro-2tZb
Subject: [Openvpn-devel] [M] Change in openvpn[master]: ssl: Limit the
 ciphertext queued for the TLS library
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Hansaem Wi \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: hansaemw@gmail.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Hansaem Wi \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============6661729303664024908=="
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6661729303664024908==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="qdjq4Hozv7Q="; charset=UTF-8

--qdjq4Hozv7Q=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2517?usp=3Demail

to review the following change=2E
=


Change subject: ssl: Limit the ciphertext queued for the TLS library
=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

ssl: Limit the c=
iphertext queued for the TLS library

key_state_write_ciphertext() is docum=
ented in ssl_backend=2Eh to return 0
when the data was not processed and sh=
ould be retried later=2E Neither
backend ever does that: the OpenSSL backen=
d writes every packet into
the ct_in memory BIO, and the mbed TLS backend a=
ppends every packet to
its endless_buffer=2E read_incoming_tls_ciphertext()=
 then marks the
reliable entry deleted, so the receive window, which is lim=
ited to 12
packets, does not limit how much ciphertext is queued=2E

The TL=
S library reads this queue when OpenVPN asks it for plaintext,
and tls_proc=
ess_state() does that only while plaintext_read_buf is
empty=2E While the s=
erver holds an unprocessed plaintext buffer, for
example while a deferred -=
-auth-user-pass-verify script runs with
--verify-client-cert none, every fu=
rther control packet from the peer
stays in memory until the session ends=
=2E

Measured on master with a local server using --verify-client-cert none=
,
--tls-crypt and an --auth-user-pass-verify script that defers (exit
code =
2), with OpenSSL 3=2E5=2E9=2E One client that had the --tls-crypt key
but n=
o valid credentials sent N control packets of 1200 bytes=2E Growth
of the a=
nonymous memory of the server process, 5 runs each, all 5 runs
identical:

=
  N        unpatched    patched
  1000     1500 KiB     240 KiB
  10000    =
12012 KiB    280 KiB

A peer without the --tls-crypt key cannot do this: 10=
000 forged
packets were rejected and the server memory did not grow with N=
=2E

Implement the documented contract: both backends return 0 when the
que=
ued ciphertext plus the new packet would exceed 32 KiB, about two TLS
recor=
ds of the maximum size=2E The packet then stays in the reliable
window and =
is retried after the TLS library has read the queue=2E The
mbed TLS endless=
_buffer now counts its bytes for this=2E

The new unit test writes 32 KiB a=
nd checks that the next packet is
returned with 0 and left untouched=2E Wit=
h the limit removed it fails on
both backends=2E

Tested on aarch64 Linux: =
make check with --enable-werror passes with
OpenSSL 3=2E5=2E9, mbed TLS 4=
=2E3=2E0 and LibreSSL 4=2E4=2E1 (ssl_testdriver only
for LibreSSL), and cla=
ng-format reports no changes=2E

Change-Id: Iba1508fab0d8bebfef2cacd319383a=
1a5b9bf8dd
Signed-off-by: Hansaem Wi <hansaemw@gmail=2Ecom>
Assisted-by: Cl=
aude Code:claude-opus-5-5
---
M src/openvpn/ssl_backend=2Eh
M src/openvpn/s=
sl_mbedtls=2Ec
M src/openvpn/ssl_mbedtls=2Eh
M src/openvpn/ssl_openssl=2Ec
=
M tests/unit_tests/openvpn/test_ssl=2Ec
5 files changed, 59 insertions(+), =
0 deletions(-)



  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn ref=
s/changes/17/2517/1

diff --git a/src/openvpn/ssl_backend=2Eh b/src/openvpn=
/ssl_backend=2Eh
index b4604ea=2E=2E1d1a48d 100644
--- a/src/openvpn/ssl_ba=
ckend=2Eh
+++ b/src/openvpn/ssl_backend=2Eh
@@ -43,6 +43,9 @@
 #define SSLA=
PI SSLAPI_MBEDTLS
 #endif
 
+/* Two maximum-size TLS records; excess input =
remains in the reliable window=2E */
+#define TLS_CIPHERTEXT_BUF_SIZE 32768=

+
 /* Ensure that SSLAPI got a sane value if SSL is disabled or unknown */=

 #ifndef SSLAPI
 #define SSLAPI SSLAPI_NONE
diff --git a/src/openvpn/ssl_m=
bedtls=2Ec b/src/openvpn/ssl_mbedtls=2Ec
index b679fb7=2E=2E1283e81 100644
=
--- a/src/openvpn/ssl_mbedtls=2Ec
+++ b/src/openvpn/ssl_mbedtls=2Ec
@@ -665=
,6 +665,7 @@
         buf_free_entry(cur_block);
     }
     buf->last_bloc=
k =3D NULL;
+    buf->total_bytes =3D 0;
 }
 
 static int
@@ -707,6 +708,7 =
@@
         }
     }
 
+    in->total_bytes -=3D read_len;
     return (int=
)read_len;
 }
 
@@ -744,6 +746,7 @@
     }
 
     out->last_block =3D new_b=
lock;
+    out->total_bytes +=3D len;
 
     return (int)len;
 }
@@ -1104,6=
 +1107,11 @@
         return 0;
     }
 
+    if (ks->bio_ctx->in=2Etotal_b=
ytes + BLENZ(buf) > TLS_CIPHERTEXT_BUF_SIZE)
+    {
+        return 0;
+   =
 }
+
     retval =3D endless_buf_write(&ks->bio_ctx->in, BPTR(buf), BLENZ(b=
uf));
 
     if (retval < 0)
diff --git a/src/openvpn/ssl_mbedtls=2Eh b/src=
/openvpn/ssl_mbedtls=2Eh
index d2aa1c8=2E=2Ed8ed47b 100644
--- a/src/openvp=
n/ssl_mbedtls=2Eh
+++ b/src/openvpn/ssl_mbedtls=2Eh
@@ -52,6 +52,7 @@
     =
size_t data_start;
     buffer_entry *first_block;
     buffer_entry *last_=
block;
+    size_t total_bytes;
 } endless_buffer;
 
 typedef struct
diff -=
-git a/src/openvpn/ssl_openssl=2Ec b/src/openvpn/ssl_openssl=2Ec
index 41ec=
9c3=2E=2Ef8b46cd 100644
--- a/src/openvpn/ssl_openssl=2Ec
+++ b/src/openvpn=
/ssl_openssl=2Ec
@@ -2299,6 +2299,11 @@
 
     ASSERT(NULL !=3D ks_ssl);
 
=
+    if (BIO_ctrl_pending(ks_ssl->ct_in) + BLENZ(buf) > TLS_CIPHERTEXT_BUF_=
SIZE)
+    {
+        return 0;
+    }
+
     ret =3D bio_write(ks_ssl->ct_=
in, BPTR(buf), BLEN(buf), "tls_write_ciphertext");
     bio_write_post(ret,=
 buf);
 
diff --git a/tests/unit_tests/openvpn/test_ssl=2Ec b/tests/unit_te=
sts/openvpn/test_ssl=2Ec
index 9a28a9d=2E=2E198da15 100644
--- a/tests/unit=
_tests/openvpn/test_ssl=2Ec
+++ b/tests/unit_tests/openvpn/test_ssl=2Ec
@@ =
-1145,6 +1145,47 @@
     gc_free(&gc);
 }
 
+/*
+ * key_state_write_ciphert=
ext() must return 0 ("retry later") instead of
+ * buffering ciphertext wit=
hout limit while the TLS library does not read
+ * it, so that the remainin=
g packets stay in the reliable window=2E
+ */
+static void
+test_write_ciph=
ertext_backpressure(void **state)
+{
+    (void)state;
+    struct tls_root=
_ctx ctx =3D { 0 };
+    struct tls_options session_opt =3D { 0 };
+    str=
uct tls_session session =3D { =2Eopt =3D &session_opt };
+    struct key_st=
ate_ssl ks_ssl;
+
+    tls_ctx_new(&ctx);
+    tls_ctx_load_cert_file(&ctx,=
 unittest_cert, true);
+    assert_int_equal(tls_ctx_load_priv_file(&ctx, u=
nittest_key, true), 0);
+    key_state_ssl_init(&ks_ssl, &ctx, true, &sessi=
on);
+
+    struct buffer buf =3D alloc_buf(1024);
+
+    for (int i =3D 0;=
 i < TLS_CIPHERTEXT_BUF_SIZE / 1024; i++)
+    {
+        buf=2Elen =3D 102=
4;
+        memset(BPTR(&buf), 0x41, 1024);
+        assert_int_equal(key_s=
tate_write_ciphertext(&ks_ssl, &buf), 1);
+        assert_int_equal(BLEN(&b=
uf), 0);
+    }
+
+    /* buffer is full: the packet must be left untouched=
 for a retry */
+    buf=2Elen =3D 1024;
+    memset(BPTR(&buf), 0x41, 1024=
);
+    assert_int_equal(key_state_write_ciphertext(&ks_ssl, &buf), 0);
+  =
  assert_int_equal(BLEN(&buf), 1024);
+    assert_int_equal(*BPTR(&buf), 0x=
41);
+
+    free_buf(&buf);
+    key_state_ssl_free(&ks_ssl);
+    tls_ctx_=
free(&ctx);
+}
+
 int
 main(void)
 {
@@ -1154,6 +1195,7 @@
         cmocka_=
unit_test(crypto_pem_encode_certificate),
         cmocka_unit_test(test_lo=
ad_certificate_and_key),
         cmocka_unit_test(test_load_certificate_an=
d_key_uri),
+        cmocka_unit_test(test_write_ciphertext_backpressure),
=
         cmocka_unit_test(test_data_channel_roundtrip_aes_128_gcm),
       =
  cmocka_unit_test(test_data_channel_roundtrip_aes_128_gcm_epoch),
        =
 cmocka_unit_test(test_data_channel_roundtrip_aes_192_gcm),

-- 
To view, v=
isit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2517?usp=3Demail
To unsubsc=
ribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Ene=
t/settings?usp=3Demail

Gerrit-MessageType: newchange
Gerrit-Project: openv=
pn
Gerrit-Branch: master
Gerrit-Change-Id: Iba1508fab0d8bebfef2cacd319383a1=
a5b9bf8dd
Gerrit-Change-Number: 2517
Gerrit-PatchSet: 1
Gerrit-Owner: Hansa=
em Wi <hansaemw@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rf=
c2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2E=
net>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>

--qdjq4Hozv7Q=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Hansaem Wi would like Arne Sc=
hwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/2517?usp=3Demail">View Change</a></p><pre=
 class=3D"blocks" style=3D"font-family: monospace,monospace; white-space: p=
re-wrap;">ssl: Limit the ciphertext queued for the TLS library<br><br>key_s=
tate_write_ciphertext() is documented in ssl_backend=2Eh to return 0<br>whe=
n the data was not processed and should be retried later=2E Neither<br>back=
end ever does that: the OpenSSL backend writes every packet into<br>the ct_=
in memory BIO, and the mbed TLS backend appends every packet to<br>its endl=
ess_buffer=2E read_incoming_tls_ciphertext() then marks the<br>reliable ent=
ry deleted, so the receive window, which is limited to 12<br>packets, does =
not limit how much ciphertext is queued=2E<br><br>The TLS library reads thi=
s queue when OpenVPN asks it for plaintext,<br>and tls_process_state() does=
 that only while plaintext_read_buf is<br>empty=2E While the server holds a=
n unprocessed plaintext buffer, for<br>example while a deferred --auth-user=
-pass-verify script runs with<br>--verify-client-cert none, every further c=
ontrol packet from the peer<br>stays in memory until the session ends=2E<br=
><br>Measured on master with a local server using --verify-client-cert none=
,<br>--tls-crypt and an --auth-user-pass-verify script that defers (exit<br=
>code 2), with OpenSSL 3=2E5=2E9=2E One client that had the --tls-crypt key=
<br>but no valid credentials sent N control packets of 1200 bytes=2E Growth=
<br>of the anonymous memory of the server process, 5 runs each, all 5 runs<=
br>identical:<br><br>  N        unpatched    patched<br>  1000     1500 KiB=
     240 KiB<br>  10000    12012 KiB    280 KiB<br><br>A peer without the -=
-tls-crypt key cannot do this: 10000 forged<br>packets were rejected and th=
e server memory did not grow with N=2E<br><br>Implement the documented cont=
ract: both backends return 0 when the<br>queued ciphertext plus the new pac=
ket would exceed 32 KiB, about two TLS<br>records of the maximum size=2E Th=
e packet then stays in the reliable<br>window and is retried after the TLS =
library has read the queue=2E The<br>mbed TLS endless_buffer now counts its=
 bytes for this=2E<br><br>The new unit test writes 32 KiB and checks that t=
he next packet is<br>returned with 0 and left untouched=2E With the limit r=
emoved it fails on<br>both backends=2E<br><br>Tested on aarch64 Linux: make=
 check with --enable-werror passes with<br>OpenSSL 3=2E5=2E9, mbed TLS 4=2E=
3=2E0 and LibreSSL 4=2E4=2E1 (ssl_testdriver only<br>for LibreSSL), and cla=
ng-format reports no changes=2E<br><br>Change-Id: Iba1508fab0d8bebfef2cacd3=
19383a1a5b9bf8dd<br>Signed-off-by: Hansaem Wi &lt;hansaemw@gmail=2Ecom&gt;<=
br>Assisted-by: Claude Code:claude-opus-5-5<br>---<br>M src/openvpn/ssl_bac=
kend=2Eh<br>M src/openvpn/ssl_mbedtls=2Ec<br>M src/openvpn/ssl_mbedtls=2Eh<=
br>M src/openvpn/ssl_openssl=2Ec<br>M tests/unit_tests/openvpn/test_ssl=2Ec=
<br>5 files changed, 59 insertions(+), 0 deletions(-)<br><br></pre><pre cla=
ss=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-w=
rap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/17/2=
517/1</pre><pre style=3D"font-family: monospace,monospace; white-space: pre=
-wrap;"><span>diff --git a/src/openvpn/ssl_backend=2Eh b/src/openvpn/ssl_ba=
ckend=2Eh</span><br><span>index b4604ea=2E=2E1d1a48d 100644</span><br><span=
>--- a/src/openvpn/ssl_backend=2Eh</span><br><span>+++ b/src/openvpn/ssl_ba=
ckend=2Eh</span><br><span>@@ -43,6 +43,9 @@</span><br><span> #define SSLAPI=
 SSLAPI_MBEDTLS</span><br><span> #endif</span><br><span> </span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+/* Two maximum-size TLS records; exce=
ss input remains in the reliable window=2E */</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+#define TLS_CIPHERTEXT_BUF_SIZE 32768</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> /* Ensure tha=
t SSLAPI got a sane value if SSL is disabled or unknown */</span><br><span>=
 #ifndef SSLAPI</span><br><span> #define SSLAPI SSLAPI_NONE</span><br><span=
>diff --git a/src/openvpn/ssl_mbedtls=2Ec b/src/openvpn/ssl_mbedtls=2Ec</sp=
an><br><span>index b679fb7=2E=2E1283e81 100644</span><br><span>--- a/src/op=
envpn/ssl_mbedtls=2Ec</span><br><span>+++ b/src/openvpn/ssl_mbedtls=2Ec</sp=
an><br><span>@@ -665,6 +665,7 @@</span><br><span>         buf_free_entry(cu=
r_block);</span><br><span>     }</span><br><span>     buf-&gt;last_block =
=3D NULL;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    buf-&g=
t;total_bytes =3D 0;</span><br><span> }</span><br><span> </span><br><span> =
static int</span><br><span>@@ -707,6 +708,7 @@</span><br><span>         }</=
span><br><span>     }</span><br><span> </span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    in-&gt;total_bytes -=3D read_len;</span><br><span> =
    return (int)read_len;</span><br><span> }</span><br><span> </span><br><s=
pan>@@ -744,6 +746,7 @@</span><br><span>     }</span><br><span> </span><br>=
<span>     out-&gt;last_block =3D new_block;</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    out-&gt;total_bytes +=3D len;</span><br><span>=
 </span><br><span>     return (int)len;</span><br><span> }</span><br><span>=
@@ -1104,6 +1107,11 @@</span><br><span>         return 0;</span><br><span> =
    }</span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    if (ks-&gt;bio_ctx-&gt;in=2Etotal_bytes + BLENZ(buf) &gt; TLS_CIPHE=
RTEXT_BUF_SIZE)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        return 0;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+</span><br><span>     retval =3D e=
ndless_buf_write(&amp;ks-&gt;bio_ctx-&gt;in, BPTR(buf), BLENZ(buf));</span>=
<br><span> </span><br><span>     if (retval &lt; 0)</span><br><span>diff --=
git a/src/openvpn/ssl_mbedtls=2Eh b/src/openvpn/ssl_mbedtls=2Eh</span><br><=
span>index d2aa1c8=2E=2Ed8ed47b 100644</span><br><span>--- a/src/openvpn/ss=
l_mbedtls=2Eh</span><br><span>+++ b/src/openvpn/ssl_mbedtls=2Eh</span><br><=
span>@@ -52,6 +52,7 @@</span><br><span>     size_t data_start;</span><br><s=
pan>     buffer_entry *first_block;</span><br><span>     buffer_entry *last=
_block;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    size_t t=
otal_bytes;</span><br><span> } endless_buffer;</span><br><span> </span><br>=
<span> typedef struct</span><br><span>diff --git a/src/openvpn/ssl_openssl=
=2Ec b/src/openvpn/ssl_openssl=2Ec</span><br><span>index 41ec9c3=2E=2Ef8b46=
cd 100644</span><br><span>--- a/src/openvpn/ssl_openssl=2Ec</span><br><span=
>+++ b/src/openvpn/ssl_openssl=2Ec</span><br><span>@@ -2299,6 +2299,11 @@</=
span><br><span> </span><br><span>     ASSERT(NULL !=3D ks_ssl);</span><br><=
span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (BIO_c=
trl_pending(ks_ssl-&gt;ct_in) + BLENZ(buf) &gt; TLS_CIPHERTEXT_BUF_SIZE)</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        return 0;</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+</span><br><span>     ret =3D bio_write(ks_ssl-&gt;c=
t_in, BPTR(buf), BLEN(buf), &quot;tls_write_ciphertext&quot;);</span><br><s=
pan>     bio_write_post(ret, buf);</span><br><span> </span><br><span>diff -=
-git a/tests/unit_tests/openvpn/test_ssl=2Ec b/tests/unit_tests/openvpn/tes=
t_ssl=2Ec</span><br><span>index 9a28a9d=2E=2E198da15 100644</span><br><span=
>--- a/tests/unit_tests/openvpn/test_ssl=2Ec</span><br><span>+++ b/tests/un=
it_tests/openvpn/test_ssl=2Ec</span><br><span>@@ -1145,6 +1145,47 @@</span>=
<br><span>     gc_free(&amp;gc);</span><br><span> }</span><br><span> </span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+/*</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ * key_state_write_ciphertext() must retu=
rn 0 (&quot;retry later&quot;) instead of</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+ * buffering ciphertext without limit while the TLS l=
ibrary does not read</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+ * it, so that the remaining packets stay in the reliable window=2E</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+test_write_ciphertext_backpressure(void **state)<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    (void)state;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    struct tls_root_ctx ctx =3D { 0 };</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct tls_options=
 session_opt =3D { 0 };</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    struct tls_session session =3D { =2Eopt =3D &amp;session_opt };</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct key_state_ss=
l ks_ssl;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    tls_ctx_new(&amp;ctx);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    tls_ctx_load_cert_=
file(&amp;ctx, unittest_cert, true);</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    assert_int_equal(tls_ctx_load_priv_file(&amp;ctx, unit=
test_key, true), 0);</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    key_state_ssl_init(&amp;ks_ssl, &amp;ctx, true, &amp;session);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    struct buffer buf =3D alloc_buf(1024);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    for (int i =3D 0; i &lt; TLS_CIPHERTE=
XT_BUF_SIZE / 1024; i++)</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        b=
uf=2Elen =3D 1024;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       memset(BPTR(&amp;buf), 0x41, 1024);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        assert_int_equal(key_state_write_ciphertext(=
&amp;ks_ssl, &amp;buf), 1);</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+        assert_int_equal(BLEN(&amp;buf), 0);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    /* buffer is full: the packet must be left untouched for a retry */</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    buf=2Elen =3D 1024=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    memset(BPTR(&a=
mp;buf), 0x41, 1024);</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    assert_int_equal(key_state_write_ciphertext(&amp;ks_ssl, &amp;buf), 0=
);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_eq=
ual(BLEN(&amp;buf), 1024);</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    assert_int_equal(*BPTR(&amp;buf), 0x41);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    free_buf(&amp;buf);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    key_state_ssl_free(&amp;ks_ssl);</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    tls_ctx_free(&amp;ctx);</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+</span><br><span> int</span><br><span> main(void)=
</span><br><span> {</span><br><span>@@ -1154,6 +1195,7 @@</span><br><span> =
        cmocka_unit_test(crypto_pem_encode_certificate),</span><br><span>  =
       cmocka_unit_test(test_load_certificate_and_key),</span><br><span>   =
      cmocka_unit_test(test_load_certificate_and_key_uri),</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_write_=
ciphertext_backpressure),</span><br><span>         cmocka_unit_test(test_da=
ta_channel_roundtrip_aes_128_gcm),</span><br><span>         cmocka_unit_tes=
t(test_data_channel_roundtrip_aes_128_gcm_epoch),</span><br><span>         =
cmocka_unit_test(test_data_channel_roundtrip_aes_192_gcm),</span><br></pre>=
<p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/251=
7?usp=3Demail">change 2517</a>=2E To unsubscribe, or for help writing mail =
filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Dema=
il">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/Email=
Message"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg=
/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2517?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Chan=
ge"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: newchan=
ge </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div =
style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:=
none"> Gerrit-Change-Id: Iba1508fab0d8bebfef2cacd319383a1a5b9bf8dd </div>
<=
div style=3D"display:none"> Gerrit-Change-Number: 2517 </div>
<div style=3D=
"display:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerr=
it-Owner: Hansaem Wi &lt;hansaemw@gmail=2Ecom&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt;=
 </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-d=
evel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerr=
it-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</bod=
y></html>
--qdjq4Hozv7Q=--


--===============6661729303664024908==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6661729303664024908==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6661729303664024908==--

