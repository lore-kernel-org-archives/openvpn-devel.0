Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47131606A335
	for <openvpn-devel@archiver.kernel.org>; Tue, 29 Dec 2026 22:39:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=BKReXoEn;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=RvnrA8F3;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=WiNegfL4;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=GV5BL/O6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=kdeLNdcE4vrY9GSJEpdQ1iuDlazJULhnMXW0KvyE+AE=; b=BKReXoEnsOYAzMy7G5+01USTbJ
	HAAH4Fd9kkOmEZtQdZIK0O+J1lUHE+dlfHHdNwMtYUdXSLC5YlH9bwQ/5/iUdxWDA6O5Eha89SGbm
	yUMlLbNSJOXDApnpG02Ok/WN/yb4pLjt0DuvBs0TRf71F4jsWTq0+1PcPaLW4nZqtyPY=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xifrH-000000007RJ-0Bfl;
	Tue, 29 Dec 2026 22:39:55 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xifrB-000000007R9-0l9B
 for openvpn-devel@lists.sourceforge.net;
 Tue, 29 Dec 2026 22:39:49 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=XRcAZZjP8uQ3qjfh+Vf4qIDPX5FrWWnoAjk4jIW+8IE=; b=RvnrA8F3rwY410DmxZb6Qjs+hs
 oNTpbY99Qx8eN3v4iNO82VRBU27/er6Iv9Xq/ZViE4xreSeDB4AYKeefJd9BVVHVv8c5M6b0+WadC
 yiSjyRWYseZS8O3/c3GOpAMDO25DT2G839QC+4BN7ciH6MlYWVZdBAXpsULRmm3KTeyQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=XRcAZZjP8uQ3qjfh+Vf4qIDPX5FrWWnoAjk4jIW+8IE=; b=WiNegfL4ZBe0KGBcruEK4EhPtf
 h8+TygZYr2lDcOblaRA31IYvE2fe67ZFYDKs9IziPStmZBgvNXJxcXS09526Sc+KMT2FIQWyoq7Hp
 zEDdS2kbLgpK0bj+tpmdNn4fJeo/r7ph4s5Szk2mzx6bgbt+RqSUNMsaYOzR06Z112ZI=;
Received: from mail-wr1-f48.google.com ([209.85.221.48])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xifr9-000000007zP-1Lju for openvpn-devel@lists.sourceforge.net;
 Tue, 29 Dec 2026 22:39:49 +0000
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-4eff4679153so5680795f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 29 Dec 2026 14:39:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798583981; x=1799188781; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=XRcAZZjP8uQ3qjfh+Vf4qIDPX5FrWWnoAjk4jIW+8IE=;
 b=GV5BL/O6w1LAmFcvmUVhQQsw3nftpD4AyD8RNIHROPcTbA/sBnVJtH709B5Q3kyovc
 I7yFOP5v2WQukCY6dUVqfIsMZBvE5TJH7PtfkuFVaep6t+/MMG+cV5k24zwzk6+kbEO5
 5o7d0jlJcFZsQJEkUL6ZYr9A3wY1XJorDG7NlKY2zkYCSwtAB/iJMEdwetHKWu03PUyQ
 FJZKpjv82Y2mGQ6GEe5kNksQbygPNcq6jmOK9OrCSSn8v9hS84jSKN30ztOmXslXquGC
 xHCI8WItPwFKxOD3b+LGrMyR26GyAwp8/9xWk4e6aKzH36RlP4gvJv3dhOfTU0im1Y8W
 2W+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798583981; x=1799188781;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XRcAZZjP8uQ3qjfh+Vf4qIDPX5FrWWnoAjk4jIW+8IE=;
 b=vhNNwQjkH/2gjqhQCBYyYai6VZ9ZAVpcDIi83xhyfjHW6pEWsJJTuwBgSDCJyt9IXS
 FZibxIBwUMuNTUdn6ZtiKzm3aSZyw4PbKcUVTXS7rrwOqm8fQ3Mm9zRQ2RWYjSRD/heq
 B7nit6BEsY5kKf9/5NHwUW9bo01CqEdOODKq/Yoz5SDf9d6RpxqGKAGj4hiHtGjcoDIJ
 rj6hCGYypmk5ROj5aoyB/wN5SuaqdYBlcq/7n6GqE9YWKdKBQ5Mddt8DTbvtzmVgLHto
 jDaeEQ/jrLEbT5++2UVz447GJzUKtRf0qrTxrWtcEAlIlmrFnHqQ47egH4XD/XoHpsXw
 08oA==
X-Gm-Message-State: AB4q+uGxha3oNCvcWutbC6pO1iK1kd7LycRxzvglTOrQ7mmFszp4CygO
 7VK+XNUBLV6x6YJaaFTieLAguojyvlGzlwFXa8gjSS3voMloPGgAZsNr9ofGgJPbOvge/Q4TBeN
 IvLb8qP671uRntw5p4qWWaXaYHV3wHQufLFRjtfpg2XWKglQmYS6lQTBojOnGy5mMO+yTgN9rTv
 qb80/tVw==
X-Gm-Gg: AZFdTZdRlU0Cot7J63nA99KwEv2twGLha+LTbdu7+bRWnLXEBg6UOt9ALKZIrTEtegr
 hN4K1Lc6u2kh22aCZj2mNG4z/5CEgrmgtSWHdyXZXHL1M7MrhP7cu5R11NhR1ugBP1T6CYsNin9
 rUf9JL6TjICzUVubfAExl2Lx1asOnHBuQlpcDJyirG1lYj4ORblZVLxtppr4QYOsDP9AcOtWnQJ
 pK45fNozekJ2LmGZoK7ba1jFmTMILVDa4joVpaJYH22Cz0TJ5TeIGU54cNYXZyv9khyWC2ZKu+h
 Imc6uW83unp67YPA+XEL8i+Q2luKbkv7HnmzT6XwCJCoumC6qVQ4XDSw2R+YiaSFh9m775UHjUL
 BBLjaH3ROnuYb6KERs53WRJ63VPcSHBz1WrALlZkCNe1BiFM/hgjFUGOfGeMteqFgfI3yJ/mW1+
 ziXp+5UOiMv+B2W7IU3ILHCAQQuWwCEF8pKVaTodc11aCbNmPxflvOI23OU06q9NjxzBQwgax2E
 IpWz4P0iIER3Yp3hsZpQkIiHasquNDjt2yAPhgZqWdnHVP/4lGuv219fslSWcGkrAQ/q973Hi8f
 eogiGblCIJNri9SWr+c1cshk5pmWkOgMwm5pOL9m7tOzhqg1wWYqy0TuCgveXD2L+u9KL/HzgJQ
 mzZcPnq1d5f8kAdVidOMn6WBmbL45B+tkxBEoEHPYhzGYLtKB+KpK2l0VKGGQQwDgMIy5CNSUM+
 JHlKBRZFOv47u1unogwKce4ZEB+P6MzF4qeymwfWs=
X-Received: by 2002:a05:6000:2284:b0:4ef:ec52:5206 with SMTP id
 ffacd0b85a97d-4f00dbffbbbmr40945720f8f.26.1798583980436; 
 Tue, 29 Dec 2026 14:39:40 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef510accc5sm68635270f8f.59.2026.12.29.14.39.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 14:39:40 -0800 (PST)
X-Google-Original-From: "Samuel Tanase (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 29 Dec 2026 22:39:39 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I3d91074a1f6ce03d6081020f441a785ca2fab3c9
X-Gerrit-Change-Number: 2506
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2506?usp=email>
X-Gerrit-Commit: 5ddba55f786b226a356e1be1b7b9b1781f224912
References: <gerrit.1798583978000.I3d91074a1f6ce03d6081020f441a785ca2fab3c9@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4NTgzOTc4MDAwLkkzZDkxMDc0YTFmNmNlMDNkNjA4MTAyMGY0NDFhNzg1Y2EyZmFiM2M5QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <87c89e487b312a14a34a695d8b16eb7354ab505c-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.1 (/)
X-Headers-End: 1xifr9-000000007zP-1Lju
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
Content-Type: multipart/mixed; boundary="===============5122577418484440470=="
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HTML_MESSAGE,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	MIME_HTML_MOSTLY,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5122577418484440470==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="Vxg44QnM+F0="; charset=UTF-8

--Vxg44QnM+F0=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2506?usp=3Demail

to review the following change=2E
=


Change subject: ssl_openssl: Accept certificate lists of up to 256 KiB
=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

ssl_openssl: =
Accept certificate lists of up to 256 KiB

OpenVPN does not call SSL_CTX_se=
t_max_cert_list(), so OpenSSL rejects
certificate lists of more than 100 Ki=
B (102400 bytes) from a peer:

  OpenSSL: error:0A000098:SSL routines::exce=
ssive message size

An SLH-DSA-SHA2-256f signature (FIPS 205) has 49856 byt=
es, so chains of
CAs that use it exceed this limit quickly=2E An example is=
 an ML-DSA-87
certificate issued by an SLH-DSA-SHA2-256f sub-CA=2E The cert=
ificate and the
sub-CA have about 103 kB together, and the connection fails=
 with OpenVPN
2=2E7=2E10 and OpenSSL 3=2E5=2E10=2E If the sub-CA is in --ca=
 instead of --cert or
--extra-certs, OpenSSL also sends the root certificat=
e=2E Then even a chain
that uses only SLH-DSA-SHA2-192f is too large (108 k=
B)=2E

Raise the limit to 256 KiB=2E This has room for five certificates wi=
th an
SLH-DSA-*-256f signature and about 2=2E5 kB of other data each, and i=
t is
also the fixed limit in the TLS 1=2E3 code of LibreSSL=2E The limit ap=
plies to
the peer that receives the list, so both peers need this change if=
 both
send a large one=2E

The list is received before the peer is authenti=
cated=2E A peer that stops
in the middle of it can make us hold about 380 K=
iB instead of 190 KiB for
its connection (measured with OpenSSL 3=2E5=2E10 =
and TLS 1=2E3, TLS 1=2E2 needs a
bit less), or about 190 MiB more for 1024 =
clients=2E With --tls-auth,
--tls-crypt or --tls-crypt-v2 only peers with a=
 valid key can cause this=2E
Parsing a complete list needs more memory than=
 that, but only for a short
time and for one connection at a time=2E The ce=
rtificates of an
authenticated peer are kept with its TLS session=2E

Raisi=
ng the OpenSSL default instead has met with the same memory concern,
see ht=
tps://github=2Ecom/openssl/openssl/issues/28720=2E A setting for the
OpenSS=
L configuration file is proposed in openssl/openssl#34284=2E

Other librari=
es with an OpenSSL API, tested with a list of 151 kB:
- AWS-LC 5=2E15=2E0 i=
s affected and fixed in the same way=2E There the limit
  applies to all me=
ssages of the initial handshake when peer certificates
  are requested=2E
-=
 LibreSSL 4=2E4=2E1 is only affected with TLS 1=2E2, and this is fixed=2E T=
he
  limit in its TLS 1=2E3 code cannot be changed, but it is 256 KiB alrea=
dy=2E
- wolfSSL 5=2E9=2E6 does not have this function, its limit is set at =
compile
  time=2E A library built with --enable-slhdsa accepts the list, be=
cause its
  limit then has room for five SLH-DSA certificates=2E

The new u=
nit test does TLS 1=2E2 and TLS 1=2E3 handshakes in memory in which
the ser=
ver sends lists of different sizes=2E It fails without this change
with Ope=
nSSL, AWS-LC and LibreSSL, and is skipped with other libraries=2E

The Mbed=
 TLS backend is not changed=2E Mbed TLS 4=2E3=2E0 limits handshake
messages=
 to 16 KiB and does not build with a higher limit=2E It also cannot
load ce=
rtificates with ML-DSA or SLH-DSA signatures yet=2E

Assisted-by: Claude Co=
de:claude-opus-5-6
Change-Id: I3d91074a1f6ce03d6081020f441a785ca2fab3c9
Sig=
ned-off-by: Samuel Tanase <tanase=2Esamuel=2E00@gmail=2Ecom>
---
M Changes=
=2Emd
M src/openvpn/ssl_openssl=2Ec
M tests/unit_tests/openvpn/test_ssl=2Ec=

3 files changed, 144 insertions(+), 0 deletions(-)



  git pull ssh://ger=
rit=2Eopenvpn=2Enet:29418/openvpn refs/changes/06/2506/1

diff --git a/Chan=
ges=2Emd b/Changes=2Emd
index a2f2a69=2E=2E91e922a 100644
--- a/Changes=2Em=
d
+++ b/Changes=2Emd
@@ -57,6 +57,16 @@
   command sources `dns_vars_file`,=
 you can remove that, the variable is no
   longer set=2E
 
+* **Larger cer=
tificate chains are accepted**
+
+  (OpenSSL backend, except with wolfSSL:)=
 The TLS message with the certificates
+  of a peer can now have up to 256 =
KiB instead of 100 KiB=2E This is needed for
+  certificate chains with lar=
ge post-quantum signatures such as
+  SLH-DSA-SHA2-256f=2E The peer that re=
ceives such a chain has to be updated=2E
+  Chains get smaller if intermedi=
ate CA certificates are in `--cert` or
+  `--extra-certs` instead of `--ca`=
: the root certificate, which stays only in
+  `--ca`, is then not sent=2E
=
+
 ## Maintainer-visible changes
 
 - The configure-time option `--enable-d=
ebug` is no longer  available
diff --git a/src/openvpn/ssl_openssl=2Ec b/sr=
c/openvpn/ssl_openssl=2Ec
index 41ec9c3=2E=2E852b27e 100644
--- a/src/openv=
pn/ssl_openssl=2Ec
+++ b/src/openvpn/ssl_openssl=2Ec
@@ -87,6 +87,18 @@
 
 =
int mydata_index; /* GLOBAL */
 
+/*
+ * Maximum size of the certificate li=
st we accept from a peer=2E
+ *
+ * The OpenSSL default of 100 KiB leaves n=
o room for more than two of the
+ * largest SLH-DSA signatures (FIPS 205), =
which have 49856 bytes=2E 256 KiB has
+ * room for five certificates with s=
uch a signature and about 2=2E5 kB of other
+ * data each=2E It also equals=
 the fixed limit of the LibreSSL TLS 1=2E3
+ * implementation=2E The limit =
exists because the list is buffered before the
+ * peer is authenticated, s=
o do not raise it without need=2E
+ */
+#define TLS_MAX_CERT_LIST_SIZE (256=
 * 1024)
+
 void
 tls_init_lib(void)
 {
@@ -300,6 +312,9 @@
 #endif
     SS=
L_CTX_set_session_cache_mode(ctx->ctx, SSL_SESS_CACHE_OFF);
     SSL_CTX_se=
t_default_passwd_cb(ctx->ctx, pem_password_callback);
+#ifdef SSL_CTX_set_m=
ax_cert_list
+    SSL_CTX_set_max_cert_list(ctx->ctx, TLS_MAX_CERT_LIST_SIZ=
E);
+#endif
 
     /* Require peer certificate verification */
     int ver=
ify_flags =3D SSL_VERIFY_PEER | SSL_VERIFY_FAIL_IF_NO_PEER_CERT;
diff --git=
 a/tests/unit_tests/openvpn/test_ssl=2Ec b/tests/unit_tests/openvpn/test_ss=
l=2Ec
index 9a28a9d=2E=2E42b0f46 100644
--- a/tests/unit_tests/openvpn/test=
_ssl=2Ec
+++ b/tests/unit_tests/openvpn/test_ssl=2Ec
@@ -225,6 +225,124 @@
=
     tls_ctx_free(&ctx);
 }
 
+#if defined(ENABLE_CRYPTO_OPENSSL) && define=
d(SSL_CTX_set_max_cert_list)
+static int
+accept_any_certificate(X509_STORE=
_CTX *ctx, void *arg)
+{
+    return 1;
+}
+
+static bool
+handshake_can_co=
ntinue(SSL *ssl, int ret)
+{
+    int err =3D SSL_get_error(ssl, ret);
+   =
 return err =3D=3D SSL_ERROR_NONE || err =3D=3D SSL_ERROR_WANT_READ || err =
=3D=3D SSL_ERROR_WANT_WRITE;
+}
+
+/**
+ * Do a TLS handshake in memory and=
 let the server send a list of certificates
+ * that has at least \c list_s=
ize bytes=2E
+ *
+ * @return true if both sides complete the handshake
+ */=

+static bool
+handshake_with_certificate_list(int list_size, unsigned int =
ssl_flags)
+{
+    struct tls_root_ctx server =3D { 0 };
+    struct tls_ro=
ot_ctx client =3D { 0 };
+
+    tls_ctx_new(&server);
+    assert_true(tls_=
ctx_set_options(&server, ssl_flags | SSLF_CLIENT_CERT_NOT_REQUIRED));
+    =
tls_ctx_load_cert_file(&server, unittest_cert, true);
+    assert_int_equal=
(tls_ctx_load_priv_file(&server, unittest_key, true), 0);
+
+    /* Only th=
e size of the list matters, so repeat the same certificate */
+    X509 *ce=
rt =3D SSL_CTX_get0_certificate(server=2Ectx);
+    const int cert_size =3D=
 i2d_X509(cert, NULL);
+    assert_true(cert_size > 0);
+    for (int size =
=3D cert_size; size < list_size; size +=3D cert_size)
+    {
+        asser=
t_int_equal(X509_up_ref(cert), 1);
+        assert_int_equal(SSL_CTX_add_ex=
tra_chain_cert(server=2Ectx, cert), 1);
+    }
+
+    tls_ctx_new(&client);=

+    assert_true(tls_ctx_set_options(&client, ssl_flags));
+    SSL_CTX_se=
t_cert_verify_callback(client=2Ectx, accept_any_certificate, NULL);
+
+    =
/* A system-wide policy can also disable single TLS versions */
+    SSL_CT=
X_clear_options(server=2Ectx, SSL_OP_NO_TLSv1_2 | SSL_OP_NO_TLSv1_3);
+    =
SSL_CTX_clear_options(client=2Ectx, SSL_OP_NO_TLSv1_2 | SSL_OP_NO_TLSv1_3);=

+
+    SSL *server_ssl =3D SSL_new(server=2Ectx);
+    SSL *client_ssl =3D=
 SSL_new(client=2Ectx);
+    assert_non_null(server_ssl);
+    assert_non_n=
ull(client_ssl);
+
+    BIO *server_bio =3D NULL;
+    BIO *client_bio =3D =
NULL;
+    assert_int_equal(BIO_new_bio_pair(&server_bio, 0, &client_bio, 0=
), 1);
+    SSL_set_bio(server_ssl, server_bio, server_bio);
+    SSL_set_b=
io(client_ssl, client_bio, client_bio);
+    SSL_set_accept_state(server_ss=
l);
+    SSL_set_connect_state(client_ssl);
+
+    /* The list does not fit=
 into the buffer of the BIO pair, so this needs
+     * several rounds=2E T=
he limit only prevents an endless loop=2E */
+    int server_ret =3D 0;
+  =
  int client_ret =3D 0;
+    for (int i =3D 0; i < 1000 && (server_ret !=3D=
 1 || client_ret !=3D 1); i++)
+    {
+        ERR_clear_error();
+        =
client_ret =3D SSL_do_handshake(client_ssl);
+        if (!handshake_can_co=
ntinue(client_ssl, client_ret))
+        {
+            break;
+        }
+=

+        ERR_clear_error();
+        server_ret =3D SSL_do_handshake(serve=
r_ssl);
+        if (!handshake_can_continue(server_ssl, server_ret))
+    =
    {
+            break;
+        }
+    }
+    ERR_clear_error();
+
+    =
SSL_free(server_ssl);
+    SSL_free(client_ssl);
+    tls_ctx_free(&server)=
;
+    tls_ctx_free(&client);
+
+    return server_ret =3D=3D 1 && client_r=
et =3D=3D 1;
+}
+#endif /* if defined(ENABLE_CRYPTO_OPENSSL) && defined(SSL=
_CTX_set_max_cert_list) */
+
+static void
+test_large_certificate_list(void=
 **state)
+{
+    (void)state;
+#if defined(ENABLE_CRYPTO_OPENSSL) && defin=
ed(SSL_CTX_set_max_cert_list)
+    const unsigned int tls_version[] =3D { T=
LS_VER_1_2, TLS_VER_1_3 };
+
+    for (size_t i =3D 0; i < SIZE(tls_version=
); i++)
+    {
+        /* Set both limits, the defaults can come from a sy=
stem-wide policy */
+        const unsigned int ssl_flags =3D (tls_version[=
i] << SSLF_TLS_VERSION_MIN_SHIFT)
+                                       |=
 (tls_version[i] << SSLF_TLS_VERSION_MAX_SHIFT);
+
+        /* a single cer=
tificate */
+        assert_true(handshake_with_certificate_list(0, ssl_fla=
gs));
+        /* just below our limit of 256 KiB, the default of OpenSSL i=
s 100 KiB */
+        assert_true(handshake_with_certificate_list(250 * 102=
4, ssl_flags));
+        /* just above our limit */
+        assert_false(h=
andshake_with_certificate_list(260 * 1024, ssl_flags));
+    }
+#else
+    =
skip();
+#endif
+}
+
 /* test loading cert and key using file:/path URI */
=
 static void
 test_load_certificate_and_key_uri(void **state)
@@ -1154,6 +1=
272,7 @@
         cmocka_unit_test(crypto_pem_encode_certificate),
        =
 cmocka_unit_test(test_load_certificate_and_key),
         cmocka_unit_test=
(test_load_certificate_and_key_uri),
+        cmocka_unit_test(test_large_c=
ertificate_list),
         cmocka_unit_test(test_data_channel_roundtrip_aes=
_128_gcm),
         cmocka_unit_test(test_data_channel_roundtrip_aes_128_gc=
m_epoch),
         cmocka_unit_test(test_data_channel_roundtrip_aes_192_gcm=
),

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2506?usp=
=3Demail
To unsubscribe, or for help writing mail filters, visit https://ge=
rrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newchange
Ge=
rrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I3d91074a1f6c=
e03d6081020f441a785ca2fab3c9
Gerrit-Change-Number: 2506
Gerrit-PatchSet: 1
=
Gerrit-Owner: Samuel Tanase <tanase=2Esamuel=2E00@gmail=2Ecom>
Gerrit-Revie=
wer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <op=
envpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne=
-openvpn@rfc2549=2Eorg>

--Vxg44QnM+F0=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Samuel Tanase would like Arne=
 Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/2506?usp=3Demail">View Change</a></p><=
pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-space=
: pre-wrap;">ssl_openssl: Accept certificate lists of up to 256 KiB<br><br>=
OpenVPN does not call SSL_CTX_set_max_cert_list(), so OpenSSL rejects<br>ce=
rtificate lists of more than 100 KiB (102400 bytes) from a peer:<br><br>  O=
penSSL: error:0A000098:SSL routines::excessive message size<br><br>An SLH-D=
SA-SHA2-256f signature (FIPS 205) has 49856 bytes, so chains of<br>CAs that=
 use it exceed this limit quickly=2E An example is an ML-DSA-87<br>certific=
ate issued by an SLH-DSA-SHA2-256f sub-CA=2E The certificate and the<br>sub=
-CA have about 103 kB together, and the connection fails with OpenVPN<br>2=
=2E7=2E10 and OpenSSL 3=2E5=2E10=2E If the sub-CA is in --ca instead of --c=
ert or<br>--extra-certs, OpenSSL also sends the root certificate=2E Then ev=
en a chain<br>that uses only SLH-DSA-SHA2-192f is too large (108 kB)=2E<br>=
<br>Raise the limit to 256 KiB=2E This has room for five certificates with =
an<br>SLH-DSA-*-256f signature and about 2=2E5 kB of other data each, and i=
t is<br>also the fixed limit in the TLS 1=2E3 code of LibreSSL=2E The limit=
 applies to<br>the peer that receives the list, so both peers need this cha=
nge if both<br>send a large one=2E<br><br>The list is received before the p=
eer is authenticated=2E A peer that stops<br>in the middle of it can make u=
s hold about 380 KiB instead of 190 KiB for<br>its connection (measured wit=
h OpenSSL 3=2E5=2E10 and TLS 1=2E3, TLS 1=2E2 needs a<br>bit less), or abou=
t 190 MiB more for 1024 clients=2E With --tls-auth,<br>--tls-crypt or --tls=
-crypt-v2 only peers with a valid key can cause this=2E<br>Parsing a comple=
te list needs more memory than that, but only for a short<br>time and for o=
ne connection at a time=2E The certificates of an<br>authenticated peer are=
 kept with its TLS session=2E<br><br>Raising the OpenSSL default instead ha=
s met with the same memory concern,<br>see https://github=2Ecom/openssl/ope=
nssl/issues/28720=2E A setting for the<br>OpenSSL configuration file is pro=
posed in openssl/openssl#34284=2E<br><br>Other libraries with an OpenSSL AP=
I, tested with a list of 151 kB:<br>- AWS-LC 5=2E15=2E0 is affected and fix=
ed in the same way=2E There the limit<br>  applies to all messages of the i=
nitial handshake when peer certificates<br>  are requested=2E<br>- LibreSSL=
 4=2E4=2E1 is only affected with TLS 1=2E2, and this is fixed=2E The<br>  l=
imit in its TLS 1=2E3 code cannot be changed, but it is 256 KiB already=2E<=
br>- wolfSSL 5=2E9=2E6 does not have this function, its limit is set at com=
pile<br>  time=2E A library built with --enable-slhdsa accepts the list, be=
cause its<br>  limit then has room for five SLH-DSA certificates=2E<br><br>=
The new unit test does TLS 1=2E2 and TLS 1=2E3 handshakes in memory in whic=
h<br>the server sends lists of different sizes=2E It fails without this cha=
nge<br>with OpenSSL, AWS-LC and LibreSSL, and is skipped with other librari=
es=2E<br><br>The Mbed TLS backend is not changed=2E Mbed TLS 4=2E3=2E0 limi=
ts handshake<br>messages to 16 KiB and does not build with a higher limit=
=2E It also cannot<br>load certificates with ML-DSA or SLH-DSA signatures y=
et=2E<br><br>Assisted-by: Claude Code:claude-opus-5-6<br>Change-Id: I3d9107=
4a1f6ce03d6081020f441a785ca2fab3c9<br>Signed-off-by: Samuel Tanase &lt;tana=
se=2Esamuel=2E00@gmail=2Ecom&gt;<br>---<br>M Changes=2Emd<br>M src/openvpn/=
ssl_openssl=2Ec<br>M tests/unit_tests/openvpn/test_ssl=2Ec<br>3 files chang=
ed, 144 insertions(+), 0 deletions(-)<br><br></pre><pre class=3D"blocks" st=
yle=3D"font-family: monospace,monospace; white-space: pre-wrap;">git pull s=
sh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/06/2506/1</pre><pre =
style=3D"font-family: monospace,monospace; white-space: pre-wrap;"><span>di=
ff --git a/Changes=2Emd b/Changes=2Emd</span><br><span>index a2f2a69=2E=2E9=
1e922a 100644</span><br><span>--- a/Changes=2Emd</span><br><span>+++ b/Chan=
ges=2Emd</span><br><span>@@ -57,6 +57,16 @@</span><br><span>   command sour=
ces `dns_vars_file`, you can remove that, the variable is no</span><br><spa=
n>   longer set=2E</span><br><span> </span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+* **Larger certificate chains are accepted**</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+  (OpenSSL backend, except with wolfSSL:) The TLS me=
ssage with the certificates</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+  of a peer can now have up to 256 KiB instead of 100 KiB=2E This i=
s needed for</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  certi=
ficate chains with large post-quantum signatures such as</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+  SLH-DSA-SHA2-256f=2E The peer that r=
eceives such a chain has to be updated=2E</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+  Chains get smaller if intermediate CA certificates =
are in `--cert` or</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
 `--extra-certs` instead of `--ca`: the root certificate, which stays only =
in</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  `--ca`, is then=
 not sent=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span>=
<br><span> ## Maintainer-visible changes</span><br><span> </span><br><span>=
 - The configure-time option `--enable-debug` is no longer  available</span=
><br><span>diff --git a/src/openvpn/ssl_openssl=2Ec b/src/openvpn/ssl_opens=
sl=2Ec</span><br><span>index 41ec9c3=2E=2E852b27e 100644</span><br><span>--=
- a/src/openvpn/ssl_openssl=2Ec</span><br><span>+++ b/src/openvpn/ssl_opens=
sl=2Ec</span><br><span>@@ -87,6 +87,18 @@</span><br><span> </span><br><span=
> int mydata_index; /* GLOBAL */</span><br><span> </span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+/*</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+ * Maximum size of the certificate list we accept from a peer=
=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+ * The OpenSSL default of 100 KiB=
 leaves no room for more than two of the</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+ * largest SLH-DSA signatures (FIPS 205), which have 4=
9856 bytes=2E 256 KiB has</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+ * room for five certificates with such a signature and about 2=2E5 k=
B of other</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * data e=
ach=2E It also equals the fixed limit of the LibreSSL TLS 1=2E3</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+ * implementation=2E The limit =
exists because the list is buffered before the</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+ * peer is authenticated, so do not raise it wit=
hout need=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ */</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+#define TLS_MAX_CERT_LI=
ST_SIZE (256 * 1024)</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+</span><br><span> void</span><br><span> tls_init_lib(void)</span><br><span=
> {</span><br><span>@@ -300,6 +312,9 @@</span><br><span> #endif</span><br><=
span>     SSL_CTX_set_session_cache_mode(ctx-&gt;ctx, SSL_SESS_CACHE_OFF);<=
/span><br><span>     SSL_CTX_set_default_passwd_cb(ctx-&gt;ctx, pem_passwor=
d_callback);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#ifdef =
SSL_CTX_set_max_cert_list</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    SSL_CTX_set_max_cert_list(ctx-&gt;ctx, TLS_MAX_CERT_LIST_SIZE);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><spa=
n> </span><br><span>     /* Require peer certificate verification */</span>=
<br><span>     int verify_flags =3D SSL_VERIFY_PEER | SSL_VERIFY_FAIL_IF_NO=
_PEER_CERT;</span><br><span>diff --git a/tests/unit_tests/openvpn/test_ssl=
=2Ec b/tests/unit_tests/openvpn/test_ssl=2Ec</span><br><span>index 9a28a9d=
=2E=2E42b0f46 100644</span><br><span>--- a/tests/unit_tests/openvpn/test_ss=
l=2Ec</span><br><span>+++ b/tests/unit_tests/openvpn/test_ssl=2Ec</span><br=
><span>@@ -225,6 +225,124 @@</span><br><span>     tls_ctx_free(&amp;ctx);</=
span><br><span> }</span><br><span> </span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+#if defined(ENABLE_CRYPTO_OPENSSL) &amp;&amp; defined(SSL_C=
TX_set_max_cert_list)</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+static int</span><br><span style=3D"color: hsl(120, 100%, 40%);">+accept_=
any_certificate(X509_STORE_CTX *ctx, void *arg)</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    return 1;</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+static bool</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+handshake_can_continue(SSL *ssl, int ret)=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    int err =3D SSL_get_error(ssl, re=
t);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return err =
=3D=3D SSL_ERROR_NONE || err =3D=3D SSL_ERROR_WANT_READ || err =3D=3D SSL_E=
RROR_WANT_WRITE;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+/**</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+ * Do a TLS handshake in memory and let the server send =
a list of certificates</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+ * that has at least \c list_size bytes=2E</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+ * @return true if both sides complete the handshake</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+static bool</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+handshake_with_certificate_list(int list_size, unsigned i=
nt ssl_flags)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct tls_root_ctx =
server =3D { 0 };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  struct tls_root_ctx client =3D { 0 };</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    tls_ctx_new(&amp;server);</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    assert_true(tls_ctx_set_options(&amp;server, ssl_flags | SSL=
F_CLIENT_CERT_NOT_REQUIRED));</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    tls_ctx_load_cert_file(&amp;server, unittest_cert, true);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(tl=
s_ctx_load_priv_file(&amp;server, unittest_key, true), 0);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    /* Only the size of the list matters, so repeat the=
 same certificate */</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    X509 *cert =3D SSL_CTX_get0_certificate(server=2Ectx);</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    const int cert_size =3D i2d_X50=
9(cert, NULL);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    a=
ssert_true(cert_size &gt; 0);</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    for (int size =3D cert_size; size &lt; list_size; size +=3D c=
ert_size)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+        assert_int_equal=
(X509_up_ref(cert), 1);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        assert_int_equal(SSL_CTX_add_extra_chain_cert(server=2Ectx, cer=
t), 1);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    tls_ctx_new(&amp;client);</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    assert_true(tls_ctx_set_options=
(&amp;client, ssl_flags));</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    SSL_CTX_set_cert_verify_callback(client=2Ectx, accept_any_certif=
icate, NULL);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* A system-wide poli=
cy can also disable single TLS versions */</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    SSL_CTX_clear_options(server=2Ectx, SSL_OP_NO_TL=
Sv1_2 | SSL_OP_NO_TLSv1_3);</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    SSL_CTX_clear_options(client=2Ectx, SSL_OP_NO_TLSv1_2 | SSL_OP_=
NO_TLSv1_3);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    SSL *server_ssl =3D SS=
L_new(server=2Ectx);</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    SSL *client_ssl =3D SSL_new(client=2Ectx);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    assert_non_null(server_ssl);</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    assert_non_null(client_ssl);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    BIO *server_bio =3D NULL;</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    BIO *client_bio =3D NULL;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal=
(BIO_new_bio_pair(&amp;server_bio, 0, &amp;client_bio, 0), 1);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    SSL_set_bio(server_ssl, serv=
er_bio, server_bio);</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    SSL_set_bio(client_ssl, client_bio, client_bio);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    SSL_set_accept_state(server_ssl);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    SSL_set_connect_sta=
te(client_ssl);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* The list does no=
t fit into the buffer of the BIO pair, so this needs</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+     * several rounds=2E The limit only p=
revents an endless loop=2E */</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    int server_ret =3D 0;</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    int client_ret =3D 0;</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    for (int i =3D 0; i &lt; 1000 &amp;&amp; (server_=
ret !=3D 1 || client_ret !=3D 1); i++)</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+        ERR_clear_error();</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        client_ret =3D SSL_do_handshake(client_ssl);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+        if (!handshake_can_con=
tinue(client_ssl, client_ret))</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+            break;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+        ERR_clear_error();</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+        server_ret =3D=
 SSL_do_handshake(server_ssl);</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+        if (!handshake_can_continue(server_ssl, server_ret))</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+            break;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    ERR_clear_error();</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    SSL_free(server_ssl);</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    SSL_free(client_ssl);</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    tls_ctx_free(&amp;server);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    tls_ctx_free(&amp;client);</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    return server_ret =3D=3D 1 &amp;&amp; client_ret =3D=3D=
 1;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+#endif /* if defined(ENABLE_CRYPTO=
_OPENSSL) &amp;&amp; defined(SSL_CTX_set_max_cert_list) */</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+static void</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+test_large_certificate_list(void **state)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    (void)state;</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+#if defined(ENABLE_CRYPTO_OPENSSL) &amp;&amp; defined(SSL_CTX_=
set_max_cert_list)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   const unsigned int tls_version[] =3D { TLS_VER_1_2, TLS_VER_1_3 };</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    for (size_t i =3D 0; i &lt; SIZE(tls_ver=
sion); i++)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+        /* Set both li=
mits, the defaults can come from a system-wide policy */</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        const unsigned int ssl_flags =
=3D (tls_version[i] &lt;&lt; SSLF_TLS_VERSION_MIN_SHIFT)</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+                                      =
 | (tls_version[i] &lt;&lt; SSLF_TLS_VERSION_MAX_SHIFT);</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+        /* a single certificate */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        assert_true(handshake_with_certif=
icate_list(0, ssl_flags));</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        /* just below our limit of 256 KiB, the default of OpenSSL i=
s 100 KiB */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
 assert_true(handshake_with_certificate_list(250 * 1024, ssl_flags));</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        /* just above our=
 limit */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        as=
sert_false(handshake_with_certificate_list(260 * 1024, ssl_flags));</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+#else</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    skip();</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+#endif</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> /=
* test loading cert and key using file:/path URI */</span><br><span> static=
 void</span><br><span> test_load_certificate_and_key_uri(void **state)</spa=
n><br><span>@@ -1154,6 +1272,7 @@</span><br><span>         cmocka_unit_test=
(crypto_pem_encode_certificate),</span><br><span>         cmocka_unit_test(=
test_load_certificate_and_key),</span><br><span>         cmocka_unit_test(t=
est_load_certificate_and_key_uri),</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        cmocka_unit_test(test_large_certificate_list),</span=
><br><span>         cmocka_unit_test(test_data_channel_roundtrip_aes_128_gc=
m),</span><br><span>         cmocka_unit_test(test_data_channel_roundtrip_a=
es_128_gcm_epoch),</span><br><span>         cmocka_unit_test(test_data_chan=
nel_roundtrip_aes_192_gcm),</span><br></pre><p>To view, visit <a href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2506?usp=3Demail">change 2506</a>=
=2E To unsubscribe, or for help writing mail filters, visit <a href=3D"http=
s://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div it=
emscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itempr=
op=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D=
"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2506?usp=3Demail"/=
><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=
=3D"display:none"> Gerrit-MessageType: newchange </div>
<div style=3D"displ=
ay:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerri=
t-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I3d9=
1074a1f6ce03d6081020f441a785ca2fab3c9 </div>
<div style=3D"display:none"> G=
errit-Change-Number: 2506 </div>
<div style=3D"display:none"> Gerrit-PatchS=
et: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: Samuel Tanase &lt;t=
anase=2Esamuel=2E00@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Ger=
rit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div s=
tyle=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Es=
ourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: =
Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--Vxg44QnM+F0=--


--===============5122577418484440470==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5122577418484440470==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5122577418484440470==--

