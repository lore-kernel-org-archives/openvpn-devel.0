Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DBB4606A31F
	for <openvpn-devel@archiver.kernel.org>; Wed, 30 Dec 2026 12:32:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=lw/IGxjG;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=LCjuPf++;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=PZyig8Qz;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Y1OOqZX6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tdaajeTWszrsg8lDCwVX62YDBDXw3zIWJJHTY6aueWw=; b=lw/IGxjG04vgQE++Jz1UHRX/4h
	/ckNu5JWcjBpClrnUof34jUEyaAJNI3LfoRpsAp1bTFRqc61JQ9eChR+COjnQnubsHnvVlTAlpAQE
	1Jc2VjnCj5DqoumA4HkSYqw0M0dGLniZh1qsNXE+TErkrrtyLEDyJM+6SheDOmbf3yaQ=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xisqj-000000002wt-26mm;
	Wed, 30 Dec 2026 12:32:13 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xisqi-000000002wm-1fX6
 for openvpn-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 12:32:12 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Z6lzMSkMXQZaq5Adwx2dOLOEQSCa/Mna/8fw+ar/Qe4=; b=LCjuPf++UXcZM2O9pDjo4WJH4u
 mYm2MRALUmnfH8nbz1LmVF5kKHu35lT8cTl83cYmtPz4O+NzWp1sKNbcv0lLXl+VcIBFFWSoOx8VQ
 gWJOECXznSQjySuDD/nA6ILscYQx+5r1yNY8a/bYg8VEC7XOSo9pe8adI6TJfjpw0Pzc=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Z6lzMSkMXQZaq5Adwx2dOLOEQSCa/Mna/8fw+ar/Qe4=; b=PZyig8QzAgTZMIyXvuonzDO2vJ
 tn1b5PLBAkhRXxzahlmzzfGygQqDJ03pN5znccTIzt0jmRlQaUF+HetXlYSa5LSVZriF635/jFHch
 dCqiKcOAL2IxZvj1EKJI+wMgaLDIoiyzhFGOMkDuHxqRmL52pY9aD7rk6IoMIqlou/BE=;
Received: from mail-wm1-f41.google.com ([209.85.128.41])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xisqg-000000001VA-1odx for openvpn-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 12:32:12 +0000
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4bd84544573so47568455e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 30 Dec 2026 04:32:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798633924; x=1799238724; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Z6lzMSkMXQZaq5Adwx2dOLOEQSCa/Mna/8fw+ar/Qe4=;
 b=Y1OOqZX6oD/vNnRiDO5fnGREnWaPHQzEKkkEYhuUhRW5XKNFe07qo4c2rAW+pGGmhD
 f8QzgKhtWwJcncsUx0fcvMCz+W1u3PoI4szMDnpw0xsPvhIijNJYIRJZcsBUJG22e8Sg
 CVLgUHVcbwRrPNWKRvDOPtNURNgELitrEySD1DRJkcdyb0oG71mXuVnNqVn+OQLPSK0m
 Ld/i7lRwwoIajjMCi6/D62Ub9zS4izPXHxQamyeHXQiQCjZLuCtiruCQJ7VL9NvIK7HQ
 RHm7KmQxBVXitINQqV6Vn8uGaYzySJAU/ZhwLoWU5CoFdJhvrNf87g+X4UF9TQ1/fizZ
 6/Ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798633924; x=1799238724;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=Z6lzMSkMXQZaq5Adwx2dOLOEQSCa/Mna/8fw+ar/Qe4=;
 b=2uQGm0GgOVFv25VKuWrW8Oo6bVvAAU4URoroSI7uSWvhsYD8XrojWZtXGTqR9AQ4u9
 tow23WPGA2wcxxNwFlOb/fIiAy5g6JEP2yOuhfDS508spqjAwiGF6e+SBF9USsvkhsMl
 wVPkU6kejCvcqFr9j2vyMf0l8rTuXURldGTcXGorq6mUmIC2Va7WY0g357kYN1B5cWKL
 Uk8a32+phHg49x1AQS+axa1BPNdm3/puqLS4pw17oV4Z7msGMimk/bZ8oh+VzFsMJpuN
 jvHz82qxz0idvOyoMcuP5pWJSvRr+6+MG8y0UC3phyP1Yqbu5CV+ocewvUakTn2zGMsg
 jf6w==
X-Gm-Message-State: AB4q+uHTv7qUubSc7AkxsSyEu5RrLWIMaYpb7G97Sujifo63E9JOkXos
 A0hDtg/PZa38KdEvmfD6QI1knzIQzcd14RC0in7/g/aqmJSLZjIbglheNTAQ+4dvag4kbL6lT3u
 iry6+ltkM9SyJ1pqjasX8ugagTJ/gEftWRyybgHcRCea7vH/cCTztVlndXMZKQUw7ctf9IduwZD
 ccar2Y8A==
X-Gm-Gg: AZFdTZcbTsZQx3x/PE9gfd97KInQkLKKqfM+WMUcRz7n0L+PpyRpcnbb68HZdLrbhk7
 SSiAkLtqoLHDpWw8vzIbVzo3esJ7APQbetXfdOJ9ACVjkFE+EjEsLLbqxU3o2rbwK0mFdrAGqeD
 YvRjAp55q0zksDCFQLI5+q+7qtt/jPSkTqm7GfPnRI7L1W8cMqbqJxPK3I+8NN+dIwO6h4ZJKww
 Iek5XdDsDH3ET3LiftjndhWKtls9xIOWzu0x1gSOrXBvg34Zb16m34awvC62AimwlpQA6GmSS//
 iYWlobiwi2Sa6r+c8VSRw7FyKaterS6hG1EHzOfogp9jcAIR7ZLSsgDrr4DHTX5DZFIuT7jJ6hM
 fiKxbxzNFSWZtISpseFKZM4HUIdwX6RwTI6r10vdDvJ49hRV2HKnY9nmDZcxPYX3a2hBXoJR7LP
 JM6gx7sV9GgqasQVeuldWxRC++5lCVEcBNEJrcI49HJ7sO/psaTjImID1rG6FQ60TGOiKdjrefS
 wsdpwmU75GDr5FYuB41cS/UuqSLty3pArnXSO/pKhPUGR50ooammn7kvwfXv9uVdYHDJhF03+hX
 oyLW0sCZIgkN0GFsuqHzkSRhAMtQGyb2LdWcB9tx6ed6kTKILUiRTv9spAB+ZRg77SX/ISWyE7M
 m/y5MWyK/teE2QiytM4adbwBPw3AIz9KNw0Z6R/OBb8vJODj21aF1BrSdQcdjL5ea5Pf/PA7xTl
 R40q/E3bBEPxupcUY3PpHgBE99SAwd7XDxDQw4NA==
X-Received: by 2002:a05:600c:3489:b0:4bd:99cb:5dbc with SMTP id
 5b1f17b1804b1-4bdcf85be6dmr412315285e9.4.1798633923441; 
 Wed, 30 Dec 2026 04:32:03 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf4456d0c0sm40344805e9.13.2026.12.30.04.32.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 04:32:02 -0800 (PST)
X-Google-Original-From: "Samuel Tanase (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 30 Dec 2026 12:32:01 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I3d91074a1f6ce03d6081020f441a785ca2fab3c9
X-Gerrit-Change-Number: 2506
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2506?usp=email>
X-Gerrit-Commit: 186d9386fa718c6734177b074a814ee95a9232b1
In-Reply-To: <gerrit.1798583978000.I3d91074a1f6ce03d6081020f441a785ca2fab3c9@gerrit.openvpn.net>
References: <gerrit.1798583978000.I3d91074a1f6ce03d6081020f441a785ca2fab3c9@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4NTgzOTc4MDAwLkkzZDkxMDc0YTFmNmNlMDNkNjA4MTAyMGY0NDFhNzg1Y2EyZmFiM2M5QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <58c32b9829b3db4a6bcd81a9c71a1a403a5a3c71-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.1 (/)
X-Headers-End: 1xisqg-000000001VA-1odx
Subject: [Openvpn-devel] [M] Change in openvpn[master]: ssl_openssl: Accept
 certificate lists of up to 256 KiB
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Samuel Tanase \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: tanase.samuel.00@gmail.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Samuel Tanase \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============4762737846092370599=="
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HTML_MESSAGE,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	MIME_HTML_MOSTLY,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4762737846092370599==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="6W22vKWkiXc="; charset=UTF-8

--6W22vKWkiXc=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Samuel Tanase=2E

Hello Arne Schwabe,=
 

I'd like you to reexamine a change=2E Please visit

    https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2506?usp=3Demail

to look at the new patch set=
 (#2)=2E


Change subject: ssl_openssl: Accept certificate lists of up to 2=
56 KiB
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

ssl_=
openssl: Accept certificate lists of up to 256 KiB

OpenVPN does not call S=
SL_CTX_set_max_cert_list(), so OpenSSL rejects
certificate lists of more th=
an 100 KiB (102400 bytes) from a peer:

  OpenSSL: error:0A000098:SSL routi=
nes::excessive message size

An SLH-DSA-SHA2-256f signature (FIPS 205) has =
49856 bytes=2E If the root and
the sub-CA of a PKI both use it, an ML-DSA-8=
7 certificate and the sub-CA
certificate have about 103 kB together=2E The =
connection then fails, for
example with OpenVPN 2=2E7=2E10 and OpenSSL 3=2E=
5=2E10=2E

Raise the limit to 256 KiB=2E This has room for five certificate=
s with such
a signature, and LibreSSL has the same fixed limit for TLS 1=2E=
3=2E The limit
applies to the peer that receives the list=2E AWS-LC, and Li=
breSSL with
TLS 1=2E2, have the same problem and are fixed too=2E wolfSSL a=
nd Mbed TLS have
a compile-time limit and are not changed=2E

The higher li=
mit has a cost before the peer is authenticated=2E These are
approximate va=
lues for one TLS 1=2E3 connection with OpenSSL 3=2E5=2E10 on a
desktop CPU,=
 the memory is what OpenSSL allocates for the connection:
- A peer that sto=
ps in the middle of the list makes us hold about 380 KiB
  instead of 190 K=
iB=2E
- A peer with a valid certificate can add many small ones=2E OpenSSL =
keeps
  them once the chain has verified, even if the peer never proves tha=
t it
  has the private key: about 2=2E3 MiB instead of 0=2E9 MiB=2E
- Parsi=
ng such a list blocks us for about 20 ms instead of 8 ms, or 110 ms
  inste=
ad of 40 ms with OpenSSL 3=2E0=2E13=2E
With --tls-auth, --tls-crypt or --tl=
s-crypt-v2 this needs a valid key=2E

The OpenSSL default stays at 100 KiB =
for now because of such costs, see
https://github=2Ecom/openssl/openssl/iss=
ues/28720=2E A MaxCertList setting for
openssl=2Ecnf is proposed there; our=
 limit would override it=2E

The new unit test uses the in-memory handshake=
 of test_ssl_handshake()=2E
For this, init_keystate_ssl() now applies the T=
LS options of OpenVPN, so
both sides of test_ssl_handshake() also run our v=
erify callback=2E

Assisted-by: Claude Code:claude-opus-5-6
Change-Id: I3d9=
1074a1f6ce03d6081020f441a785ca2fab3c9
Signed-off-by: Samuel Tanase <tanase=
=2Esamuel=2E00@gmail=2Ecom>
---
M Changes=2Emd
M src/openvpn/ssl_openssl=2E=
c
M tests/unit_tests/openvpn/test_ssl=2Ec
3 files changed, 100 insertions(+=
), 4 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn r=
efs/changes/06/2506/2

diff --git a/Changes=2Emd b/Changes=2Emd
index a2f2a=
69=2E=2Eb210408 100644
--- a/Changes=2Emd
+++ b/Changes=2Emd
@@ -57,6 +57,1=
6 @@
   command sources `dns_vars_file`, you can remove that, the variable =
is no
   longer set=2E
 
+* **Larger certificate chains are accepted**
+
+ =
 (OpenSSL backend, except with wolfSSL:) The TLS message with the certifica=
tes
+  of a peer can now have up to 256 KiB=2E The default limit of OpenSSL=
 is 100
+  KiB, which is too small for certificate chains with large post-q=
uantum
+  signatures such as SLH-DSA-SHA2-256f=2E The peer that receives su=
ch a chain has
+  to be updated=2E Chains get smaller if intermediate CA ce=
rtificates are in
+  `--cert` or `--extra-certs` instead of `--ca`: the roo=
t certificate, which
+  stays only in `--ca`, is then not sent=2E
+
 ## Mai=
ntainer-visible changes
 
 - The configure-time option `--enable-debug` is =
no longer  available
diff --git a/src/openvpn/ssl_openssl=2Ec b/src/openvpn=
/ssl_openssl=2Ec
index 51af288=2E=2E05a4d80 100644
--- a/src/openvpn/ssl_op=
enssl=2Ec
+++ b/src/openvpn/ssl_openssl=2Ec
@@ -87,6 +87,18 @@
 
 int mydat=
a_index; /* GLOBAL */
 
+/*
+ * Maximum size of the certificate list we acc=
ept from a peer=2E
+ *
+ * The OpenSSL default of 100 KiB leaves no room fo=
r more than two of the
+ * largest SLH-DSA signatures (FIPS 205), which hav=
e 49856 bytes=2E 256 KiB has
+ * room for five certificates with such a sig=
nature and about 2=2E5 kB of other
+ * data each=2E It also equals the fixe=
d limit of the LibreSSL TLS 1=2E3
+ * implementation=2E The limit exists be=
cause the list is buffered and parsed
+ * before the peer is authenticated,=
 so do not raise it without need=2E
+ */
+#define TLS_MAX_CERT_LIST_SIZE (2=
56 * 1024)
+
 void
 tls_init_lib(void)
 {
@@ -300,6 +312,9 @@
 #endif
     =
SSL_CTX_set_session_cache_mode(ctx->ctx, SSL_SESS_CACHE_OFF);
     SSL_CTX_=
set_default_passwd_cb(ctx->ctx, pem_password_callback);
+#ifdef SSL_CTX_set=
_max_cert_list
+    SSL_CTX_set_max_cert_list(ctx->ctx, TLS_MAX_CERT_LIST_S=
IZE);
+#endif
 
     /* Require peer certificate verification */
     int v=
erify_flags =3D SSL_VERIFY_PEER | SSL_VERIFY_FAIL_IF_NO_PEER_CERT;
diff --g=
it a/tests/unit_tests/openvpn/test_ssl=2Ec b/tests/unit_tests/openvpn/test_=
ssl=2Ec
index eca5194=2E=2Eed06229 100644
--- a/tests/unit_tests/openvpn/te=
st_ssl=2Ec
+++ b/tests/unit_tests/openvpn/test_ssl=2Ec
@@ -1227,12 +1227,13=
 @@
 }
 
 static struct key_state_ssl *
-init_keystate_ssl(struct gc_arena =
*gc, bool is_server)
+init_keystate_ssl(struct gc_arena *gc, bool is_server=
, unsigned int ssl_flags)
 {
     struct tls_root_ctx *ctx;
     ALLOC_OBJ_=
CLEAR(ctx, struct tls_root_ctx);
 
     tls_ctx_new(ctx);
+    assert_true(=
tls_ctx_set_options(ctx, ssl_flags));
 
     /* use default profile=2E mbed=
 TLS requires this to work */
     tls_ctx_set_cert_profile(ctx, NULL);
@@ =
-1264,6 +1265,7 @@
      * in mock_ssl_dependencies=2Ec */
     session->op=
t =3D tls_opt;
     session->opt->ssl_ctx =3D ctx;
+    session->opt->ssl_f=
lags =3D ssl_flags;
     session->opt->verify_hash_no_ca =3D true;
 
     k=
ey_state_ssl_init(ks_ssl, ctx, is_server, session);
@@ -1277,8 +1279,8 @@
 =
    struct gc_arena gc =3D gc_new();
 
 
-    struct key_state_ssl *ks_ssl_=
client =3D init_keystate_ssl(&gc, false);
-    struct key_state_ssl *ks_ssl=
_server =3D init_keystate_ssl(&gc, true);
+    struct key_state_ssl *ks_ssl=
_client =3D init_keystate_ssl(&gc, false, 0);
+    struct key_state_ssl *ks=
_ssl_server =3D init_keystate_ssl(&gc, true, 0);
 
 
     const int max_ssl=
_iterations =3D 5;
@@ -1355,6 +1357,74 @@
     gc_free(&gc);
 }
 
+#if defi=
ned(ENABLE_CRYPTO_OPENSSL) && defined(SSL_CTX_set_max_cert_list)
+/**
+ * D=
o a TLS handshake in which the server sends a list of certificates that has=

+ * at least \c list_size bytes=2E
+ *
+ * @return true if both sides comp=
lete the handshake
+ */
+static bool
+handshake_with_certificate_list(int l=
ist_size, unsigned int ssl_flags)
+{
+    struct gc_arena gc =3D gc_new();
=
+    struct key_state_ssl *client =3D init_keystate_ssl(&gc, false, ssl_fla=
gs);
+    struct key_state_ssl *server =3D init_keystate_ssl(&gc, true, ssl=
_flags);
+
+    /* A system-wide policy can also disable single TLS version=
s */
+    SSL_clear_options(client->ssl, SSL_OP_NO_TLSv1_2 | SSL_OP_NO_TLSv=
1_3);
+    SSL_clear_options(server->ssl, SSL_OP_NO_TLSv1_2 | SSL_OP_NO_TLS=
v1_3);
+
+    /* Only the size of the list matters, so repeat the same cert=
ificate */
+    X509 *cert =3D SSL_get_certificate(server->ssl);
+    const=
 int cert_size =3D i2d_X509(cert, NULL);
+    assert_true(cert_size > 0);
+=
    for (int size =3D cert_size; size < list_size; size +=3D cert_size)
+  =
  {
+        assert_int_equal(SSL_add1_chain_cert(server->ssl, cert), 1);
+=
    }
+
+    struct buffer read_client =3D alloc_buf_gc(1024, &gc);
+    st=
ruct buffer read_server =3D alloc_buf_gc(1024, &gc);
+    bool finished =3D=
 false;
+    for (int i =3D 0; i < 10 && !finished; i++)
+    {
+        xf=
er(client, server, &read_client, &read_server);
+        finished =3D SSL_i=
s_init_finished(client->ssl) && SSL_is_init_finished(server->ssl);
+    }
+=

+    key_state_ssl_free(client);
+    key_state_ssl_free(server);
+    gc_=
free(&gc);
+    return finished;
+}
+#endif /* if defined(ENABLE_CRYPTO_OPE=
NSSL) && defined(SSL_CTX_set_max_cert_list) */
+
+static void
+test_large_c=
ertificate_list(void **state)
+{
+    (void)state;
+#if defined(ENABLE_CRYP=
TO_OPENSSL) && defined(SSL_CTX_set_max_cert_list)
+    const unsigned int t=
ls_version[] =3D { TLS_VER_1_2, TLS_VER_1_3 };
+
+    for (size_t i =3D 0; =
i < SIZE(tls_version); i++)
+    {
+        /* Set both limits, the default=
s can come from a system-wide policy */
+        const unsigned int ssl_fla=
gs =3D (tls_version[i] << SSLF_TLS_VERSION_MIN_SHIFT)
+                    =
                   | (tls_version[i] << SSLF_TLS_VERSION_MAX_SHIFT);
+
+   =
     /* a single certificate */
+        assert_true(handshake_with_certifi=
cate_list(0, ssl_flags));
+        /* just below our limit of 256 KiB, the =
default of OpenSSL is 100 KiB */
+        assert_true(handshake_with_certif=
icate_list(250 * 1024, ssl_flags));
+        /* just above our limit */
+  =
      assert_false(handshake_with_certificate_list(260 * 1024, ssl_flags));=

+    }
+#else
+    skip();
+#endif
+}
+
 int
 main(void)
 {
@@ -1389,7 +14=
59,8 @@
         cmocka_unit_test(test_acc_common_protocols),
         cmoc=
ka_unit_test(test_acc_send_message),
         cmocka_unit_test(test_list_in=
tersection),
-        cmocka_unit_test(test_ssl_handshake)
+        cmocka_=
unit_test(test_ssl_handshake),
+        cmocka_unit_test(test_large_certifi=
cate_list)
     };
 
 #if defined(ENABLE_CRYPTO_OPENSSL)

-- 
To view, visi=
t https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2506?usp=3Demail
To unsubscrib=
e, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/s=
ettings?usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Project: openvp=
n
Gerrit-Branch: master
Gerrit-Change-Id: I3d91074a1f6ce03d6081020f441a785c=
a2fab3c9
Gerrit-Change-Number: 2506
Gerrit-PatchSet: 2
Gerrit-Owner: Samuel=
 Tanase <tanase=2Esamuel=2E00@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <a=
rne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2E=
sourceforge=2Enet>
Gerrit-Attention: Samuel Tanase <tanase=2Esamuel=2E00@gm=
ail=2Ecom>

--6W22vKWkiXc=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Samuel Tanase=2E </p>
<p>Samuel Tanase <strong>upload=
ed patch set #2</strong> to this change=2E</p><p><a href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2506?usp=3Demail">View Change</a></p><pre clas=
s=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-wr=
ap;">ssl_openssl: Accept certificate lists of up to 256 KiB<br><br>OpenVPN =
does not call SSL_CTX_set_max_cert_list(), so OpenSSL rejects<br>certificat=
e lists of more than 100 KiB (102400 bytes) from a peer:<br><br>  OpenSSL: =
error:0A000098:SSL routines::excessive message size<br><br>An SLH-DSA-SHA2-=
256f signature (FIPS 205) has 49856 bytes=2E If the root and<br>the sub-CA =
of a PKI both use it, an ML-DSA-87 certificate and the sub-CA<br>certificat=
e have about 103 kB together=2E The connection then fails, for<br>example w=
ith OpenVPN 2=2E7=2E10 and OpenSSL 3=2E5=2E10=2E<br><br>Raise the limit to =
256 KiB=2E This has room for five certificates with such<br>a signature, an=
d LibreSSL has the same fixed limit for TLS 1=2E3=2E The limit<br>applies t=
o the peer that receives the list=2E AWS-LC, and LibreSSL with<br>TLS 1=2E2=
, have the same problem and are fixed too=2E wolfSSL and Mbed TLS have<br>a=
 compile-time limit and are not changed=2E<br><br>The higher limit has a co=
st before the peer is authenticated=2E These are<br>approximate values for =
one TLS 1=2E3 connection with OpenSSL 3=2E5=2E10 on a<br>desktop CPU, the m=
emory is what OpenSSL allocates for the connection:<br>- A peer that stops =
in the middle of the list makes us hold about 380 KiB<br>  instead of 190 K=
iB=2E<br>- A peer with a valid certificate can add many small ones=2E OpenS=
SL keeps<br>  them once the chain has verified, even if the peer never prov=
es that it<br>  has the private key: about 2=2E3 MiB instead of 0=2E9 MiB=
=2E<br>- Parsing such a list blocks us for about 20 ms instead of 8 ms, or =
110 ms<br>  instead of 40 ms with OpenSSL 3=2E0=2E13=2E<br>With --tls-auth,=
 --tls-crypt or --tls-crypt-v2 this needs a valid key=2E<br><br>The OpenSSL=
 default stays at 100 KiB for now because of such costs, see<br>https://git=
hub=2Ecom/openssl/openssl/issues/28720=2E A MaxCertList setting for<br>open=
ssl=2Ecnf is proposed there; our limit would override it=2E<br><br>The new =
unit test uses the in-memory handshake of test_ssl_handshake()=2E<br>For th=
is, init_keystate_ssl() now applies the TLS options of OpenVPN, so<br>both =
sides of test_ssl_handshake() also run our verify callback=2E<br><br>Assist=
ed-by: Claude Code:claude-opus-5-6<br>Change-Id: I3d91074a1f6ce03d6081020f4=
41a785ca2fab3c9<br>Signed-off-by: Samuel Tanase &lt;tanase=2Esamuel=2E00@gm=
ail=2Ecom&gt;<br>---<br>M Changes=2Emd<br>M src/openvpn/ssl_openssl=2Ec<br>=
M tests/unit_tests/openvpn/test_ssl=2Ec<br>3 files changed, 100 insertions(=
+), 4 deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family:=
 monospace,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenv=
pn=2Enet:29418/openvpn refs/changes/06/2506/2</pre><pre style=3D"font-famil=
y: monospace,monospace; white-space: pre-wrap;"><span>diff --git a/Changes=
=2Emd b/Changes=2Emd</span><br><span>index a2f2a69=2E=2Eb210408 100644</spa=
n><br><span>--- a/Changes=2Emd</span><br><span>+++ b/Changes=2Emd</span><br=
><span>@@ -57,6 +57,16 @@</span><br><span>   command sources `dns_vars_file=
`, you can remove that, the variable is no</span><br><span>   longer set=2E=
</span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+*=
 **Larger certificate chains are accepted**</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+  (OpenSSL backend, except with wolfSSL:) The TLS message with the cer=
tificates</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  of a pee=
r can now have up to 256 KiB=2E The default limit of OpenSSL is 100</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+  KiB, which is too small f=
or certificate chains with large post-quantum</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+  signatures such as SLH-DSA-SHA2-256f=2E The pee=
r that receives such a chain has</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+  to be updated=2E Chains get smaller if intermediate CA certi=
ficates are in</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  `--=
cert` or `--extra-certs` instead of `--ca`: the root certificate, which</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+  stays only in `--ca`,=
 is then not sent=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+</span><br><span> ## Maintainer-visible changes</span><br><span> </span><b=
r><span> - The configure-time option `--enable-debug` is no longer  availab=
le</span><br><span>diff --git a/src/openvpn/ssl_openssl=2Ec b/src/openvpn/s=
sl_openssl=2Ec</span><br><span>index 51af288=2E=2E05a4d80 100644</span><br>=
<span>--- a/src/openvpn/ssl_openssl=2Ec</span><br><span>+++ b/src/openvpn/s=
sl_openssl=2Ec</span><br><span>@@ -87,6 +87,18 @@</span><br><span> </span><=
br><span> int mydata_index; /* GLOBAL */</span><br><span> </span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+/*</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+ * Maximum size of the certificate list we accept fro=
m a peer=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+ * The OpenSSL default of=
 100 KiB leaves no room for more than two of the</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+ * largest SLH-DSA signatures (FIPS 205), whic=
h have 49856 bytes=2E 256 KiB has</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+ * room for five certificates with such a signature and about=
 2=2E5 kB of other</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
* data each=2E It also equals the fixed limit of the LibreSSL TLS 1=2E3</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+ * implementation=2E Th=
e limit exists because the list is buffered and parsed</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+ * before the peer is authenticated, so =
do not raise it without need=2E</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+ */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#def=
ine TLS_MAX_CERT_LIST_SIZE (256 * 1024)</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+</span><br><span> void</span><br><span> tls_init_lib(vo=
id)</span><br><span> {</span><br><span>@@ -300,6 +312,9 @@</span><br><span>=
 #endif</span><br><span>     SSL_CTX_set_session_cache_mode(ctx-&gt;ctx, SS=
L_SESS_CACHE_OFF);</span><br><span>     SSL_CTX_set_default_passwd_cb(ctx-&=
gt;ctx, pem_password_callback);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+#ifdef SSL_CTX_set_max_cert_list</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    SSL_CTX_set_max_cert_list(ctx-&gt;ctx, TLS_MAX=
_CERT_LIST_SIZE);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#e=
ndif</span><br><span> </span><br><span>     /* Require peer certificate ver=
ification */</span><br><span>     int verify_flags =3D SSL_VERIFY_PEER | SS=
L_VERIFY_FAIL_IF_NO_PEER_CERT;</span><br><span>diff --git a/tests/unit_test=
s/openvpn/test_ssl=2Ec b/tests/unit_tests/openvpn/test_ssl=2Ec</span><br><s=
pan>index eca5194=2E=2Eed06229 100644</span><br><span>--- a/tests/unit_test=
s/openvpn/test_ssl=2Ec</span><br><span>+++ b/tests/unit_tests/openvpn/test_=
ssl=2Ec</span><br><span>@@ -1227,12 +1227,13 @@</span><br><span> }</span><b=
r><span> </span><br><span> static struct key_state_ssl *</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-init_keystate_ssl(struct gc_arena *gc, b=
ool is_server)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+init_=
keystate_ssl(struct gc_arena *gc, bool is_server, unsigned int ssl_flags)</=
span><br><span> {</span><br><span>     struct tls_root_ctx *ctx;</span><br>=
<span>     ALLOC_OBJ_CLEAR(ctx, struct tls_root_ctx);</span><br><span> </sp=
an><br><span>     tls_ctx_new(ctx);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    assert_true(tls_ctx_set_options(ctx, ssl_flags));</span=
><br><span> </span><br><span>     /* use default profile=2E mbed TLS requir=
es this to work */</span><br><span>     tls_ctx_set_cert_profile(ctx, NULL)=
;</span><br><span>@@ -1264,6 +1265,7 @@</span><br><span>      * in mock_ssl=
_dependencies=2Ec */</span><br><span>     session-&gt;opt =3D tls_opt;</spa=
n><br><span>     session-&gt;opt-&gt;ssl_ctx =3D ctx;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    session-&gt;opt-&gt;ssl_flags =3D ssl=
_flags;</span><br><span>     session-&gt;opt-&gt;verify_hash_no_ca =3D true=
;</span><br><span> </span><br><span>     key_state_ssl_init(ks_ssl, ctx, is=
_server, session);</span><br><span>@@ -1277,8 +1279,8 @@</span><br><span>  =
   struct gc_arena gc =3D gc_new();</span><br><span> </span><br><span> </sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-    struct key_state_ssl =
*ks_ssl_client =3D init_keystate_ssl(&amp;gc, false);</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    struct key_state_ssl *ks_ssl_server =3D=
 init_keystate_ssl(&amp;gc, true);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    struct key_state_ssl *ks_ssl_client =3D init_keystate_ss=
l(&amp;gc, false, 0);</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    struct key_state_ssl *ks_ssl_server =3D init_keystate_ssl(&amp;gc, tr=
ue, 0);</span><br><span> </span><br><span> </span><br><span>     const int =
max_ssl_iterations =3D 5;</span><br><span>@@ -1355,6 +1357,74 @@</span><br>=
<span>     gc_free(&amp;gc);</span><br><span> }</span><br><span> </span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+#if defined(ENABLE_CRYPTO_OPE=
NSSL) &amp;&amp; defined(SSL_CTX_set_max_cert_list)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+/**</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+ * Do a TLS handshake in which the server sends a list of=
 certificates that has</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+ * at least \c list_size bytes=2E</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
 * @return true if both sides complete the handshake</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+static bool</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+handshake_with_certificate_list(int list_size, unsigned int ssl_f=
lags)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    struct gc_arena gc =3D gc_ne=
w();</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct key_=
state_ssl *client =3D init_keystate_ssl(&amp;gc, false, ssl_flags);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    struct key_state_ssl *s=
erver =3D init_keystate_ssl(&amp;gc, true, ssl_flags);</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    /* A system-wide policy can also disable single TLS ver=
sions */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    SSL_cle=
ar_options(client-&gt;ssl, SSL_OP_NO_TLSv1_2 | SSL_OP_NO_TLSv1_3);</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    SSL_clear_options(server=
-&gt;ssl, SSL_OP_NO_TLSv1_2 | SSL_OP_NO_TLSv1_3);</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    /* Only the size of the list matters, so repeat the same cer=
tificate */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    X509=
 *cert =3D SSL_get_certificate(server-&gt;ssl);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    const int cert_size =3D i2d_X509(cert, NULL=
);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(c=
ert_size &gt; 0);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  for (int size =3D cert_size; size &lt; list_size; size +=3D cert_size)</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        assert_int_equal(SSL_add1_ch=
ain_cert(server-&gt;ssl, cert), 1);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct buffer=
 read_client =3D alloc_buf_gc(1024, &amp;gc);</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    struct buffer read_server =3D alloc_buf_gc(10=
24, &amp;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    bo=
ol finished =3D false;</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    for (int i =3D 0; i &lt; 10 &amp;&amp; !finished; i++)</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+        xfer(client, server, &amp;read_client, =
&amp;read_server);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       finished =3D SSL_is_init_finished(client-&gt;ssl) &amp;&amp; SSL_is_=
init_finished(server-&gt;ssl);</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    key_state_ssl_free=
(client);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    key_st=
ate_ssl_free(server);</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    gc_free(&amp;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    return finished;</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif /* if =
defined(ENABLE_CRYPTO_OPENSSL) &amp;&amp; defined(SSL_CTX_set_max_cert_list=
) */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+test_large_certificate_list(void **state)=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    (void)state;</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+#if defined(ENABLE_CRYPTO_OPENSSL) &amp;=
&amp; defined(SSL_CTX_set_max_cert_list)</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    const unsigned int tls_version[] =3D { TLS_VER_1_2=
, TLS_VER_1_3 };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    for (size_t i =3D =
0; i &lt; SIZE(tls_version); i++)</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
        /* Set both limits, the defaults can come from a system-wide policy=
 */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        const un=
signed int ssl_flags =3D (tls_version[i] &lt;&lt; SSLF_TLS_VERSION_MIN_SHIF=
T)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                 =
                      | (tls_version[i] &lt;&lt; SSLF_TLS_VERSION_MAX_SHIFT=
);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        /* a single certificate */</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        assert_true(h=
andshake_with_certificate_list(0, ssl_flags));</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        /* just below our limit of 256 KiB, the =
default of OpenSSL is 100 KiB */</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+        assert_true(handshake_with_certificate_list(250 * 1024=
, ssl_flags));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   /* just above our limit */</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+        assert_false(handshake_with_certificate_list(260 * 1024, =
ssl_flags));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+#else</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    skip();</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+</span><br><span> int</span><br><span> main(void)</span><br><span> {</sp=
an><br><span>@@ -1389,7 +1459,8 @@</span><br><span>         cmocka_unit_tes=
t(test_acc_common_protocols),</span><br><span>         cmocka_unit_test(tes=
t_acc_send_message),</span><br><span>         cmocka_unit_test(test_list_in=
tersection),</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        c=
mocka_unit_test(test_ssl_handshake)</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+        cmocka_unit_test(test_ssl_handshake),</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_lar=
ge_certificate_list)</span><br><span>     };</span><br><span> </span><br><s=
pan> #if defined(ENABLE_CRYPTO_OPENSSL)</span><br></pre><p>To view, visit <=
a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2506?usp=3Demail">chan=
ge 2506</a>=2E To unsubscribe, or for help writing mail filters, visit <a h=
ref=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E=
</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div items=
cope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link =
itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2506?us=
p=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

=
<div style=3D"display:none"> Gerrit-MessageType: newpatchset </div>
<div st=
yle=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:=
none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Cha=
nge-Id: I3d91074a1f6ce03d6081020f441a785ca2fab3c9 </div>
<div style=3D"disp=
lay:none"> Gerrit-Change-Number: 2506 </div>
<div style=3D"display:none"> G=
errit-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-Owner: Samuel =
Tanase &lt;tanase=2Esamuel=2E00@gmail=2Ecom&gt; </div>
<div style=3D"displa=
y:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; <=
/div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-dev=
el@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit=
-Attention: Samuel Tanase &lt;tanase=2Esamuel=2E00@gmail=2Ecom&gt; </div>

=
</body></html>
--6W22vKWkiXc=--


--===============4762737846092370599==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4762737846092370599==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4762737846092370599==--

