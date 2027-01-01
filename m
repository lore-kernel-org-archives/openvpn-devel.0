Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47EBA606A31F
	for <openvpn-devel@archiver.kernel.org>; Fri,  1 Jan 2027 17:54:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=IUJZHZCl;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=CL5eBZiP;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=ICQTY/J6;
	dkim=neutral header.d=f3wireless.com header.i=@f3wireless.com header.a=rsa-sha256 header.s=google header.b=UqRPNoM9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:To:Message-ID:Date:MIME-Version:From:Sender:Reply-To:Cc:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Unsubscribe-Post:List-Owner;
	bh=vA0sS1yMAx2w+oG5A7DvqK6oqF/ENCwEKe69vVP6klQ=; b=IUJZHZCll0S3G9g17FL0EXxNPX
	Fs5HrC1aLkW0vCXguiiWrJggkIQWUQnpz5GdXDUQvzzximIpaZ8CWzDM4MGuhqrHwn7smPg/CakOK
	1JwunqlWgtbwRIBzNdVkUv5JIeVZKK0d6Af5ehdkbmjGtcMpcvHb6MtMjCITgA43BK2M=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xjgpJ-000000007pu-0XjF;
	Fri, 01 Jan 2027 17:54:05 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chris@f3wireless.com>) id 1xjgpH-000000007pf-2l3D
 for openvpn-devel@lists.sourceforge.net;
 Fri, 01 Jan 2027 17:54:03 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:To:Subject:Message-ID:Date:
 MIME-Version:From:Sender:Reply-To:Cc:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=lake1IZZyleq3UKEF6dgJ+o2m8GmGmDG5shn/BtmzJw=; b=CL5eBZiP39kuAnYTWzm3iEmSYD
 ewCas2fkcak7tlzleqdTte9RN64xMtv4lkcsGWcsQBC3aB32H2WcyiYxMA+LXPzsU/PX+UCWA2+a/
 jLURKZoA6NqyZ4/Wst0ZqUUeYIZt+elhuFScVnIcW3udWl1r8MZMX50tCsq5rZEXglIA=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:To:Subject:Message-ID:Date:MIME-Version:From:Sender:Reply-To
 :Cc:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=lake1IZZyleq3UKEF6dgJ+o2m8GmGmDG5shn/BtmzJw=; b=ICQTY/J6qzKV3nLFM9pK6SUiw6
 392zz12FtKqo+5jqs3DPC076V+S0QkqWKGEK3a8aPDLOelWiM/E59n3BFw9UM96hVXiH+f04JQEM9
 U5TJiUdws+gsTkWJIeuYKVA0MUtBIJ8hzg6YUndOXuzB1bS4G2+5ZsVi81ig/1/hAPpg=;
Received: from mail-lj1-f173.google.com ([209.85.208.173])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xjgpH-000000007rP-0oOC for openvpn-devel@lists.sourceforge.net;
 Fri, 01 Jan 2027 17:54:03 +0000
Received: by mail-lj1-f173.google.com with SMTP id
 38308e7fff4ca-3c50f9a4c51so43162361fa.0
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 01 Jan 2027 09:54:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798826036; cv=none;
 d=google.com; s=arc-20260327;
 b=YZaiGixjJY9c6BxfpgMVXKD67ggGhnwN6jTxUTcmBADSOqD/YEoKG3QXBY38nnvnpW
 +3P6VNWZj/N+MQqiZcyMheobrWud8CM5fFlKBpLIVkHvOrp8aD8CUyw2+8eUZNaZAijG
 JbVc+vvden/hrpisvubnFCvaZi3AVuFruWoJtWgs4QKH5POLQP0ysddEWVf2zUKzcFiH
 W2M34QzFboWyzJlfh9lyI4pdCwn8IxeDrUmU1cb7VNSWltK31xfx0q5AEqNAAqUPg4gl
 INu83tztnQ+GTSK4Xmhen9RFVVfblNoag970s9idrZsouH7WY3kakr2uNK9ZBrjqHz9e
 dW9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=to:subject:message-id:date:mime-version:from:dkim-signature;
 bh=lake1IZZyleq3UKEF6dgJ+o2m8GmGmDG5shn/BtmzJw=;
 fh=4NbAC/LsuMLI0S0hprUlLSLCiHwg6SCAifhH718Jh0Q=;
 b=TPlqd6/fvoTYFFP1U9Vj+jVlH0GeRHEPeT6jeCML3Bm6B59ZsznFs5rvkXqEVLLroh
 0yZBzAg/Fxz5oU+q+VPCnk1Nl64/nm/2wMkSLZg13dX88bm8WJHFoiBn5eV1qBXLLsT0
 TrTAfO2hs7xv9eh+g+z1GsBrYG+M1xVk2N673maO469PW0coVb3Crz8Dx5eJjLQi66Ol
 i/3ARA+gHIgTsbpA3elUKfFFyBGJX6qwL2z6GYp9rB3rvPGNfqR+XJ0Q4SiLQmy1fx7S
 tXUyY7ZUyM4WhGpuhOIgFgriWjsP1tjrgbkDay3/L219MTReml28hJEucw32qdmuN079
 RwMQ==; darn=lists.sourceforge.net
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=f3wireless.com; s=google; t=1798826036; x=1799430836;
 darn=lists.sourceforge.net; 
 h=content-type:to:subject:message-id:date:mime-version:from:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=lake1IZZyleq3UKEF6dgJ+o2m8GmGmDG5shn/BtmzJw=;
 b=UqRPNoM95kVEDlRhC+onmgCjY933l02vaPpQ3OdXFOUrmNvlp+cMUrkiW1tPSdjZNu
 Qrx2mWipLspsAgvwKBf17XJ63+JWRS3y+5Tk0xCup5Raopzu9Fl5YVfJpU/Q3xcD8Xur
 VmON8cjqtJt1iin1xlLc41RmlUoiXaSL2bpdVmZ3LagJhclQdWMm/pRfPVPkoysJ8OZR
 KKkHCBCsx6YDIrkZfNp2JYksavsMaQ5iJ+PbTdQyEjJXGW2oiTLy9qqwIG29eYn26lEz
 Ght7I2W/chWseNPNSjNcR1UmYXJhbfWY3jKmMYn6J+z9zeeN6R6pe8M73LrMxhy2biLu
 Pl3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798826036; x=1799430836;
 h=content-type:to:subject:message-id:date:mime-version:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=lake1IZZyleq3UKEF6dgJ+o2m8GmGmDG5shn/BtmzJw=;
 b=m1srJ5UovCBXunk/IL3eZK57rtgh8xCkcJoJGu84FcA9VhHfoDIOYkXrXrPur1bIvg
 OI6MRg1UYwqKnrEAchrhohi3yemD8IAABeZt73/vvnSKwnpNQBZzndA0UBwy/uMupsp2
 ICC9x9hsAdzYt2U9HD9S1vBJ/vI6AM+xpltUjng4IOXlrWGlur52cIWNyBXWTGfqH6v1
 wrEe/rlsJKUPEBidgq6SL3NHi6cD8kYBnZ/kTlMli9L42eT7QVQztuwmVamP7y/vLd+j
 RNMI7lkBEszmJU81Jurr3k56nG0VslYFkdzgfKJxKjymKQPZ5lvJ4T6ywtPGan15Izy9
 dHUg==
X-Gm-Message-State: AB4q+uGIujbEfitYhTIH0xYVCh+L1KlfZ8lsgti2/AhcSPHXnZsp11Kn
 S9wDkWjlG+jw0m9+ZlyFuEEkZfqnPbuEXCymoYIjKHXIBXUeEMF17b3mypKp/fX2SiBAAXHcdGJ
 /30vLXdJG3AEU1r7ehfoGXAUFTHHYfP6MyRFOjvlxx/JtwrkC1ieRgj8=
X-Gm-Gg: AZFdTZeUmDYR2+FL8yHbBBj3jhvHKpUbBaKvYYc+UtwbMBsw6NXb/BBKl2qlOlJCm00
 R2JhG8VPRwUOViP2V7OIfpZ7sGOagMiKUt1sdAEl5fFD6c22OHAo1jroIR/9Afx3ZDmKYTYUKtA
 cHUhoMQvXpX+R2ejnrVmwaKi3nKwVo0TmS4i3DmVirMYMZhjQl7uEAB0QkaAxxEVkaqgVwwt+vn
 LPOnvpI9aRmQjIG4SncQceqh3an1Hvw0xTj8HADRSnTWPI2r73eRE3T7HDjfj6o8c8v+Yecmxu9
 MMpcknZduJHD9kuk1/m667Srgw5NLr59qy6L4dfxguaS6alPBCW/yUkC1iykVy4TgJKzMKVY2Lz
 wOno+3F4ZjEwHyZSxEud4Ab/qDGtc9/w7/U14Aw6CtQ8r87Sgct1UwFof8EIdfQvK/ojhDS4end
 OTTILLwWO+SjflqEOG/cka2Z5QajqLXEX7+VKxapxV/P2VQdwmysfWgmV/x7+v0xJYoB1+zvAe
X-Received: by 2002:a17:907:3e8d:b0:c55:c7ee:93a2 with SMTP id
 a640c23a62f3a-c59ea81982cmr2008766966b.24.1798824624874; Fri, 01 Jan 2027
 09:30:24 -0800 (PST)
Received: from 586030565299 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 1 Jan 2027 09:30:24 -0800
From: Chris Anderson <chris@f3wireless.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 1 Jan 2027 09:30:23 -0800
X-Gm-Features: Aa3M54rDzMXukxqgabanILpRKwpw1PiSsCidQ96TF67ULrdAxV5Wjj6UkYku_ck
Message-ID: <CAHXew1s--2dC+iPexb9FOpgotJx=kq8L7dwBRaqZ7RsJxZr+ow@mail.gmail.com>
To: openvpn-devel@lists.sourceforge.net
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xjgpH-000000007rP-0oOC
Subject: [Openvpn-devel] [PATCH] pkcs11_openssl: drop errors queued by a
 successful PKCS#11 sign
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Some PKCS#11 modules use the same libcrypto as OpenVPN and leave
errors in its error queue even when the sign operation succeeds.
libykcs11 2.7.3 (yubico-piv-tool) calls EVP_PKEY_get0_RSA() on every
key in C_SignInit, which queues EVP_R_EXPECTING_AN_RSA_KEY for an EC
key. xkey_pkcs11h_sign() returns success, but SSL_get_error() reports
SSL_ERROR_SSL whenever the error queue is not empty, and the
handshake fails:

  OpenSSL: error:0300007F:digital envelope routines::expecting an rsa key:
  TLS Error: TLS handshake failed

Set an error mark before pkcs11h_certificate_signAny_ex() and, when
it returns CKR_OK, pop the errors queued after the mark. Errors
queued before the call are kept. When the sign fails, only the mark
is removed, so the errors still reach the log. Whether the sign
succeeded is still decided by the PKCS#11 return value alone, and a
bad signature still fails the handshake at the peer.

Tested on Windows 10 22H2 with v2.7.9 plus this change (MSVC build,
OpenSSL 3.6.5), libykcs11 2.7.3 and a YubiKey 5 FIPS (firmware 5.7.4)
with an EC P-256 key, OpenSSL 3.5.9 FIPS provider under a
configuration that activates only fips and base, TLS 1.3 and
TLS 1.2: the handshake completes and the tunnel comes up, including
rekeys. The same setup without this change fails as above.

On Linux (Ubuntu 26.04, gcc 15.2, OpenSSL 3.6.5), master with this
change builds with --enable-werror and make check passes, including
the pkcs11 unit test with SoftHSM2.

Github: OpenVPN/openvpn#851
Signed-off-by: Chris Anderson <chris@f3wireless.com>
---
 src/openvpn/pkcs11_openssl.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/src/openvpn/pkcs11_openssl.c b/src/openvpn/pkcs11_openssl.c
index ebf13f52..481f9fa3 100644
--- a/src/openvpn/pkcs11_openssl.c
+++ b/src/openvpn/pkcs11_openssl.c
@@ -39,6 +39,7 @@
 #include "ssl_verify.h"
 #include "xkey_common.h"
 #include <pkcs11-helper-1.0/pkcs11h-openssl.h>
+#include <openssl/err.h>

 #ifdef HAVE_XKEY_PROVIDER
 static XKEY_EXTERNAL_SIGN_fn xkey_pkcs11h_sign;
@@ -214,10 +215,17 @@ xkey_pkcs11h_sign(void *handle, unsigned char
*sig, size_t *siglen, const unsign
         ASSERT(0); /* coding error -- we couldnt have created any such key */
     }

+    /* Some PKCS#11 modules use our libcrypto and leave errors in its error
+     * queue even when the sign succeeds (libykcs11 2.7.3 with EC keys calls
+     * EVP_PKEY_get0_RSA on every key). libssl treats any queued error as
+     * fatal, so drop only what was queued during a successful sign. */
+    ERR_set_mark();
     if (CKR_OK != pkcs11h_certificate_signAny_ex(cert, &mech, tbs,
tbslen, sig, siglen))
     {
+        ERR_clear_last_mark(); /* failure: keep the errors for the log */
         return 0;
     }
+    ERR_pop_to_mark();
     if (strcmp(sigalg.keytype, "EC"))
     {
         return 1;
-- 
2.53.0


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
