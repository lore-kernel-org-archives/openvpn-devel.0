Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 209F8606A31A
	for <openvpn-devel@archiver.kernel.org>; Tue, 22 Dec 2026 14:59:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ldSXKT8z;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=GLBpUalN;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=iMqcKHDG;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=JYL5dR9r
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=IghMFmBP9+Xwbs/3GG5gGYgug5VuQo6KOhA49mEKrCs=; b=ldSXKT8zGbJdmGadT+OZnt9653
	0bLWaJgpPfH8D/bHqo0Zz+UQu280OSH+sK4ICEd36Moct0Jq113Vw2P2XR16+VGgjvtSrVUnRmYbP
	wHzF1bcJJxtEzR/kgKUv2+fbhw43kiFjWmTb5evwiI9TaxvdC5KTvKlYalY4xnNvaTCI=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xg1LF-000000005tS-2a2j;
	Tue, 22 Dec 2026 14:59:53 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xg1LE-000000005tL-3Cnj
 for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 14:59:52 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=/5v4Kehupo+Lpv0hIE12IcTUKLcBIqnH1b6BHWTITuE=; b=GLBpUalNw62+JUAeHPijm9sQu+
 4psjhwGg2r4wdPCoXUP3LyjGj2zEeEjPbi8aJ4zqkNdOxe4K/B7+uTRwzt9lZVmRGmsuN6XyRBpgy
 5iw8J8Czf317gfKjW8JVtCnq8/ZKSgHI2SL1c4Fhke9QOCSG5W/LO1RaNK7RstpMGTRA=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=/5v4Kehupo+Lpv0hIE12IcTUKLcBIqnH1b6BHWTITuE=; b=iMqcKHDGLt1j1RXNqKg7TltJeS
 F39VHognTTfQR3CvwQhcjdVtlkBQMRzyFx2Q623UuVIugvi4Xk0Jr5GFyX4i/A4JyjZR5jSvBsEIp
 6wA1rID1sXM21JZIwfT5UbnGh2uGnA0L3XnkhDz92C0UjaUsaUE3CumhgCPE1erYDv2c=;
Received: from mail-wr1-f53.google.com ([209.85.221.53])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xg1L9-000000005MH-0Zr9 for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 14:59:52 +0000
Received: by mail-wr1-f53.google.com with SMTP id
 ffacd0b85a97d-4eff3b8cf92so506248f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 22 Dec 2026 06:59:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797951580; x=1798556380; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=/5v4Kehupo+Lpv0hIE12IcTUKLcBIqnH1b6BHWTITuE=;
 b=JYL5dR9rPg+BM7WDU3s8+BlA8C0pR2VPwG2wMmSZvzazDy8hZDJ92ZmT1KhZpYvXRZ
 B6jtRRAJUjNX6oQZCrUIT7fC8zoYHbL4e0tNZbfK8z6qa3Ei9y6LZV3aamtdhJkH7t1I
 PPY6otgjM6122bjBT0/xE75EU3OP3fvccgH5xAxEeqm+W3IZEUT+qt5U5VyCctvbAypb
 fCFe7x8tF9yGTukyHrBj+olc7bjvhh3+4iaAk58s84y2Y9SIms6kZedwIzAjwhSep7Xk
 nZe80XopaZB8XYEiQSdpVNLRD5BJWKzyAXcrajxipAOaOMu9Lhd5HxNyTFFQ6qnhFx1/
 J3cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797951580; x=1798556380;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/5v4Kehupo+Lpv0hIE12IcTUKLcBIqnH1b6BHWTITuE=;
 b=fZV1+0MGZ3s7g+RXeKFEn1pX89YuylNSGN5Ree/0DmcFA7SWjSgvOnXd1OjZOpnnLC
 Xs1zR9s/4qL1VXhNfXs+f90CxoKiTPVGjIdgCdWEDoCd3wniLVSs2eUI2cVDCEugBgAB
 UAOS/nuUohuK8W8+OuFuKToS2efrcdCs/zYhj0SQioEabETpYVxtDshKFzURsZ/L6i8y
 GqZZdG6iZAY68vEzP7jaL0PlO9fvqx9s7kvlUbxeTFCNm7BW4PiMGEypmNYlJGitdKnR
 8VQoFBe6GY4c2oDj2xU+ZAVXv1pHhv53DUtxJCL+UuNe4TobrrOwUJvqMa0e+NJ0cePk
 86QA==
X-Gm-Message-State: AB4q+uHwJsH6Yw9C0DopZN4V+Ore3ldkB5K32ZvkvWlj6cW1kQG0+6HR
 YbObwazVvFztOjFYE3Hvjt5DU+ICjvoDlSO3NM9n300zMNowmRbTHcuIq5jlOUZ4mAIfWnSapA3
 kuaYKE7lj16/gXhIVl95ha7XvoeBVF5h5LAMgVC8DcGvYQcnELD4NipPfipOs3MSETw/tm7DfWR
 dqSGbcRw==
X-Gm-Gg: AZFdTZducLl1m0jabwLdOkMq3mZMoIjCaV3avWheetX7DmOR7lLsHAkLndkb2j4IyyZ
 9V+A9Jg4fHkU34zlH+eS3pOGz0rjYLf7myaQ8ahkJmCqZZLW1p5VJ4s/zzRGoGD02Yeypl4DyQS
 xvNzAyALMD5Lj+N13BCsqf4qfGHqrWhUHS31J/eUjeaKdxJofrLpO33GWMNrVmd381XqNnfLhU8
 jsLLMnZL1mirUuCYz7pX+Nxn4FMsdazwREjVS65go4uTnJMkZEKL7NW5eiIlvMGQtbjgP82Z0nP
 yWO4jkyQXrf0VuveNeO+K2hrWRt75CyETl/5vuWdDMSGuuev7NzG9ETBOMRLTAAVsvXg2wcZb4b
 zz3UKut+ak6i1O4swiCKfkg0GeGaMpbXgtu5EXqdxGS192rfSmVW4mTuNHTYSXBoFvI+NjBj/DA
 xfRNkwMi28eM/h3DxcP4wvY8l8xXtOErRAS0vyijGbz93YGythEYYjS0miBXseRfjA7ks2L6Dl+
 5uHd+PZ13NRcxB01tTiBpioG7DJtmPKQYzd2MNbCGqUOg/l6SuMKCoWoxaQ/CZ1xMjfS03bKfLb
 pl2F0FGOui0E63w/wnPnaWEu7pThii5tq16nkJ2foXHD+ssNsBcg28rfwkisin2aJfVK/flKnUN
 usBfVTuQnZ4M8atnL7VvMeTxNEmLjFFYmIG4p/+ePKrhWABwuyzHbWt9lb2R0ujNCrfUidIJIwC
 Pw4BWjfHbtSs08CULa1sQW3v3FWN1EcXEgwKxFzQ==
X-Received: by 2002:a05:6000:2011:b0:4e8:ce77:9a6f with SMTP id
 ffacd0b85a97d-4effbcbf969mr4635839f8f.14.1797951579262; 
 Tue, 22 Dec 2026 06:59:39 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eff5baad8fsm8627110f8f.34.2026.12.22.06.59.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 06:59:38 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 22 Dec 2026 14:59:38 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Ic9998b21e0ff24652fd7ee5cf983cfd2c335cc61
X-Gerrit-Change-Number: 2465
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2465?usp=email>
X-Gerrit-Commit: ac4786dbe7a2db48414a59da4bf6dc595226f7f2
References: <gerrit.1797951573000.Ic9998b21e0ff24652fd7ee5cf983cfd2c335cc61@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3OTUxNTczMDAwLkljOTk5OGIyMWUwZmYyNDY1MmZkN2VlNWNmOTgzY2ZkMmMzMzVjYzYxQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <40ecc098783fb7671b50047790ed119e3305c05a-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xg1L9-000000005MH-0Zr9
Subject: [Openvpn-devel] [XL] Change in openvpn[master]: pool: replace
 IFCONFIG_POOL_TEST with a unit test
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
Content-Type: multipart/mixed; boundary="===============0434467134015780984=="
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0434467134015780984==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="HH1u4S6ZMBo="; charset=UTF-8

--HH1u4S6ZMBo=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2465?usp=3Demail

to review the following change=2E
=


Change subject: pool: replace IFCONFIG_POOL_TEST with a unit test
=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

pool: replace IFCON=
FIG_POOL_TEST with a unit test

ifconfig_pool_test() could only be enabled =
by editing pool=2Eh and then
ran in init_static() instead of OpenVPN itself=
=2E It no longer compiled,
since it still called ifconfig_pool_init() and i=
fconfig_pool_release()
with outdated arguments, and it only printed the ass=
igned addresses
without checking them=2E

Remove it and add test_pool, a cm=
ocka unit test for pool=2Ec=2E It covers:
- ifconfig_pool_verify_range() an=
d the range check in
  ifconfig_pool_init()
- pool setup for IPv4 (30net an=
d individual addresses), IPv6 and
  dual stack pools, including the skippin=
g of the all-zero IPv6 host
  address and the pool size warnings
- acquirin=
g addresses, including a full pool and NULL outputs
- the slot selection on=
 reacquire: the first free slot in
  duplicate_cn mode, otherwise the clien=
t's previous slot or the slot
  released earliest, and hard releases forget=
ting the client
- reading and writing the ifconfig-pool-persist file, inclu=
ding
  invalid and out of range entries, IPv4/IPv6 offset mismatches,
  fix=
ed (read only) mode and the write trigger

getaddr() and get_ipv6_addr() ar=
e replaced by inet_pton() based stubs
to avoid pulling in resolve=2Ec and i=
ts dependencies=2E

Change-Id: Ic9998b21e0ff24652fd7ee5cf983cfd2c335cc61
Si=
gned-off-by: Frank Lichtenheld <frank@lichtenheld=2Ecom>
---
M CMakeLists=
=2Etxt
M src/openvpn/init=2Ec
M src/openvpn/pool=2Ec
M src/openvpn/pool=2Eh=

M tests/unit_tests/openvpn/Makefile=2Eam
A tests/unit_tests/openvpn/test_p=
ool=2Ec
6 files changed, 1,151 insertions(+), 96 deletions(-)



  git pull=
 ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/65/2465/1

diff --=
git a/CMakeLists=2Etxt b/CMakeLists=2Etxt
index 97aa81b=2E=2E0229eea 100644=

--- a/CMakeLists=2Etxt
+++ b/CMakeLists=2Etxt
@@ -710,6 +710,7 @@
        =
 "test_options_parse"
         "test_packet_id"
         "test_pkt"
+      =
  "test_pool"
         "test_provider"
         "test_socket"
         "tes=
t_ssl"
@@ -943,6 +944,17 @@
         src/openvpn/base64=2Ec
         )
 
+ =
   target_link_libraries(test_pool PUBLIC ${RESOLV_LIBRARIES})
+    target_=
sources(test_pool PRIVATE
+        tests/unit_tests/openvpn/mock_get_random=
=2Ec
+        src/openvpn/fdmisc=2Ec
+        src/openvpn/interval=2Ec
+   =
     src/openvpn/otime=2Ec
+        src/openvpn/pool=2Ec
+        src/openv=
pn/socket_util=2Ec
+        src/openvpn/status=2Ec
+        )
+
     target=
_link_libraries(test_socket PUBLIC ${RESOLV_LIBRARIES})
     target_sources=
(test_socket PRIVATE
         tests/unit_tests/openvpn/mock_get_random=2Ec
=
diff --git a/src/openvpn/init=2Ec b/src/openvpn/init=2Ec
index fdb26ab=2E=
=2E8a4f150 100644
--- a/src/openvpn/init=2Ec
+++ b/src/openvpn/init=2Ec
@@ =
-847,11 +847,6 @@
 
     init_ssl_lib();
 
-#ifdef IFCONFIG_POOL_TEST
-    =
ifconfig_pool_test(0x0A010004, 0x0A0100FF);
-    return false;
-#endif
-
 #=
ifdef TIME_TEST
     time_test();
     return false;
diff --git a/src/openv=
pn/pool=2Ec b/src/openvpn/pool=2Ec
index 9ee7601=2E=2Ee4fc082 100644
--- a/=
src/openvpn/pool=2Ec
+++ b/src/openvpn/pool=2Ec
@@ -726,87 +726,3 @@
      =
   status_flush(persist->file);
     }
 }
-
-/*
- * TESTING ONLY
- */
-
-#i=
fdef IFCONFIG_POOL_TEST
-
-#define DUP_CN
-
-void
-ifconfig_pool_test(in_ad=
dr_t start, in_addr_t end)
-{
-    struct gc_arena gc =3D gc_new();
-    st=
ruct ifconfig_pool *p =3D ifconfig_pool_init(IFCONFIG_POOL_30NET, start, en=
d);
-    /*struct ifconfig_pool *p =3D ifconfig_pool_init (IFCONFIG_POOL_IN=
DIV, start, end);*/
-    ifconfig_pool_handle array[256];
-    int i;
-
-  =
  CLEAR(array);
-
-    msg(M_INFO | M_NOPREFIX, "************ 1");
-    for=
 (i =3D 0; i < (int)SIZE(array); ++i)
-    {
-        char *cn;
-        if=
config_pool_handle h;
-        in_addr_t local, remote;
-        char buf[2=
56];
-        snprintf(buf, sizeof(buf), "common-name-%d", i);
-#ifdef DUP_=
CN
-        cn =3D NULL;
-#else
-        cn =3D buf;
-#endif
-        h =3D=
 ifconfig_pool_acquire(p, &local, &remote, NULL, cn);
-        if (h < 0)
-=
        {
-            break;
-        }
-        msg(M_INFO | M_NOPREFIX, =
"IFCONFIG_POOL TEST pass 1: l=3D%s r=3D%s cn=3D%s",
-            print_in_a=
ddr_t(local, 0, &gc), print_in_addr_t(remote, 0, &gc), cn ? cn : "[NULL]");=

-        array[i] =3D h;
-    }
-
-    msg(M_INFO | M_NOPREFIX, "*********=
**** 2");
-    for (i =3D (int)SIZE(array) / 16; i < (int)SIZE(array) / 8; =
++i)
-    {
-        msg(M_INFO, "Attempt to release %d cn=3D%s", array[i],=
 p->list[i]=2Ecommon_name);
-        if (!ifconfig_pool_release(p, array[i]=
))
-        {
-            break;
-        }
-        msg(M_INFO, "Succeede=
d");
-    }
-
-    CLEAR(array);
-
-    msg(M_INFO | M_NOPREFIX, "*********=
******* 3");
-    for (i =3D 0; i < (int)SIZE(array); ++i)
-    {
-        =
char *cn;
-        ifconfig_pool_handle h;
-        in_addr_t local, remote=
;
-        char buf[256];
-        snprintf(buf, sizeof(buf), "common-name-=
%d", i + 24);
-#ifdef DUP_CN
-        cn =3D NULL;
-#else
-        cn =3D b=
uf;
-#endif
-        h =3D ifconfig_pool_acquire(p, &local, &remote, NULL, =
cn);
-        if (h < 0)
-        {
-            break;
-        }
-       =
 msg(M_INFO | M_NOPREFIX, "IFCONFIG_POOL TEST pass 3: l=3D%s r=3D%s cn=3D%s=
",
-            print_in_addr_t(local, 0, &gc), print_in_addr_t(remote, 0, =
&gc), cn ? cn : "[NULL]");
-        array[i] =3D h;
-    }
-
-    ifconfig_=
pool_free(p);
-    gc_free(&gc);
-}
-
-#endif /* ifdef IFCONFIG_POOL_TEST *=
/
diff --git a/src/openvpn/pool=2Eh b/src/openvpn/pool=2Eh
index e2d3f82=2E=
=2Ee16bd8c 100644
--- a/src/openvpn/pool=2Eh
+++ b/src/openvpn/pool=2Eh
@@ =
-23,8 +23,6 @@
 #ifndef POOL_H
 #define POOL_H
 
-/*#define IFCONFIG_POOL_T=
EST*/
-
 #include "basic=2Eh"
 #include "status=2Eh"
 
@@ -96,9 +94,4 @@
 
=
 void ifconfig_pool_write(struct ifconfig_pool_persist *persist, const stru=
ct ifconfig_pool *pool);
 
-#ifdef IFCONFIG_POOL_TEST
-void ifconfig_pool_t=
est(in_addr_t start, in_addr_t end);
-
-#endif
-
 #endif /* ifndef POOL_H *=
/
diff --git a/tests/unit_tests/openvpn/Makefile=2Eam b/tests/unit_tests/op=
envpn/Makefile=2Eam
index de498d2=2E=2E785c4b3 100644
--- a/tests/unit_test=
s/openvpn/Makefile=2Eam
+++ b/tests/unit_tests/openvpn/Makefile=2Eam
@@ -17=
,6 +17,7 @@
 	options_parse_testdriver \
 	packet_id_testdriver \
 	pkt_tes=
tdriver \
+	pool_testdriver \
 	provider_testdriver \
 	push_update_msg_tes=
tdriver \
 	socket_testdriver \
@@ -442,6 +443,24 @@
 	$(top_srcdir)/src/op=
envpn/list=2Ec \
 	$(top_srcdir)/src/openvpn/ssl_util=2Ec
 
+pool_testdrive=
r_CFLAGS  =3D \
+	-I$(top_srcdir)/include -I$(top_srcdir)/src/compat -I$(to=
p_srcdir)/src/openvpn \
+	@TEST_CFLAGS@
+pool_testdriver_LDFLAGS =3D @TEST_=
LDFLAGS@ $(SOCKETS_LIBS)
+pool_testdriver_SOURCES =3D test_pool=2Ec \
+	moc=
k_msg=2Ec mock_msg=2Eh test_common=2Eh \
+	mock_get_random=2Ec \
+	$(top_sr=
cdir)/src/compat/compat-strlcpy=2Ec \
+	$(top_srcdir)/src/openvpn/buffer=2E=
c \
+	$(top_srcdir)/src/openvpn/fdmisc=2Ec \
+	$(top_srcdir)/src/openvpn/in=
terval=2Ec \
+	$(top_srcdir)/src/openvpn/otime=2Ec \
+	$(top_srcdir)/src/op=
envpn/platform=2Ec \
+	$(top_srcdir)/src/openvpn/pool=2Ec \
+	$(top_srcdir)=
/src/openvpn/socket_util=2Ec \
+	$(top_srcdir)/src/openvpn/status=2Ec \
+	$=
(top_srcdir)/src/openvpn/win32-util=2Ec
+
 socket_testdriver_CFLAGS  =3D \
=
 	-I$(top_srcdir)/include -I$(top_srcdir)/src/compat -I$(top_srcdir)/src/op=
envpn \
 	-DSOURCEDIR=3D\"$(top_srcdir)\" @TEST_CFLAGS@
diff --git a/tests/=
unit_tests/openvpn/test_pool=2Ec b/tests/unit_tests/openvpn/test_pool=2Ec
n=
ew file mode 100644
index 0000000=2E=2E9ec3560
--- /dev/null
+++ b/tests/un=
it_tests/openvpn/test_pool=2Ec
@@ -0,0 +1,1120 @@
+/*
+ *  OpenVPN -- An ap=
plication to securely tunnel IP networks
+ *             over a single UDP =
port, with support for SSL/TLS-based
+ *             session authentication=
 and key exchange,
+ *             packet encryption, packet authentication=
, and
+ *             packet compression=2E
+ *
+ *  Copyright (C) 2026 Ope=
nVPN Inc <sales@openvpn=2Enet>
+ *
+ *  This program is free software; you =
can redistribute it and/or modify
+ *  it under the terms of the GNU Genera=
l Public License version 2
+ *  as published by the Free Software Foundatio=
n=2E
+ *
+ *  This program is distributed in the hope that it will be usefu=
l,
+ *  but WITHOUT ANY WARRANTY; without even the implied warranty of
+ * =
 MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE=2E  See the
+ *  GNU G=
eneral Public License for more details=2E
+ *
+ *  You should have received=
 a copy of the GNU General Public License along
+ *  with this program; if =
not, see <https://www=2Egnu=2Eorg/licenses/>=2E
+ */
+
+#ifdef HAVE_CONFIG_=
H
+#include "config=2Eh"
+#endif
+
+#include "syshead=2Eh"
+
+#include <std=
io=2Eh>
+#include <stdlib=2Eh>
+#include <stdarg=2Eh>
+#include <string=2Eh=
>
+#include <setjmp=2Eh>
+#include <cmocka=2Eh>
+
+#include "pool=2Eh"
+#in=
clude "buffer=2Eh"
+#include "otime=2Eh"
+#include "platform=2Eh"
+#include=
 "resolve=2Eh"
+#include "status=2Eh"
+#include "env_set=2Eh"
+
+#include "=
test_common=2Eh"
+#include "mock_msg=2Eh"
+
+/*
+ * Stubs for the name reso=
lution functions used by ifconfig_pool_read()=2E
+ * The pool file only eve=
r contains numeric addresses, so a simple
+ * inet_pton() based replacement=
 is sufficient and avoids pulling in
+ * resolve=2Ec with all its dependenc=
ies=2E
+ */
+in_addr_t
+getaddr(unsigned int flags, const char *hostname, i=
nt resolve_retry_seconds, bool *succeeded,
+        struct signal_info *sig=
_info)
+{
+    struct in_addr addr;
+    if (inet_pton(AF_INET, hostname, &=
addr) !=3D 1)
+    {
+        if (succeeded)
+        {
+            *succe=
eded =3D false;
+        }
+        return 0;
+    }
+    if (succeeded)
+ =
   {
+        *succeeded =3D true;
+    }
+    return (flags & GETADDR_HOST=
_ORDER) ? ntohl(addr=2Es_addr) : addr=2Es_addr;
+}
+
+bool
+get_ipv6_addr(c=
onst char *hostname, struct in6_addr *network, unsigned int *netbits,
+    =
          msglvl_t msglevel)
+{
+    return inet_pton(AF_INET6, hostname, n=
etwork) =3D=3D 1;
+}
+
+/* used by socket_util=2Ec, but not by the code und=
er test */
+void
+setenv_str(struct env_set *es, const char *name, const ch=
ar *value)
+{
+    assert_true(0);
+}
+
+void
+setenv_int(struct env_set *e=
s, const char *name, int value)
+{
+    assert_true(0);
+}
+
+#define IP4(a=
, b, c, d) ((in_addr_t)(((a) << 24) | ((b) << 16) | ((c) << 8) | (d)))
+
+s=
tatic struct in6_addr
+ip6(const char *str)
+{
+    struct in6_addr a;
+   =
 assert_int_equal(inet_pton(AF_INET6, str, &a), 1);
+    return a;
+}
+
+st=
atic void
+assert_ip6_equal(const struct in6_addr a, const char *expected)
=
+{
+    struct in6_addr e =3D ip6(expected);
+    if (memcmp(&a, &e, sizeof=
(a)) !=3D 0)
+    {
+        char buf[INET6_ADDRSTRLEN];
+        inet_ntop=
(AF_INET6, &a, buf, sizeof(buf));
+        fail_msg("IPv6 address mismatch:=
 got %s, expected %s", buf, expected);
+    }
+}
+
+static const struct in6=
_addr no_ipv6 =3D IN6ADDR_ANY_INIT;
+
+static struct ifconfig_pool *
+pool_=
v4(enum pool_type type, in_addr_t start, in_addr_t end, bool duplicate_cn)
=
+{
+    return ifconfig_pool_init(true, type, start, end, duplicate_cn, fal=
se, no_ipv6, 0);
+}
+
+static struct ifconfig_pool *
+pool_v6(const char *b=
ase, int netbits)
+{
+    return ifconfig_pool_init(false, IFCONFIG_POOL_IN=
DIV, 0, 0, false, true, ip6(base), netbits);
+}
+
+/* ---------------------=
------------------------------------------------- */
+/* ifconfig_pool_veri=
fy_range                                             */
+/* ---------------=
------------------------------------------------------- */
+
+static void
+=
test_verify_range(void **state)
+{
+    const in_addr_t start =3D IP4(10, 1=
, 0, 0);
+
+    assert_true(ifconfig_pool_verify_range(M_WARN, start, start=
));
+    assert_true(ifconfig_pool_verify_range(M_WARN, start, start + 100)=
);
+    assert_true(ifconfig_pool_verify_range(M_WARN, start, start + IFCON=
FIG_POOL_MAX - 1));
+
+    assert_false(ifconfig_pool_verify_range(M_WARN, =
start, start + IFCONFIG_POOL_MAX));
+    assert_non_null(strstr(mock_msg_bu=
f, "too large"));
+
+    /* start > end, this also triggers the "too large"=
 check since
+     * end - start wraps around */
+    assert_false(ifconfig=
_pool_verify_range(M_WARN, start + 1, start));
+}
+
+/* -------------------=
--------------------------------------------------- */
+/* ifconfig_pool_in=
it                                                     */
+/* -------------=
--------------------------------------------------------- */
+
+static void=

+test_init_30net(void **state)
+{
+    /* the classic example: 10=2E1=2E0=
=2E4 - 10=2E1=2E0=2E255 */
+    struct ifconfig_pool *p =3D pool_v4(IFCONFI=
G_POOL_30NET, IP4(10, 1, 0, 4), IP4(10, 1, 0, 255),
+                      =
                false);
+    assert_true(p->ipv4=2Eenabled);
+    assert_fa=
lse(p->ipv6=2Eenabled);
+    assert_int_equal(p->ipv4=2Etype, IFCONFIG_POOL=
_30NET);
+    assert_int_equal(p->ipv4=2Ebase, IP4(10, 1, 0, 4));
+    asse=
rt_int_equal(p->size, 63);
+    assert_false(p->duplicate_cn);
+    ifconfi=
g_pool_free(p);
+
+    /* start and end not aligned to /30 boundaries */
+ =
   p =3D pool_v4(IFCONFIG_POOL_30NET, IP4(10, 1, 0, 6), IP4(10, 1, 0, 13), =
true);
+    assert_int_equal(p->ipv4=2Ebase, IP4(10, 1, 0, 4));
+    /* 10=
=2E1=2E0=2E4/30, =2E8/30, =2E12/30 */
+    assert_int_equal(p->size, 3);
+ =
   assert_true(p->duplicate_cn);
+    ifconfig_pool_free(p);
+
+    /* smal=
lest possible pool: two /30 */
+    p =3D pool_v4(IFCONFIG_POOL_30NET, IP4(=
10, 1, 0, 0), IP4(10, 1, 0, 7), false);
+    assert_int_equal(p->size, 2);
=
+    ifconfig_pool_free(p);
+}
+
+static void
+test_init_indiv(void **state=
)
+{
+    struct ifconfig_pool *p =3D pool_v4(IFCONFIG_POOL_INDIV, IP4(10, =
1, 0, 6), IP4(10, 1, 0, 13),
+                                      false);=

+    assert_int_equal(p->ipv4=2Etype, IFCONFIG_POOL_INDIV);
+    assert_in=
t_equal(p->ipv4=2Ebase, IP4(10, 1, 0, 6));
+    assert_int_equal(p->size, 8=
);
+    ifconfig_pool_free(p);
+
+    /* maximum size */
+    p =3D pool_v4=
(IFCONFIG_POOL_INDIV, IP4(10, 1, 0, 0), IP4(10, 1, 0, 0) + IFCONFIG_POOL_MA=
X - 1,
+                false);
+    assert_int_equal(p->size, IFCONFIG_POO=
L_MAX);
+    ifconfig_pool_free(p);
+}
+
+static void
+test_init_invalid_ra=
nge(void **state)
+{
+    /* start > end */
+    expect_assert_failure(pool=
_v4(IFCONFIG_POOL_INDIV, IP4(10, 1, 0, 10), IP4(10, 1, 0, 1), false));
+   =
 /* too large */
+    expect_assert_failure(pool_v4(IFCONFIG_POOL_INDIV, IP=
4(10, 1, 0, 0),
+                                  IP4(10, 1, 0, 0) + IFCON=
FIG_POOL_MAX, false));
+}
+
+static void
+test_init_ipv6(void **state)
+{
+=
    /* base with host part zero gets incremented to avoid ::0 */
+    struc=
t ifconfig_pool *p =3D pool_v6("2001:db8::", 64);
+    assert_false(p->ipv4=
=2Eenabled);
+    assert_true(p->ipv6=2Eenabled);
+    assert_ip6_equal(p->=
ipv6=2Ebase, "2001:db8::1");
+    assert_int_equal(p->size, IFCONFIG_POOL_M=
AX);
+    ifconfig_pool_free(p);
+
+    /* base not at the start of the sub=
net is used as-is */
+    p =3D pool_v6("2001:db8::1000", 64);
+    assert_=
ip6_equal(p->ipv6=2Ebase, "2001:db8::1000");
+    assert_int_equal(p->size,=
 IFCONFIG_POOL_MAX);
+    ifconfig_pool_free(p);
+
+    /* small networks: =
size is limited by the end of the network */
+    p =3D pool_v6("2001:db8::=
", 124);
+    assert_ip6_equal(p->ipv6=2Ebase, "2001:db8::1");
+    assert_=
int_equal(p->size, 15);
+    ifconfig_pool_free(p);
+
+    p =3D pool_v6("2=
001:db8::8", 124);
+    assert_ip6_equal(p->ipv6=2Ebase, "2001:db8::8");
+ =
   assert_int_equal(p->size, 8);
+    ifconfig_pool_free(p);
+
+    /* netw=
ork bits inside the last 32 bits must be ignored when computing
+     * the=
 offset into the network=2E 2001:db8::1:0/112 has host part 0 */
+    p =3D=
 pool_v6("2001:db8::1:0", 112);
+    assert_ip6_equal(p->ipv6=2Ebase, "2001=
:db8::1:1");
+    assert_int_equal(p->size, 65535);
+    ifconfig_pool_free=
(p);
+
+    p =3D pool_v6("2001:db8::ffff:fff0", 124);
+    assert_ip6_equa=
l(p->ipv6=2Ebase, "2001:db8::ffff:fff1");
+    assert_int_equal(p->size, 15=
);
+    ifconfig_pool_free(p);
+
+    /* netbits < 112: always the maximum =
size */
+    p =3D pool_v6("2001:db8::ffff:fff0", 96);
+    assert_ip6_equa=
l(p->ipv6=2Ebase, "2001:db8::ffff:fff0");
+    assert_int_equal(p->size, IF=
CONFIG_POOL_MAX);
+    ifconfig_pool_free(p);
+
+    /* smallest possible p=
ool */
+    p =3D pool_v6("2001:db8::", 126);
+    assert_int_equal(p->size=
, 3);
+    ifconfig_pool_free(p);
+    p =3D pool_v6("2001:db8::1", 126);
+=
    assert_ip6_equal(p->ipv6=2Ebase, "2001:db8::1");
+    assert_int_equal(=
p->size, 3);
+    ifconfig_pool_free(p);
+}
+
+static void
+test_init_dual_=
stack(void **state)
+{
+    /* the pool size notice is M_INFO */
+    mock_=
set_debug_level(1);
+
+    /* IPv4 pool smaller: IPv4 pool size wins */
+  =
  struct ifconfig_pool *p =3D
+        ifconfig_pool_init(true, IFCONFIG_PO=
OL_30NET, IP4(10, 1, 0, 4), IP4(10, 1, 0, 255), false,
+                   =
        true, ip6("2001:db8::"), 64);
+    assert_true(p->ipv4=2Eenabled);
=
+    assert_true(p->ipv6=2Eenabled);
+    assert_int_equal(p->size, 63);
+ =
   assert_non_null(strstr(mock_msg_buf, "IPv4 pool size limits"));
+    ifc=
onfig_pool_free(p);
+
+    /* IPv6 pool smaller: IPv6 pool size wins, warni=
ng is printed */
+    p =3D ifconfig_pool_init(true, IFCONFIG_POOL_INDIV, I=
P4(10, 1, 0, 1), IP4(10, 1, 0, 100), false,
+                           tru=
e, ip6("2001:db8::"), 124);
+    assert_int_equal(p->size, 15);
+    assert=
_non_null(strstr(mock_msg_buf, "IPv6 pool size limits"));
+    ifconfig_poo=
l_free(p);
+
+    /* equal size: no message about the pool size */
+    CLE=
AR(mock_msg_buf);
+    p =3D ifconfig_pool_init(true, IFCONFIG_POOL_INDIV, =
IP4(10, 1, 0, 1), IP4(10, 1, 0, 15), false,
+                           tru=
e, ip6("2001:db8::"), 124);
+    assert_int_equal(p->size, 15);
+    assert=
_null(strstr(mock_msg_buf, "pool size limits"));
+    ifconfig_pool_free(p)=
;
+
+    mock_set_debug_level(0);
+}
+
+static void
+test_free_null(void **=
state)
+{
+    ifconfig_pool_free(NULL);
+}
+
+/* -------------------------=
--------------------------------------------- */
+/* ifconfig_pool_acquire =
/ ifconfig_pool_release                          */
+/* -------------------=
--------------------------------------------------- */
+
+static void
+test=
_acquire_30net(void **state)
+{
+    struct ifconfig_pool *p =3D pool_v4(IF=
CONFIG_POOL_30NET, IP4(10, 1, 0, 4), IP4(10, 1, 0, 255),
+                 =
                     true);
+    assert_int_equal(p->size, 63);
+
+    for =
(int i =3D 0; i < p->size; i++)
+    {
+        in_addr_t local =3D 0, remo=
te =3D 0;
+        ifconfig_pool_handle h =3D ifconfig_pool_acquire(p, &loc=
al, &remote, NULL, NULL);
+        assert_int_equal(h, i);
+        assert_=
true(p->list[h]=2Ein_use);
+        assert_null(p->list[h]=2Ecommon_name);
=
+        in_addr_t b =3D IP4(10, 1, 0, 4) + 4 * (in_addr_t)i;
+        asse=
rt_int_equal(local, b + 1);
+        assert_int_equal(remote, b + 2);
+    =
}
+
+    /* pool exhausted */
+    in_addr_t local =3D 0x12345678, remote =
=3D 0x12345678;
+    assert_int_equal(ifconfig_pool_acquire(p, &local, &rem=
ote, NULL, NULL), -1);
+    /* output is not touched */
+    assert_int_equ=
al(local, 0x12345678);
+    assert_int_equal(remote, 0x12345678);
+
+    if=
config_pool_free(p);
+}
+
+static void
+test_acquire_indiv(void **state)
+{=

+    struct ifconfig_pool *p =3D pool_v4(IFCONFIG_POOL_INDIV, IP4(10, 1, 0=
, 10), IP4(10, 1, 0, 19),
+                                      true);
+  =
  assert_int_equal(p->size, 10);
+
+    for (int i =3D 0; i < p->size; i++)=

+    {
+        in_addr_t local =3D 0xffffffff, remote =3D 0;
+        ifc=
onfig_pool_handle h =3D ifconfig_pool_acquire(p, &local, &remote, NULL, NUL=
L);
+        assert_int_equal(h, i);
+        assert_true(p->list[h]=2Ein_u=
se);
+        assert_null(p->list[h]=2Ecommon_name);
+        assert_int_eq=
ual(local, 0);
+        assert_int_equal(remote, IP4(10, 1, 0, 10) + (in_ad=
dr_t)i);
+    }
+
+    /* pool exhausted */
+    in_addr_t local =3D 0x1234=
5678, remote =3D 0x12345678;
+    assert_int_equal(ifconfig_pool_acquire(p,=
 &local, &remote, NULL, NULL), -1);
+    /* output is not touched */
+    a=
ssert_int_equal(local, 0x12345678);
+    assert_int_equal(remote, 0x1234567=
8);
+
+    ifconfig_pool_free(p);
+}
+
+static void
+test_acquire_null_outp=
uts(void **state)
+{
+    struct ifconfig_pool *p =3D
+        ifconfig_poo=
l_init(true, IFCONFIG_POOL_INDIV, IP4(10, 1, 0, 10), IP4(10, 1, 0, 19), fal=
se,
+                           true, ip6("2001:db8::"), 64);
+
+    /* loc=
al without remote: IPv4 output is skipped */
+    in_addr_t local =3D 0x123=
45678;
+    ifconfig_pool_handle h =3D ifconfig_pool_acquire(p, &local, NUL=
L, NULL, "cn1");
+    assert_int_equal(h, 0);
+    assert_true(p->list[h]=
=2Ein_use);
+    assert_string_equal(p->list[h]=2Ecommon_name, "cn1");
+   =
 assert_int_equal(local, 0x12345678);
+
+    /* nothing requested at all st=
ill allocates a slot */
+    h =3D ifconfig_pool_acquire(p, NULL, NULL, NUL=
L, "cn2");
+    assert_int_equal(h, 1);
+    assert_true(p->list[h]=2Ein_us=
e);
+    assert_string_equal(p->list[h]=2Ecommon_name, "cn2");
+
+    ifcon=
fig_pool_free(p);
+}
+
+static void
+test_acquire_ipv6(void **state)
+{
+  =
  struct ifconfig_pool *p =3D pool_v6("2001:db8::fffe", 64);
+
+    in_addr=
_t local =3D 0x12345678, remote =3D 0x12345678;
+    struct in6_addr r6;
+
=
+    ifconfig_pool_handle h =3D ifconfig_pool_acquire(p, &local, &remote, &=
r6, NULL);
+    assert_int_equal(h, 0);
+    assert_true(p->list[h]=2Ein_us=
e);
+    assert_null(p->list[h]=2Ecommon_name);
+    assert_ip6_equal(r6, "=
2001:db8::fffe");
+    /* no IPv4 pool: IPv4 output untouched */
+    asser=
t_int_equal(local, 0x12345678);
+    assert_int_equal(remote, 0x12345678);
=
+
+    h =3D ifconfig_pool_acquire(p, NULL, NULL, &r6, NULL);
+    assert_i=
nt_equal(h, 1);
+    assert_true(p->list[h]=2Ein_use);
+    assert_null(p->=
list[h]=2Ecommon_name);
+    assert_ip6_equal(r6, "2001:db8::ffff");
+
+   =
 /* carries over into the next 16 bit group */
+    h =3D ifconfig_pool_acq=
uire(p, NULL, NULL, &r6, NULL);
+    assert_int_equal(h, 2);
+    assert_tr=
ue(p->list[h]=2Ein_use);
+    assert_null(p->list[h]=2Ecommon_name);
+    a=
ssert_ip6_equal(r6, "2001:db8::1:0");
+
+    ifconfig_pool_free(p);
+}
+
+s=
tatic void
+test_acquire_dual_stack(void **state)
+{
+    struct ifconfig_p=
ool *p =3D
+        ifconfig_pool_init(true, IFCONFIG_POOL_30NET, IP4(10, 8=
, 0, 4), IP4(10, 8, 0, 255), false,
+                           true, ip6("=
2001:db8::"), 64);
+
+    for (int i =3D 0; i < 5; i++)
+    {
+        cha=
r cn[32];
+        snprintf(cn, sizeof(cn), "client%d", i);
+        in_add=
r_t local, remote;
+        struct in6_addr r6;
+        ifconfig_pool_hand=
le h =3D ifconfig_pool_acquire(p, &local, &remote, &r6, cn);
+        asser=
t_int_equal(h, i);
+        assert_true(p->list[h]=2Ein_use);
+        /* t=
he pool keeps its own copy of the common name */
+        assert_string_equ=
al(p->list[h]=2Ecommon_name, cn);
+        assert_ptr_not_equal(p->list[h]=
=2Ecommon_name, cn);
+        assert_int_equal(local, IP4(10, 8, 0, 5) + 4 =
* (in_addr_t)i);
+        assert_int_equal(remote, IP4(10, 8, 0, 6) + 4 * (=
in_addr_t)i);
+
+        char expected6[64];
+        snprintf(expected6, s=
izeof(expected6), "2001:db8::%x", i + 1);
+        assert_ip6_equal(r6, exp=
ected6);
+    }
+
+    ifconfig_pool_free(p);
+}
+
+static void
+test_relea=
se_invalid(void **state)
+{
+    struct ifconfig_pool *p =3D pool_v4(IFCONF=
IG_POOL_INDIV, IP4(10, 1, 0, 1), IP4(10, 1, 0, 4),
+                       =
               false);
+
+    assert_false(ifconfig_pool_release(NULL, 0, t=
rue));
+    assert_false(ifconfig_pool_release(p, -1, true));
+    assert_f=
alse(ifconfig_pool_release(p, p->size, true));
+    assert_false(ifconfig_p=
ool_release(p, p->size + 1000, false));
+
+    /* releasing a slot that is =
not in use is harmless */
+    assert_true(ifconfig_pool_release(p, 0, true=
));
+    assert_false(p->list[0]=2Ein_use);
+
+    ifconfig_pool_free(p);
+=
}
+
+/*
+ * Fill a pool of 8 slots with clients c0=2E=2Ec7, then release sl=
ot 5 at time 100
+ * and slot 2 at time 200=2E Slot 5 is now both the slot =
released earliest and
+ * the slot previously held by "c5", so without dupl=
icate_cn both selection
+ * rules pick slot 5 for "c5"=2E With duplicate_cn=
 the first free slot (2) is
+ * taken regardless of release time and common=
 name=2E
+ */
+static void
+check_release_order(bool duplicate_cn)
+{
+    =
struct ifconfig_pool *p =3D pool_v4(IFCONFIG_POOL_INDIV, IP4(10, 1, 0, 1), =
IP4(10, 1, 0, 8),
+                                      duplicate_cn);
+
+=
    for (int i =3D 0; i < 8; i++)
+    {
+        char cn[32];
+        snp=
rintf(cn, sizeof(cn), "c%d", i);
+        assert_int_equal(ifconfig_pool_ac=
quire(p, NULL, NULL, NULL, cn), i);
+    }
+    assert_int_equal(ifconfig_p=
ool_acquire(p, NULL, NULL, NULL, "other"), -1);
+
+    now =3D 100;
+    as=
sert_true(ifconfig_pool_release(p, 5, false));
+    now =3D 200;
+    asser=
t_true(ifconfig_pool_release(p, 2, false));
+    assert_false(p->list[2]=2E=
in_use);
+    assert_false(p->list[5]=2Ein_use);
+
+    const int first =3D=
 duplicate_cn ? 2 : 5;
+    const int second =3D duplicate_cn ? 5 : 2;
+
+ =
   assert_int_equal(ifconfig_pool_acquire(p, NULL, NULL, NULL, "c5"), first=
);
+    assert_string_equal(p->list[first]=2Ecommon_name, "c5");
+    asser=
t_int_equal(ifconfig_pool_acquire(p, NULL, NULL, NULL, "other"), second);
+=
    assert_string_equal(p->list[second]=2Ecommon_name, "other");
+    asser=
t_int_equal(ifconfig_pool_acquire(p, NULL, NULL, NULL, NULL), -1);
+
+    i=
fconfig_pool_free(p);
+}
+
+static void
+test_release_duplicate_cn(void **s=
tate)
+{
+    /* in duplicate_cn mode, the first free slot is always taken =
*/
+    check_release_order(true);
+    /* without it, the same scenario re=
turns the client's old slot */
+    check_release_order(false);
+
+    /* i=
n duplicate_cn mode, one common name can hold every slot */
+    struct ifc=
onfig_pool *p =3D pool_v4(IFCONFIG_POOL_INDIV, IP4(10, 1, 0, 1), IP4(10, 1,=
 0, 8),
+                                      true);
+    for (int i =3D 0=
; i < 8; i++)
+    {
+        assert_int_equal(ifconfig_pool_acquire(p, NUL=
L, NULL, NULL, "same"), i);
+        assert_true(p->list[i]=2Ein_use);
+   =
     assert_string_equal(p->list[i]=2Ecommon_name, "same");
+    }
+    ass=
ert_int_equal(ifconfig_pool_acquire(p, NULL, NULL, NULL, "same"), -1);
+   =
 ifconfig_pool_free(p);
+}
+
+static void
+test_release_soft_sticky(void **=
state)
+{
+    struct ifconfig_pool *p =3D pool_v4(IFCONFIG_POOL_30NET, IP4=
(10, 1, 0, 0), IP4(10, 1, 0, 31),
+                                      fa=
lse);
+    assert_int_equal(p->size, 8);
+
+    now =3D 1000;
+    assert_i=
nt_equal(ifconfig_pool_acquire(p, NULL, NULL, NULL, "alice"), 0);
+    asse=
rt_int_equal(ifconfig_pool_acquire(p, NULL, NULL, NULL, "bob"), 1);
+    as=
sert_int_equal(ifconfig_pool_acquire(p, NULL, NULL, NULL, "carol"), 2);
+
+=
    /* soft release keeps the common name and records the release time */
+=
    assert_true(ifconfig_pool_release(p, 1, false));
+    assert_false(p->l=
ist[1]=2Ein_use);
+    assert_string_equal(p->list[1]=2Ecommon_name, "bob")=
;
+    assert_int_equal(p->list[1]=2Elast_release, 1000);
+
+    /* a diffe=
rent client prefers never used slots over released ones */
+    assert_int_=
equal(ifconfig_pool_acquire(p, NULL, NULL, NULL, "dave"), 3);
+
+    /* the=
 returning client gets its old address back */
+    in_addr_t local, remote=
;
+    assert_int_equal(ifconfig_pool_acquire(p, &local, &remote, NULL, "bo=
b"), 1);
+    assert_int_equal(local, IP4(10, 1, 0, 5));
+    assert_int_eq=
ual(remote, IP4(10, 1, 0, 6));
+    assert_true(p->list[1]=2Ein_use);
+    =
assert_string_equal(p->list[1]=2Ecommon_name, "bob");
+    assert_int_equal=
(p->list[1]=2Elast_release, 0);
+
+    /* a client without a common name ne=
ver matches a previous allocation */
+    assert_true(ifconfig_pool_release=
(p, 2, false));
+    assert_int_equal(ifconfig_pool_acquire(p, NULL, NULL, =
NULL, NULL), 4);
+
+    ifconfig_pool_free(p);
+}
+
+static void
+test_rele=
ase_hard(void **state)
+{
+    struct ifconfig_pool *p =3D pool_v4(IFCONFIG=
_POOL_INDIV, IP4(10, 1, 0, 1), IP4(10, 1, 0, 4),
+                         =
             false);
+
+    now =3D 2000;
+    assert_int_equal(ifconfig_po=
ol_acquire(p, NULL, NULL, NULL, "placeholder"), 0);
+    assert_int_equal(i=
fconfig_pool_acquire(p, NULL, NULL, NULL, "alice"), 1);
+    assert_int_equ=
al(ifconfig_pool_acquire(p, NULL, NULL, NULL, "bob"), 2);
+    assert_int_e=
qual(ifconfig_pool_acquire(p, NULL, NULL, NULL, "carol"), 3);
+
+    /* har=
d release forgets the client */
+    assert_true(ifconfig_pool_release(p, 1=
, true));
+    assert_false(p->list[1]=2Ein_use);
+    assert_null(p->list[=
1]=2Ecommon_name);
+    assert_int_equal(p->list[1]=2Elast_release, 0);
+
+=
    /* free slot 0 with release time 0 as well, so it ties with alice's old=

+     * slot and wins by its lower index */
+    assert_true(ifconfig_pool=
_release(p, 0, true));
+
+    /* soft release keeps the name */
+    assert=
_true(ifconfig_pool_release(p, 2, false));
+    assert_string_equal(p->list=
[2]=2Ecommon_name, "bob");
+
+    /* "alice" is not remembered anymore: she=
 gets the first of the slots
+     * released earliest (0), not her old slo=
t (1) */
+    assert_int_equal(ifconfig_pool_acquire(p, NULL, NULL, NULL, "=
alice"), 0);
+    /* "bob" is still remembered and gets his old slot, even =
though slot 1
+     * was released earlier */
+    assert_int_equal(ifconfi=
g_pool_acquire(p, NULL, NULL, NULL, "bob"), 2);
+    /* alice's old slot is=
 free for anyone */
+    assert_int_equal(ifconfig_pool_acquire(p, NULL, NU=
LL, NULL, "dave"), 1);
+    assert_int_equal(ifconfig_pool_acquire(p, NULL,=
 NULL, NULL, "erin"), -1);
+
+    ifconfig_pool_free(p);
+}
+
+static void
=
+test_release_lru(void **state)
+{
+    struct ifconfig_pool *p =3D pool_v4=
(IFCONFIG_POOL_INDIV, IP4(10, 1, 0, 1), IP4(10, 1, 0, 4),
+                =
                      false);
+
+    for (int i =3D 0; i < 4; i++)
+    {
+=
        char cn[32];
+        snprintf(cn, sizeof(cn), "c%d", i);
+        =
assert_int_equal(ifconfig_pool_acquire(p, NULL, NULL, NULL, cn), i);
+    }=

+
+    /* release in non-sequential order at increasing times */
+    now =
=3D 100;
+    ifconfig_pool_release(p, 2, false);
+    now =3D 200;
+    if=
config_pool_release(p, 0, false);
+    now =3D 300;
+    ifconfig_pool_rele=
ase(p, 3, false);
+
+    /* new clients take over the slot released earlies=
t */
+    assert_int_equal(ifconfig_pool_acquire(p, NULL, NULL, NULL, "n1")=
, 2);
+    assert_string_equal(p->list[2]=2Ecommon_name, "n1");
+    /* "c3=
" still gets its old slot, even though slot 0 was released earlier */
+    =
assert_int_equal(ifconfig_pool_acquire(p, NULL, NULL, NULL, "c3"), 3);
+   =
 /* the next new client gets the remaining slot */
+    assert_int_equal(if=
config_pool_acquire(p, NULL, NULL, NULL, "n2"), 0);
+    assert_string_equa=
l(p->list[0]=2Ecommon_name, "n2");
+    assert_int_equal(ifconfig_pool_acqu=
ire(p, NULL, NULL, NULL, "n3"), -1);
+
+    ifconfig_pool_free(p);
+}
+
+st=
atic void
+test_exhaust_and_refill(void **state)
+{
+    /* the test that u=
sed to live in ifconfig_pool_test() */
+    struct ifconfig_pool *p =3D poo=
l_v4(IFCONFIG_POOL_30NET, IP4(10, 1, 0, 4), IP4(10, 1, 0, 255),
+          =
                            true);
+    ifconfig_pool_handle array[256];
+ =
   int count =3D 0;
+    /* range of handles released and reacquired, end i=
s exclusive */
+    const int first_released =3D 256 / 16;
+    const int e=
nd_released =3D 256 / 8;
+
+    for (int i =3D 0; i < 256; ++i)
+    {
+   =
     array[i] =3D ifconfig_pool_acquire(p, NULL, NULL, NULL, NULL);
+      =
  if (array[i] < 0)
+        {
+            break;
+        }
+        coun=
t++;
+    }
+    assert_int_equal(count, p->size);
+
+    for (int i =3D fi=
rst_released; i < end_released; ++i)
+    {
+        assert_true(ifconfig_p=
ool_release(p, array[i], false));
+    }
+
+    count =3D 0;
+    for (int =
i =3D 0; i < 256; ++i)
+    {
+        ifconfig_pool_handle h =3D ifconfig_=
pool_acquire(p, NULL, NULL, NULL, NULL);
+        if (h < 0)
+        {
+  =
          break;
+        }
+        assert_int_equal(h, first_released + i=
);
+        count++;
+    }
+    assert_int_equal(count, end_released - fir=
st_released);
+
+    ifconfig_pool_free(p);
+}
+
+/* ----------------------=
------------------------------------------------ */
+/* persistence: ifconf=
ig_pool_read / ifconfig_pool_write                  */
+/* ----------------=
------------------------------------------------------ */
+
+struct persist=
_state
+{
+    struct gc_arena gc;
+    const char *filename;
+};
+
+static=
 int
+persist_setup(void **state)
+{
+    struct persist_state *s =3D callo=
c(1, sizeof(*s));
+    assert_non_null(s);
+    s->gc =3D gc_new();
+    s-=
>filename =3D platform_create_temp_file(platform_get_tmp_dir(), "pool", &s-=
>gc);
+    assert_non_null(s->filename);
+    *state =3D s;
+    return 0;
=
+}
+
+static int
+persist_teardown(void **state)
+{
+    struct persist_sta=
te *s =3D *state;
+    platform_unlink(s->filename);
+    gc_free(&s->gc);
=
+    free(s);
+    return 0;
+}
+
+static void
+write_file(const char *file=
name, const char *content)
+{
+    FILE *f =3D fopen(filename, "wb");
+    =
assert_non_null(f);
+    assert_int_equal(fwrite(content, 1, strlen(content=
), f), strlen(content));
+    assert_int_equal(fclose(f), 0);
+}
+
+static =
char *
+read_file(const char *filename)
+{
+    FILE *f =3D fopen(filename,=
 "rb");
+    assert_non_null(f);
+    static char buf[4096];
+    size_t le=
n =3D fread(buf, 1, sizeof(buf) - 1, f);
+    buf[len] =3D '\0';
+    fclos=
e(f);
+    return buf;
+}
+
+static void
+read_pool_file(struct ifconfig_po=
ol *p, const char *filename, int refresh_freq)
+{
+    struct ifconfig_pool=
_persist *persist =3D ifconfig_pool_persist_init(filename, refresh_freq);
+=
    assert_non_null(persist);
+    assert_non_null(persist->file);
+    ass=
ert_int_equal(persist->fixed, refresh_freq <=3D 0);
+    ifconfig_pool_read=
(persist, p);
+    ifconfig_pool_persist_close(persist);
+}
+
+static void
=
+test_persist_read_v4(void **state)
+{
+    struct persist_state *s =3D *st=
ate;
+    write_file(s->filename, "# a comment\n"
+                        =
    "; another comment\n"
+                            "\n"
+              =
              "alice,10=2E8=2E0=2E8,\n"
+                            "bob,1=
0=2E8=2E0=2E12\r\n"
+                            "carol,10=2E8=2E0=2E17,\n"=
            /* not a /30 base: rounded down */
+                           =
 "dave,10=2E9=2E0=2E4,\n"              /* out of range */
+                =
            "erin,not-an-ip,\n"             /* invalid */
+                =
            "frank\n"                       /* missing IP */
+             =
               "gina,,\n"                      /* empty IP */
+            =
                "harry,10=2E8=2E0=2E36,2001:db8::1\n" /* IPv6 ignored, no v=
6 pool */
+                            "ivan,10=2E8=2E0=2E252,\n"          =
  /* last /30 of the pool */
+                            "judy,10=2E8=2E1=
=2E0,\n"              /* first /30 after the pool */
+    );
+
+    struct =
ifconfig_pool *p =3D pool_v4(IFCONFIG_POOL_30NET, IP4(10, 8, 0, 4), IP4(10,=
 8, 0, 255),
+                                      false);
+    read_pool_=
file(p, s->filename, 600);
+
+    for (int i =3D 0; i < p->size; i++)
+    =
{
+        assert_false(p->list[i]=2Ein_use);
+        assert_false(p->list=
[i]=2Efixed);
+    }
+    assert_null(p->list[0]=2Ecommon_name);
+    asser=
t_string_equal(p->list[1]=2Ecommon_name, "alice");
+    assert_string_equal=
(p->list[2]=2Ecommon_name, "bob");
+    assert_string_equal(p->list[3]=2Eco=
mmon_name, "carol");
+    assert_null(p->list[4]=2Ecommon_name);
+    asser=
t_null(p->list[5]=2Ecommon_name);
+    assert_null(p->list[6]=2Ecommon_name=
);
+    assert_null(p->list[7]=2Ecommon_name);
+    assert_string_equal(p->=
list[8]=2Ecommon_name, "harry");
+    for (int i =3D 9; i < 62; i++)
+    {=

+        assert_null(p->list[i]=2Ecommon_name);
+    }
+    /* the handle =
is the offset in /30 units, so addresses beyond the first
+     * pool->siz=
e addresses must still be found */
+    assert_int_equal(p->size, 63);
+   =
 assert_non_null(p->list[62]=2Ecommon_name);
+    assert_string_equal(p->li=
st[62]=2Ecommon_name, "ivan");
+
+    /* clients get their persisted addres=
ses */
+    in_addr_t local, remote;
+    assert_int_equal(ifconfig_pool_ac=
quire(p, &local, &remote, NULL, "bob"), 2);
+    assert_int_equal(remote, I=
P4(10, 8, 0, 14));
+    assert_int_equal(ifconfig_pool_acquire(p, NULL, NUL=
L, NULL, "harry"), 8);
+    assert_int_equal(ifconfig_pool_acquire(p, &loca=
l, &remote, NULL, "ivan"), 62);
+    assert_int_equal(remote, IP4(10, 8, 0,=
 254));
+
+    /* a new client gets a slot not used by a persisted client *=
/
+    assert_int_equal(ifconfig_pool_acquire(p, NULL, NULL, NULL, "dave"),=
 0);
+    assert_int_equal(ifconfig_pool_acquire(p, NULL, NULL, NULL, "erin=
"), 4);
+
+    ifconfig_pool_free(p);
+}
+
+static void
+test_persist_read_=
indiv(void **state)
+{
+    struct persist_state *s =3D *state;
+    write_=
file(s->filename, "alice,10=2E8=2E0=2E100,\n"
+                            =
"bob,10=2E8=2E0=2E99,\n"   /* before the start */
+                        =
    "carol,10=2E8=2E0=2E109\n" /* last address */
+                        =
    "dave,10=2E8=2E0=2E110\n"  /* after the end */
+    );
+
+    struct if=
config_pool *p =3D pool_v4(IFCONFIG_POOL_INDIV, IP4(10, 8, 0, 100),
+      =
                                IP4(10, 8, 0, 109), false);
+    read_pool_=
file(p, s->filename, 600);
+
+    assert_string_equal(p->list[0]=2Ecommon_n=
ame, "alice");
+    assert_string_equal(p->list[9]=2Ecommon_name, "carol");=

+    for (int i =3D 1; i < 9; i++)
+    {
+        assert_null(p->list[i]=
=2Ecommon_name);
+    }
+
+    ifconfig_pool_free(p);
+}
+
+static void
+te=
st_persist_read_v6(void **state)
+{
+    struct persist_state *s =3D *state=
;
+    write_file(s->filename, "alice,,2001:db8::1\n"
+                    =
        "bob,,2001:db8::3\n"
+                            "carol,,2001:db8:=
1::4\n" /* different prefix */
+                            "dave,,2001:db8=
::\n"     /* before the base */
+                            "erin,,bogus\n=
"          /* invalid */
+                            "frank,,2001:db8::10\=
n"  /* after the end */
+                            "gina,,2001:db8::f\n" =
   /* last */
+    );
+
+    struct ifconfig_pool *p =3D pool_v6("2001:db8:=
:", 124);
+    assert_int_equal(p->size, 15);
+    read_pool_file(p, s->fil=
ename, 600);
+
+    assert_string_equal(p->list[0]=2Ecommon_name, "alice");=

+    assert_string_equal(p->list[2]=2Ecommon_name, "bob");
+    assert_str=
ing_equal(p->list[14]=2Ecommon_name, "gina");
+    int named =3D 0;
+    fo=
r (int i =3D 0; i < p->size; i++)
+    {
+        named +=3D p->list[i]=2Ec=
ommon_name !=3D NULL;
+    }
+    assert_int_equal(named, 3);
+
+    struct=
 in6_addr r6;
+    assert_int_equal(ifconfig_pool_acquire(p, NULL, NULL, &r=
6, "bob"), 2);
+    assert_ip6_equal(r6, "2001:db8::3");
+
+    ifconfig_po=
ol_free(p);
+}
+
+static void
+test_persist_read_dual_stack(void **state)
+=
{
+    struct persist_state *s =3D *state;
+    write_file(s->filename,
+  =
             "alice,10=2E8=2E0=2E4,2001:db8::1\n" /* matching offsets */
+ =
              "bob,10=2E8=2E0=2E8,2001:db8::5\n"   /* mismatch: IPv4 wins *=
/
+               "carol,10=2E9=2E0=2E0,2001:db8::3\n" /* IPv4 out of range=
: IPv6 used */
+               "dave,bogus,2001:db8::4\n"     /* IPv4 inval=
id: IPv6 used */
+               "erin,,2001:db8::5\n"          /* IPv6 onl=
y */
+    );
+
+    struct ifconfig_pool *p =3D
+        ifconfig_pool_init=
(true, IFCONFIG_POOL_30NET, IP4(10, 8, 0, 4), IP4(10, 8, 0, 255), false,
+ =
                          true, ip6("2001:db8::"), 64);
+    read_pool_file=
(p, s->filename, 600);
+
+    assert_string_equal(p->list[0]=2Ecommon_name,=
 "alice");
+    assert_string_equal(p->list[1]=2Ecommon_name, "bob");
+    =
assert_string_equal(p->list[2]=2Ecommon_name, "carol");
+    assert_string_=
equal(p->list[3]=2Ecommon_name, "dave");
+    assert_string_equal(p->list[4=
]=2Ecommon_name, "erin");
+
+    ifconfig_pool_free(p);
+}
+
+static void
+=
test_persist_read_duplicate_entries(void **state)
+{
+    struct persist_st=
ate *s =3D *state;
+    write_file(s->filename, "alice,10=2E8=2E0=2E1,\n"
+=
                            "bob,10=2E8=2E0=2E1,\n"); /* later entry overwr=
ites earlier */
+
+    struct ifconfig_pool *p =3D pool_v4(IFCONFIG_POOL_IN=
DIV, IP4(10, 8, 0, 1), IP4(10, 8, 0, 10),
+                                =
      false);
+    read_pool_file(p, s->filename, 600);
+    assert_string_=
equal(p->list[0]=2Ecommon_name, "bob");
+    ifconfig_pool_free(p);
+}
+
+s=
tatic void
+test_persist_read_fixed(void **state)
+{
+    struct persist_st=
ate *s =3D *state;
+    write_file(s->filename, "alice,10=2E8=2E0=2E1,\n"
+=
                            "bob,10=2E8=2E0=2E3,\n");
+
+    struct ifconfi=
g_pool *p =3D pool_v4(IFCONFIG_POOL_INDIV, IP4(10, 8, 0, 1), IP4(10, 8, 0, =
4),
+                                      false);
+    /* refresh_freq 0: =
entries are fixed */
+    read_pool_file(p, s->filename, 0);
+
+    assert_=
true(p->list[0]=2Efixed);
+    assert_false(p->list[1]=2Efixed);
+    asser=
t_true(p->list[2]=2Efixed);
+    assert_false(p->list[3]=2Efixed);
+
+    /=
* other clients never get the fixed addresses */
+    assert_int_equal(ifco=
nfig_pool_acquire(p, NULL, NULL, NULL, "x"), 1);
+    assert_int_equal(ifco=
nfig_pool_acquire(p, NULL, NULL, NULL, "y"), 3);
+    assert_int_equal(ifco=
nfig_pool_acquire(p, NULL, NULL, NULL, "z"), -1);
+
+    /* but the owner d=
oes */
+    assert_int_equal(ifconfig_pool_acquire(p, NULL, NULL, NULL, "bo=
b"), 2);
+    assert_int_equal(ifconfig_pool_acquire(p, NULL, NULL, NULL, "=
alice"), 0);
+
+    ifconfig_pool_free(p);
+}
+
+static void
+test_persist_=
read_missing_file(void **state)
+{
+    struct persist_state *s =3D *state;=

+    platform_unlink(s->filename);
+
+    struct ifconfig_pool *p =3D pool=
_v4(IFCONFIG_POOL_INDIV, IP4(10, 8, 0, 1), IP4(10, 8, 0, 4),
+             =
                         false);
+    /* read only: file cannot be opened *=
/
+    struct ifconfig_pool_persist *persist =3D ifconfig_pool_persist_init=
(s->filename, 0);
+    assert_non_null(persist);
+    ifconfig_pool_read(pe=
rsist, p);
+    assert_false(ifconfig_pool_write_trigger(persist));
+    if=
config_pool_persist_close(persist);
+
+    for (int i =3D 0; i < p->size; i=
++)
+    {
+        assert_null(p->list[i]=2Ecommon_name);
+    }
+
+    /*=
 NULL arguments are ignored */
+    ifconfig_pool_read(NULL, p);
+    ifcon=
fig_pool_write(NULL, p);
+    ifconfig_pool_persist_close(NULL);
+
+    ifc=
onfig_pool_free(p);
+}
+
+static void
+test_persist_write(void **state)
+{
=
+    struct persist_state *s =3D *state;
+    platform_unlink(s->filename);=

+
+    struct ifconfig_pool *p =3D
+        ifconfig_pool_init(true, IFCON=
FIG_POOL_30NET, IP4(10, 8, 0, 4), IP4(10, 8, 0, 255), false,
+             =
              true, ip6("2001:db8::"), 64);
+    assert_int_equal(ifconfig_=
pool_acquire(p, NULL, NULL, NULL, "alice"), 0);
+    assert_int_equal(ifcon=
fig_pool_acquire(p, NULL, NULL, NULL, NULL), 1);
+    assert_int_equal(ifco=
nfig_pool_acquire(p, NULL, NULL, NULL, "carol"), 2);
+    assert_int_equal(=
ifconfig_pool_acquire(p, NULL, NULL, NULL, "dave"), 3);
+    /* soft releas=
ed clients are still written, hard released are not */
+    ifconfig_pool_r=
elease(p, 2, false);
+    ifconfig_pool_release(p, 3, true);
+
+    struct =
ifconfig_pool_persist *persist =3D ifconfig_pool_persist_init(s->filename, =
600);
+    ifconfig_pool_write(persist, p);
+    ifconfig_pool_persist_clos=
e(persist);
+
+    assert_string_equal(read_file(s->filename), "alice,10=2E=
8=2E0=2E4,2001:db8::1\n"
+                                                "=
carol,10=2E8=2E0=2E12,2001:db8::3\n");
+
+    /* round trip */
+    struct =
ifconfig_pool *p2 =3D
+        ifconfig_pool_init(true, IFCONFIG_POOL_30NET=
, IP4(10, 8, 0, 4), IP4(10, 8, 0, 255), false,
+                           =
true, ip6("2001:db8::"), 64);
+    read_pool_file(p2, s->filename, 600);
+ =
   for (int i =3D 0; i < p->size; i++)
+    {
+        if (i =3D=3D 0 || i =
=3D=3D 2)
+        {
+            assert_string_equal(p2->list[i]=2Ecommon_=
name, p->list[i]=2Ecommon_name);
+        }
+        else
+        {
+     =
       assert_null(p2->list[i]=2Ecommon_name);
+        }
+    }
+
+    /* =
writing again replaces the old content */
+    ifconfig_pool_release(p, 0, =
true);
+    persist =3D ifconfig_pool_persist_init(s->filename, 600);
+    =
ifconfig_pool_write(persist, p);
+    ifconfig_pool_persist_close(persist);=

+    assert_string_equal(read_file(s->filename), "carol,10=2E8=2E0=2E12,20=
01:db8::3\n");
+
+    ifconfig_pool_free(p2);
+    ifconfig_pool_free(p);
+=
}
+
+static void
+test_persist_write_single_stack(void **state)
+{
+    str=
uct persist_state *s =3D *state;
+
+    struct ifconfig_pool *p =3D pool_v4=
(IFCONFIG_POOL_INDIV, IP4(10, 8, 0, 1), IP4(10, 8, 0, 4),
+                =
                      false);
+    ifconfig_pool_acquire(p, NULL, NULL, NUL=
L, "alice");
+    struct ifconfig_pool_persist *persist =3D ifconfig_pool_p=
ersist_init(s->filename, 600);
+    ifconfig_pool_write(persist, p);
+    i=
fconfig_pool_persist_close(persist);
+    assert_string_equal(read_file(s->=
filename), "alice,10=2E8=2E0=2E1,\n");
+    ifconfig_pool_free(p);
+
+    p=
 =3D pool_v6("2001:db8::100", 64);
+    ifconfig_pool_acquire(p, NULL, NULL=
, NULL, "bob");
+    persist =3D ifconfig_pool_persist_init(s->filename, 60=
0);
+    ifconfig_pool_write(persist, p);
+    ifconfig_pool_persist_close(=
persist);
+    assert_string_equal(read_file(s->filename), "bob,,2001:db8::=
100\n");
+    ifconfig_pool_free(p);
+}
+
+static void
+test_persist_write_=
readonly(void **state)
+{
+    struct persist_state *s =3D *state;
+    wri=
te_file(s->filename, "old,10=2E8=2E0=2E1,\n");
+
+    struct ifconfig_pool =
*p =3D pool_v4(IFCONFIG_POOL_INDIV, IP4(10, 8, 0, 1), IP4(10, 8, 0, 4),
+  =
                                    false);
+    ifconfig_pool_acquire(p, N=
ULL, NULL, NULL, "alice");
+
+    /* refresh_freq 0 opens the file read onl=
y, nothing is written */
+    struct ifconfig_pool_persist *persist =3D ifc=
onfig_pool_persist_init(s->filename, 0);
+    ifconfig_pool_write(persist, =
p);
+    assert_false(ifconfig_pool_write_trigger(persist));
+    ifconfig_=
pool_persist_close(persist);
+    assert_string_equal(read_file(s->filename=
), "old,10=2E8=2E0=2E1,\n");
+
+    ifconfig_pool_free(p);
+}
+
+static voi=
d
+test_persist_write_trigger(void **state)
+{
+    struct persist_state *s=
 =3D *state;
+
+    now =3D 10000;
+    struct ifconfig_pool_persist *persi=
st =3D ifconfig_pool_persist_init(s->filename, 60);
+    /* first trigger f=
ires immediately, then only after refresh_freq */
+    assert_true(ifconfig=
_pool_write_trigger(persist));
+    assert_false(ifconfig_pool_write_trigge=
r(persist));
+    now +=3D 59;
+    assert_false(ifconfig_pool_write_trigge=
r(persist));
+    now +=3D 1;
+    assert_true(ifconfig_pool_write_trigger(=
persist));
+    assert_false(ifconfig_pool_write_trigger(persist));
+    if=
config_pool_persist_close(persist);
+}
+
+#define PERSIST_TEST(t) cmocka_un=
it_test_setup_teardown(t, persist_setup, persist_teardown)
+
+int
+main(voi=
d)
+{
+    openvpn_unit_test_setup();
+
+    const struct CMUnitTest tests[=
] =3D {
+        cmocka_unit_test(test_verify_range),
+        cmocka_unit_=
test(test_init_30net),
+        cmocka_unit_test(test_init_indiv),
+       =
 cmocka_unit_test(test_init_invalid_range),
+        cmocka_unit_test(test_=
init_ipv6),
+        cmocka_unit_test(test_init_dual_stack),
+        cmock=
a_unit_test(test_free_null),
+        cmocka_unit_test(test_acquire_30net),=

+        cmocka_unit_test(test_acquire_indiv),
+        cmocka_unit_test(t=
est_acquire_null_outputs),
+        cmocka_unit_test(test_acquire_ipv6),
+ =
       cmocka_unit_test(test_acquire_dual_stack),
+        cmocka_unit_test=
(test_release_invalid),
+        cmocka_unit_test(test_release_duplicate_cn=
),
+        cmocka_unit_test(test_release_soft_sticky),
+        cmocka_uni=
t_test(test_release_hard),
+        cmocka_unit_test(test_release_lru),
+  =
      cmocka_unit_test(test_exhaust_and_refill),
+        PERSIST_TEST(test=
_persist_read_v4),
+        PERSIST_TEST(test_persist_read_indiv),
+       =
 PERSIST_TEST(test_persist_read_v6),
+        PERSIST_TEST(test_persist_rea=
d_dual_stack),
+        PERSIST_TEST(test_persist_read_duplicate_entries),
=
+        PERSIST_TEST(test_persist_read_fixed),
+        PERSIST_TEST(test_=
persist_read_missing_file),
+        PERSIST_TEST(test_persist_write),
+   =
     PERSIST_TEST(test_persist_write_single_stack),
+        PERSIST_TEST(t=
est_persist_write_readonly),
+        PERSIST_TEST(test_persist_write_trigg=
er),
+    };
+
+    return cmocka_run_group_tests_name("pool", tests, NULL,=
 NULL);
+}

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2=
465?usp=3Demail
To unsubscribe, or for help writing mail filters, visit htt=
ps://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newch=
ange
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ic9998=
b21e0ff24652fd7ee5cf983cfd2c335cc61
Gerrit-Change-Number: 2465
Gerrit-Patch=
Set: 1
Gerrit-Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Rev=
iewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <=
openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <ar=
ne-openvpn@rfc2549=2Eorg>

--HH1u4S6ZMBo=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Frank Lichtenheld would like =
Arne Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2465?usp=3Demail">View Change</a><=
/p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-s=
pace: pre-wrap;">pool: replace IFCONFIG_POOL_TEST with a unit test<br><br>i=
fconfig_pool_test() could only be enabled by editing pool=2Eh and then<br>r=
an in init_static() instead of OpenVPN itself=2E It no longer compiled,<br>=
since it still called ifconfig_pool_init() and ifconfig_pool_release()<br>w=
ith outdated arguments, and it only printed the assigned addresses<br>witho=
ut checking them=2E<br><br>Remove it and add test_pool, a cmocka unit test =
for pool=2Ec=2E It covers:<br>- ifconfig_pool_verify_range() and the range =
check in<br>  ifconfig_pool_init()<br>- pool setup for IPv4 (30net and indi=
vidual addresses), IPv6 and<br>  dual stack pools, including the skipping o=
f the all-zero IPv6 host<br>  address and the pool size warnings<br>- acqui=
ring addresses, including a full pool and NULL outputs<br>- the slot select=
ion on reacquire: the first free slot in<br>  duplicate_cn mode, otherwise =
the client&#39;s previous slot or the slot<br>  released earliest, and hard=
 releases forgetting the client<br>- reading and writing the ifconfig-pool-=
persist file, including<br>  invalid and out of range entries, IPv4/IPv6 of=
fset mismatches,<br>  fixed (read only) mode and the write trigger<br><br>g=
etaddr() and get_ipv6_addr() are replaced by inet_pton() based stubs<br>to =
avoid pulling in resolve=2Ec and its dependencies=2E<br><br>Change-Id: Ic99=
98b21e0ff24652fd7ee5cf983cfd2c335cc61<br>Signed-off-by: Frank Lichtenheld &=
lt;frank@lichtenheld=2Ecom&gt;<br>---<br>M CMakeLists=2Etxt<br>M src/openvp=
n/init=2Ec<br>M src/openvpn/pool=2Ec<br>M src/openvpn/pool=2Eh<br>M tests/u=
nit_tests/openvpn/Makefile=2Eam<br>A tests/unit_tests/openvpn/test_pool=2Ec=
<br>6 files changed, 1,151 insertions(+), 96 deletions(-)<br><br></pre><pre=
 class=3D"blocks" style=3D"font-family: monospace,monospace; white-space: p=
re-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/=
65/2465/1</pre><pre style=3D"font-family: monospace,monospace; white-space:=
 pre-wrap;"><span>diff --git a/CMakeLists=2Etxt b/CMakeLists=2Etxt</span><b=
r><span>index 97aa81b=2E=2E0229eea 100644</span><br><span>--- a/CMakeLists=
=2Etxt</span><br><span>+++ b/CMakeLists=2Etxt</span><br><span>@@ -710,6 +71=
0,7 @@</span><br><span>         &quot;test_options_parse&quot;</span><br><s=
pan>         &quot;test_packet_id&quot;</span><br><span>         &quot;test=
_pkt&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        &=
quot;test_pool&quot;</span><br><span>         &quot;test_provider&quot;</sp=
an><br><span>         &quot;test_socket&quot;</span><br><span>         &quo=
t;test_ssl&quot;</span><br><span>@@ -943,6 +944,17 @@</span><br><span>     =
    src/openvpn/base64=2Ec</span><br><span>         )</span><br><span> </sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    target_link_librari=
es(test_pool PUBLIC ${RESOLV_LIBRARIES})</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    target_sources(test_pool PRIVATE</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        tests/unit_tests/openvpn/mock=
_get_random=2Ec</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
    src/openvpn/fdmisc=2Ec</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        src/openvpn/interval=2Ec</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        src/openvpn/otime=2Ec</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        src/openvpn/pool=2Ec</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        src/openvpn/socket_util=2Ec<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        src/openvpn/=
status=2Ec</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        )=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span>  =
   target_link_libraries(test_socket PUBLIC ${RESOLV_LIBRARIES})</span><br>=
<span>     target_sources(test_socket PRIVATE</span><br><span>         test=
s/unit_tests/openvpn/mock_get_random=2Ec</span><br><span>diff --git a/src/o=
penvpn/init=2Ec b/src/openvpn/init=2Ec</span><br><span>index fdb26ab=2E=2E8=
a4f150 100644</span><br><span>--- a/src/openvpn/init=2Ec</span><br><span>++=
+ b/src/openvpn/init=2Ec</span><br><span>@@ -847,11 +847,6 @@</span><br><sp=
an> </span><br><span>     init_ssl_lib();</span><br><span> </span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-#ifdef IFCONFIG_POOL_TEST</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-    ifconfig_pool_test(0x0A010004=
, 0x0A0100FF);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    ret=
urn false;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#endif</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span> #ifdef T=
IME_TEST</span><br><span>     time_test();</span><br><span>     return fals=
e;</span><br><span>diff --git a/src/openvpn/pool=2Ec b/src/openvpn/pool=2Ec=
</span><br><span>index 9ee7601=2E=2Ee4fc082 100644</span><br><span>--- a/sr=
c/openvpn/pool=2Ec</span><br><span>+++ b/src/openvpn/pool=2Ec</span><br><sp=
an>@@ -726,87 +726,3 @@</span><br><span>         status_flush(persist-&gt;f=
ile);</span><br><span>     }</span><br><span> }</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-/*</span><br><span style=3D"color: hsl(0, 100%, 40%);">- * TESTING ONL=
Y</span><br><span style=3D"color: hsl(0, 100%, 40%);">- */</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-#ifdef IFCONFIG_POOL_TEST</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#=
define DUP_CN</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-void</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-ifconfig_pool_test(in_addr_t start, in_addr_t =
end)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-{</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-    struct gc_arena gc =3D gc_new();<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-    struct ifconfig_po=
ol *p =3D ifconfig_pool_init(IFCONFIG_POOL_30NET, start, end);</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-    /*struct ifconfig_pool *p =3D =
ifconfig_pool_init (IFCONFIG_POOL_INDIV, start, end);*/</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-    ifconfig_pool_handle array[256];</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-    int i;</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-    CLEAR(array);</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    msg(=
M_INFO | M_NOPREFIX, &quot;************ 1&quot;);</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-    for (i =3D 0; i &lt; (int)SIZE(array); ++i)=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    {</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-        char *cn;</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-        ifconfig_pool_handle h;</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-        in_addr_t local, remote=
;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        char buf[256=
];</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        snprintf(bu=
f, sizeof(buf), &quot;common-name-%d&quot;, i);</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-#ifdef DUP_CN</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-        cn =3D NULL;</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-#else</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-        cn =3D buf;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#=
endif</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        h =3D if=
config_pool_acquire(p, &amp;local, &amp;remote, NULL, cn);</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-        if (h &lt; 0)</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-        {</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-            break;</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-        }</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-        msg(M_INFO | M_NOPREFIX, &quot;IFCONFIG_POOL TEST pass 1:=
 l=3D%s r=3D%s cn=3D%s&quot;,</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-            print_in_addr_t(local, 0, &amp;gc), print_in_addr_t(rem=
ote, 0, &amp;gc), cn ? cn : &quot;[NULL]&quot;);</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-        array[i] =3D h;</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-    }</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    msg(=
M_INFO | M_NOPREFIX, &quot;************* 2&quot;);</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-    for (i =3D (int)SIZE(array) / 16; i &lt; (=
int)SIZE(array) / 8; ++i)</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-    {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        msg(=
M_INFO, &quot;Attempt to release %d cn=3D%s&quot;, array[i], p-&gt;list[i]=
=2Ecommon_name);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-     =
   if (!ifconfig_pool_release(p, array[i]))</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-        {</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-            break;</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-        }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-     =
   msg(M_INFO, &quot;Succeeded&quot;);</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-    }</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    CLEAR(array);</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    msg(M_INFO | M_NOPREFIX, &quot;********=
******** 3&quot;);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
 for (i =3D 0; i &lt; (int)SIZE(array); ++i)</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-    {</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-        char *cn;</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-        ifconfig_pool_handle h;</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-        in_addr_t local, remote;</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-        char buf[256];</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-        snprintf(buf, sizeof(buf), &quot;common-na=
me-%d&quot;, i + 24);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
#ifdef DUP_CN</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        =
cn =3D NULL;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#else</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-        cn =3D buf;</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-#endif</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-        h =3D ifconfig_pool_acquire(p, &am=
p;local, &amp;remote, NULL, cn);</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-        if (h &lt; 0)</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-        {</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
           break;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    =
    }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        msg(M_IN=
FO | M_NOPREFIX, &quot;IFCONFIG_POOL TEST pass 3: l=3D%s r=3D%s cn=3D%s&quo=
t;,</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            print_=
in_addr_t(local, 0, &amp;gc), print_in_addr_t(remote, 0, &amp;gc), cn ? cn =
: &quot;[NULL]&quot;);</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-        array[i] =3D h;</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-    }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-    ifconfig_pool_free(p);</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-    gc_free(&amp;gc);</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-}</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-#endif /* ifdef IFCONFIG_POOL_TEST */</span><br><span>diff --git a/src=
/openvpn/pool=2Eh b/src/openvpn/pool=2Eh</span><br><span>index e2d3f82=2E=
=2Ee16bd8c 100644</span><br><span>--- a/src/openvpn/pool=2Eh</span><br><spa=
n>+++ b/src/openvpn/pool=2Eh</span><br><span>@@ -23,8 +23,6 @@</span><br><s=
pan> #ifndef POOL_H</span><br><span> #define POOL_H</span><br><span> </span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-/*#define IFCONFIG_POOL_TES=
T*/</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span> =
#include &quot;basic=2Eh&quot;</span><br><span> #include &quot;status=2Eh&q=
uot;</span><br><span> </span><br><span>@@ -96,9 +94,4 @@</span><br><span> <=
/span><br><span> void ifconfig_pool_write(struct ifconfig_pool_persist *per=
sist, const struct ifconfig_pool *pool);</span><br><span> </span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-#ifdef IFCONFIG_POOL_TEST</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-void ifconfig_pool_test(in_addr_t =
start, in_addr_t end);</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#endif</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-</span><br><span> #endif /* ifndef =
POOL_H */</span><br><span>diff --git a/tests/unit_tests/openvpn/Makefile=2E=
am b/tests/unit_tests/openvpn/Makefile=2Eam</span><br><span>index de498d2=
=2E=2E785c4b3 100644</span><br><span>--- a/tests/unit_tests/openvpn/Makefil=
e=2Eam</span><br><span>+++ b/tests/unit_tests/openvpn/Makefile=2Eam</span><=
br><span>@@ -17,6 +17,7 @@</span><br><span> 	options_parse_testdriver \</sp=
an><br><span> 	packet_id_testdriver \</span><br><span> 	pkt_testdriver \</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+	pool_testdriver \</sp=
an><br><span> 	provider_testdriver \</span><br><span> 	push_update_msg_test=
driver \</span><br><span> 	socket_testdriver \</span><br><span>@@ -442,6 +4=
43,24 @@</span><br><span> 	$(top_srcdir)/src/openvpn/list=2Ec \</span><br><=
span> 	$(top_srcdir)/src/openvpn/ssl_util=2Ec</span><br><span> </span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+pool_testdriver_CFLAGS  =3D \</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+	-I$(top_srcdir)/incl=
ude -I$(top_srcdir)/src/compat -I$(top_srcdir)/src/openvpn \</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+	@TEST_CFLAGS@</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+pool_testdriver_LDFLAGS =3D @TEST_LDFLA=
GS@ $(SOCKETS_LIBS)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
pool_testdriver_SOURCES =3D test_pool=2Ec \</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+	mock_msg=2Ec mock_msg=2Eh test_common=2Eh \</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+	mock_get_random=2Ec \</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+	$(top_srcdir)/src/comp=
at/compat-strlcpy=2Ec \</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+	$(top_srcdir)/src/openvpn/buffer=2Ec \</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+	$(top_srcdir)/src/openvpn/fdmisc=2Ec \</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+	$(top_srcdir)/src/openvpn/inte=
rval=2Ec \</span><br><span style=3D"color: hsl(120, 100%, 40%);">+	$(top_sr=
cdir)/src/openvpn/otime=2Ec \</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+	$(top_srcdir)/src/openvpn/platform=2Ec \</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+	$(top_srcdir)/src/openvpn/pool=2Ec \</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+	$(top_srcdir)/src/open=
vpn/socket_util=2Ec \</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+	$(top_srcdir)/src/openvpn/status=2Ec \</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+	$(top_srcdir)/src/openvpn/win32-util=2Ec</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> socket_testdr=
iver_CFLAGS  =3D \</span><br><span> 	-I$(top_srcdir)/include -I$(top_srcdir=
)/src/compat -I$(top_srcdir)/src/openvpn \</span><br><span> 	-DSOURCEDIR=3D=
\&quot;$(top_srcdir)\&quot; @TEST_CFLAGS@</span><br><span>diff --git a/test=
s/unit_tests/openvpn/test_pool=2Ec b/tests/unit_tests/openvpn/test_pool=2Ec=
</span><br><span>new file mode 100644</span><br><span>index 0000000=2E=2E9e=
c3560</span><br><span>--- /dev/null</span><br><span>+++ b/tests/unit_tests/=
openvpn/test_pool=2Ec</span><br><span>@@ -0,0 +1,1120 @@</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+/*</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+ *  OpenVPN -- An application to securely tunnel IP net=
works</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *            =
 over a single UDP port, with support for SSL/TLS-based</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+ *             session authentication a=
nd key exchange,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * =
            packet encryption, packet authentication, and</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+ *             packet compression=2E<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+ *  Copyright (C) 2026 OpenVPN Inc &l=
t;sales@openvpn=2Enet&gt;</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  This pr=
ogram is free software; you can redistribute it and/or modify</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+ *  it under the terms of the GNU=
 General Public License version 2</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+ *  as published by the Free Software Foundation=2E</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+ *  This program is distributed in the hope th=
at it will be useful,</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+ *  but WITHOUT ANY WARRANTY; without even the implied warranty of</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+ *  MERCHANTABILITY or FIT=
NESS FOR A PARTICULAR PURPOSE=2E  See the</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+ *  GNU General Public License for more details=2E</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+ *  You should have received a copy of =
the GNU General Public License along</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+ *  with this program; if not, see &lt;https://www=2Egnu=
=2Eorg/licenses/&gt;=2E</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+ */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+#ifdef HAVE_CONFIG_H</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;config=2Eh&quot=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+#include &quot;syshead=2Eh&quot;</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+#include &lt;stdio=2Eh&gt;</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+#include &lt;stdlib=2Eh&gt;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+#include &lt;stdarg=2Eh&gt;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+#include &lt;string=2Eh&gt;</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &lt;setjmp=2Eh&g=
t;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &lt;cmoc=
ka=2Eh&gt;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;pool=2Eh&quot=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;buf=
fer=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#inclu=
de &quot;otime=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+#include &quot;platform=2Eh&quot;</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+#include &quot;resolve=2Eh&quot;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+#include &quot;status=2Eh&quot;</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;env_set=2Eh&qu=
ot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+#include &quot;test_common=2Eh&quot=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;moc=
k_msg=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+/*</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+ * Stubs for the name resolution functio=
ns used by ifconfig_pool_read()=2E</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+ * The pool file only ever contains numeric addresses, so a =
simple</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * inet_pton(=
) based replacement is sufficient and avoids pulling in</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+ * resolve=2Ec with all its dependencie=
s=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+in_addr_t</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+getaddr(unsigned int flags, const char *h=
ostname, int resolve_retry_seconds, bool *succeeded,</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        struct signal_info *sig_info)</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    struct in_addr addr;</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    if (inet_pton(AF_INET, hostname,=
 &amp;addr) !=3D 1)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (su=
cceeded)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+            *succeede=
d =3D false;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
 }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        return 0;=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    if (succeeded)</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        *succeeded =3D true;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    return (flags &amp; GETADDR_HOST_ORDER) ? ntohl(a=
ddr=2Es_addr) : addr=2Es_addr;</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+bool</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+get_ipv6_addr(const char *hostname, struc=
t in6_addr *network, unsigned int *netbits,</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+              msglvl_t msglevel)</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    return inet_pton(AF_INET6, hostname, network) =3D=3D=
 1;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+/* used by socket_util=2Ec, but not by the code under=
 test */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+setenv_str(struct env_set =
*es, const char *name, const char *value)</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    assert_true(0);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+void</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+setenv_int(struct env_set *es, const char *name,=
 int value)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(0);</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+#define IP4(a, b, c, d) ((in_addr_t)(((a) &lt;&lt; 24) | ((b) &=
lt;&lt; 16) | ((c) &lt;&lt; 8) | (d)))</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
static struct in6_addr</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+ip6(const char *str)</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct in6=
_addr a;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_=
int_equal(inet_pton(AF_INET6, str, &amp;a), 1);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    return a;</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static void</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+assert_ip6_equal(const =
struct in6_addr a, const char *expected)</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    struct in6_addr e =3D ip6(expected);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    if (memcmp(&amp;a, &amp;e, sizeof(a)) !=3D 0)</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        char buf[INET6_ADDRSTRLEN];=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        inet_ntop(A=
F_INET6, &amp;a, buf, sizeof(buf));</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+        fail_msg(&quot;IPv6 address mismatch: got %s, expec=
ted %s&quot;, buf, expected);</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+static const struct in6_addr no_ipv6 =3D =
IN6ADDR_ANY_INIT;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+static struct ifconfi=
g_pool *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+pool_v4(enu=
m pool_type type, in_addr_t start, in_addr_t end, bool duplicate_cn)</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    return ifconfig_pool_init(true, type, st=
art, end, duplicate_cn, false, no_ipv6, 0);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static struct=
 ifconfig_pool *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+poo=
l_v6(const char *base, int netbits)</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  return ifconfig_pool_init(false, IFCONFIG_POOL_INDIV, 0, 0, false, true, =
ip6(base), netbits);</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+/* ---------------------------------=
------------------------------------- */</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+/* ifconfig_pool_verify_range                         =
                    */</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+/* ---------------------------------------------------------------------=
- */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+test_verify_range(void **state)</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    const in_addr_t start =3D IP4(10, 1, 0, 0);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    assert_true(ifconfig_pool_verify_r=
ange(M_WARN, start, start));</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    assert_true(ifconfig_pool_verify_range(M_WARN, start, start + =
100));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_tr=
ue(ifconfig_pool_verify_range(M_WARN, start, start + IFCONFIG_POOL_MAX - 1)=
);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    assert_false(ifconfig_pool_verif=
y_range(M_WARN, start, start + IFCONFIG_POOL_MAX));</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_non_null(strstr(mock_msg_buf, =
&quot;too large&quot;));</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* start &=
gt; end, this also triggers the &quot;too large&quot; check since</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+     * end - start wraps arou=
nd */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_fal=
se(ifconfig_pool_verify_range(M_WARN, start + 1, start));</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+/* ---------------------------------------------------------------------- =
*/</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* ifconfig_pool_=
init                                                     */</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+/* --------------------------------=
-------------------------------------- */</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+static void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_=
init_30net(void **state)</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* the cl=
assic example: 10=2E1=2E0=2E4 - 10=2E1=2E0=2E255 */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    struct ifconfig_pool *p =3D pool_v4(I=
FCONFIG_POOL_30NET, IP4(10, 1, 0, 4), IP4(10, 1, 0, 255),</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+                                     =
 false);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_=
true(p-&gt;ipv4=2Eenabled);</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    assert_false(p-&gt;ipv6=2Eenabled);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    assert_int_equal(p-&gt;ipv4=2Etype, IFCONFI=
G_POOL_30NET);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    a=
ssert_int_equal(p-&gt;ipv4=2Ebase, IP4(10, 1, 0, 4));</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(p-&gt;size, 63);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_false(p-&gt;=
duplicate_cn);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    i=
fconfig_pool_free(p);</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* start and =
end not aligned to /30 boundaries */</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    p =3D pool_v4(IFCONFIG_POOL_30NET, IP4(10, 1, 0, 6), I=
P4(10, 1, 0, 13), true);</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    assert_int_equal(p-&gt;ipv4=2Ebase, IP4(10, 1, 0, 4));</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    /* 10=2E1=2E0=2E4/30, =2E8/=
30, =2E12/30 */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
assert_int_equal(p-&gt;size, 3);</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    assert_true(p-&gt;duplicate_cn);</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    ifconfig_pool_free(p);</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    /* smallest possible pool: two /30 */</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    p =3D pool_v4(IFCONFIG_POOL_30N=
ET, IP4(10, 1, 0, 0), IP4(10, 1, 0, 7), false);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    assert_int_equal(p-&gt;size, 2);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    ifconfig_pool_free(p);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+static void</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+test_init_indiv(void **state)</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   struct ifconfig_pool *p =3D pool_v4(IFCONFIG_POOL_INDIV, IP4(10, 1, 0, 6=
), IP4(10, 1, 0, 13),</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+                                      false);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    assert_int_equal(p-&gt;ipv4=2Etype, IFCONFI=
G_POOL_INDIV);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    a=
ssert_int_equal(p-&gt;ipv4=2Ebase, IP4(10, 1, 0, 6));</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(p-&gt;size, 8);</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    ifconfig_pool_free(p=
);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    /* maximum size */</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    p =3D pool_v4(IFCONFIG_POOL_I=
NDIV, IP4(10, 1, 0, 0), IP4(10, 1, 0, 0) + IFCONFIG_POOL_MAX - 1,</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+                false);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(p-&g=
t;size, IFCONFIG_POOL_MAX);</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    ifconfig_pool_free(p);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+static void</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+test_init_invalid_range(void *=
*state)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    /* start &gt; end */</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    expect_assert_failure=
(pool_v4(IFCONFIG_POOL_INDIV, IP4(10, 1, 0, 10), IP4(10, 1, 0, 1), false));=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* too large */=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    expect_assert_f=
ailure(pool_v4(IFCONFIG_POOL_INDIV, IP4(10, 1, 0, 0),</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                                  IP4(10,=
 1, 0, 0) + IFCONFIG_POOL_MAX, false));</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static void</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+test_init_ipv6(void **sta=
te)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    /* base with host part zero ge=
ts incremented to avoid ::0 */</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    struct ifconfig_pool *p =3D pool_v6(&quot;2001:db8::&quot;, =
64);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_fals=
e(p-&gt;ipv4=2Eenabled);</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    assert_true(p-&gt;ipv6=2Eenabled);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    assert_ip6_equal(p-&gt;ipv6=2Ebase, &quot;2001:=
db8::1&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    a=
ssert_int_equal(p-&gt;size, IFCONFIG_POOL_MAX);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    ifconfig_pool_free(p);</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    /* base not at the start of the subnet is used as-is */=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    p =3D pool_v6(&=
quot;2001:db8::1000&quot;, 64);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    assert_ip6_equal(p-&gt;ipv6=2Ebase, &quot;2001:db8::1000&qu=
ot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int=
_equal(p-&gt;size, IFCONFIG_POOL_MAX);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    ifconfig_pool_free(p);</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    /* small networks: size is limited by the end of the network */<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    p =3D pool_v6(&q=
uot;2001:db8::&quot;, 124);</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    assert_ip6_equal(p-&gt;ipv6=2Ebase, &quot;2001:db8::1&quot;);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(=
p-&gt;size, 15);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 ifconfig_pool_free(p);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    p =3D pool_=
v6(&quot;2001:db8::8&quot;, 124);</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    assert_ip6_equal(p-&gt;ipv6=2Ebase, &quot;2001:db8::8&quo=
t;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_=
equal(p-&gt;size, 8);</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    ifconfig_pool_free(p);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* net=
work bits inside the last 32 bits must be ignored when computing</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+     * the offset into the net=
work=2E 2001:db8::1:0/112 has host part 0 */</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    p =3D pool_v6(&quot;2001:db8::1:0&quot;, 112);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_ip6_equa=
l(p-&gt;ipv6=2Ebase, &quot;2001:db8::1:1&quot;);</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    assert_int_equal(p-&gt;size, 65535);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    ifconfig_pool_free(p)=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    p =3D pool_v6(&quot;2001:db8::fff=
f:fff0&quot;, 124);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    assert_ip6_equal(p-&gt;ipv6=2Ebase, &quot;2001:db8::ffff:fff1&quot;);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(=
p-&gt;size, 15);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 ifconfig_pool_free(p);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* netbits =
&lt; 112: always the maximum size */</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    p =3D pool_v6(&quot;2001:db8::ffff:fff0&quot;, 96);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_ip6_equal(p=
-&gt;ipv6=2Ebase, &quot;2001:db8::ffff:fff0&quot;);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(p-&gt;size, IFCONFIG=
_POOL_MAX);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ifco=
nfig_pool_free(p);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* smallest poss=
ible pool */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    p =
=3D pool_v6(&quot;2001:db8::&quot;, 126);</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    assert_int_equal(p-&gt;size, 3);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    ifconfig_pool_free(p);</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    p =3D pool_v6(&quot;2001:=
db8::1&quot;, 126);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    assert_ip6_equal(p-&gt;ipv6=2Ebase, &quot;2001:db8::1&quot;);</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(p-&gt;si=
ze, 3);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ifconfig=
_pool_free(p);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+test_init_dual_stack(void **state)</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    /* the pool size notice is M_INFO */</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    mock_set_debug_level(1);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    /* IPv4 pool smaller: IPv4 pool size =
wins */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct i=
fconfig_pool *p =3D</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
        ifconfig_pool_init(true, IFCONFIG_POOL_30NET, IP4(10, 1, 0, 4), IP4=
(10, 1, 0, 255), false,</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+                           true, ip6(&quot;2001:db8::&quot;), 64);</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(p-&gt;ip=
v4=2Eenabled);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    a=
ssert_true(p-&gt;ipv6=2Eenabled);</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    assert_int_equal(p-&gt;size, 63);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_non_null(strstr(mock_msg_buf, =
&quot;IPv4 pool size limits&quot;));</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    ifconfig_pool_free(p);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    /* IPv6 pool smaller: IPv6 pool size wins, warning is printed */</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    p =3D ifconfig_po=
ol_init(true, IFCONFIG_POOL_INDIV, IP4(10, 1, 0, 1), IP4(10, 1, 0, 100), fa=
lse,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+               =
            true, ip6(&quot;2001:db8::&quot;), 124);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(p-&gt;size, 15);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_non_null(str=
str(mock_msg_buf, &quot;IPv6 pool size limits&quot;));</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    ifconfig_pool_free(p);</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    /* equal size: no message about the pool size */=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    CLEAR(mock_msg_=
buf);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    p =3D ifco=
nfig_pool_init(true, IFCONFIG_POOL_INDIV, IP4(10, 1, 0, 1), IP4(10, 1, 0, 1=
5), false,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         =
                  true, ip6(&quot;2001:db8::&quot;), 124);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(p-&gt;size, 15)=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_null(st=
rstr(mock_msg_buf, &quot;pool size limits&quot;));</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    ifconfig_pool_free(p);</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    mock_set_debug_level(0);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static vo=
id</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_free_null(vo=
id **state)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    ifconfig_pool_free(NUL=
L);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+/* --------------------------------------------------=
-------------------- */</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+/* ifconfig_pool_acquire / ifconfig_pool_release                       =
   */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* -----------=
----------------------------------------------------------- */</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+static void</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+test_acquire_30net(void **state)</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    struct ifconfig_pool *p =3D pool_v4(IFCONFIG_POOL_30NET, IP4=
(10, 1, 0, 4), IP4(10, 1, 0, 255),</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+                                      true);</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(p-&gt;size, 63=
);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    for (int i =3D 0; i &lt; p-&gt;s=
ize; i++)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+        in_addr_t local =
=3D 0, remote =3D 0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        ifconfig_pool_handle h =3D ifconfig_pool_acquire(p, &amp;local, &a=
mp;remote, NULL, NULL);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        assert_int_equal(h, i);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+        assert_true(p-&gt;list[h]=2Ein_use);</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+        assert_null(p-&gt;list[h]=
=2Ecommon_name);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     in_addr_t b =3D IP4(10, 1, 0, 4) + 4 * (in_addr_t)i;</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        assert_int_equal(local, b + 1=
);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        assert_in=
t_equal(remote, b + 2);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    /* pool exhausted */</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    in_addr_t local =3D =
0x12345678, remote =3D 0x12345678;</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    assert_int_equal(ifconfig_pool_acquire(p, &amp;local, &a=
mp;remote, NULL, NULL), -1);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    /* output is not touched */</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    assert_int_equal(local, 0x12345678);</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(remote, 0x12=
345678);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    ifconfig_pool_free(p);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+static void</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+test_acquire_indiv(void **state)</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    struct ifconfig_pool *p =3D pool_v4(IFCONFIG_POOL_INDIV, IP4(10, 1, 0=
, 10), IP4(10, 1, 0, 19),</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+                                      true);</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    assert_int_equal(p-&gt;size, 10);</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    for (int i =3D 0; i &lt; p-&gt;size; i++)=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        in_addr_t local =3D 0xfff=
fffff, remote =3D 0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        ifconfig_pool_handle h =3D ifconfig_pool_acquire(p, &amp;local, &a=
mp;remote, NULL, NULL);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        assert_int_equal(h, i);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+        assert_true(p-&gt;list[h]=2Ein_use);</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+        assert_null(p-&gt;list[h]=
=2Ecommon_name);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     assert_int_equal(local, 0);</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+        assert_int_equal(remote, IP4(10, 1, 0, 10) + (in_addr_=
t)i);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    /* pool exhausted */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    in_addr_t local =3D 0x12345678, remot=
e =3D 0x12345678;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  assert_int_equal(ifconfig_pool_acquire(p, &amp;local, &amp;remote, NULL, =
NULL), -1);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* o=
utput is not touched */</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    assert_int_equal(local, 0x12345678);</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    assert_int_equal(remote, 0x12345678);</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    ifconfig_pool_free(p);</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+st=
atic void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_acqui=
re_null_outputs(void **state)</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    stru=
ct ifconfig_pool *p =3D</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        ifconfig_pool_init(true, IFCONFIG_POOL_INDIV, IP4(10, 1, 0, 10)=
, IP4(10, 1, 0, 19), false,</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+                           true, ip6(&quot;2001:db8::&quot;), 64);<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    /* local without remote: IPv4 outpu=
t is skipped */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
in_addr_t local =3D 0x12345678;</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    ifconfig_pool_handle h =3D ifconfig_pool_acquire(p, &amp;lo=
cal, NULL, NULL, &quot;cn1&quot;);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    assert_int_equal(h, 0);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    assert_true(p-&gt;list[h]=2Ein_use);</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    assert_string_equal(p-&gt;l=
ist[h]=2Ecommon_name, &quot;cn1&quot;);</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    assert_int_equal(local, 0x12345678);</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    /* nothing requested at all still allocates a slo=
t */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    h =3D ifcon=
fig_pool_acquire(p, NULL, NULL, NULL, &quot;cn2&quot;);</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(h, 1);</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(p-&gt;list[h]=
=2Ein_use);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    asse=
rt_string_equal(p-&gt;list[h]=2Ecommon_name, &quot;cn2&quot;);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    ifconfig_pool_free(p);</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static=
 void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_acquire_i=
pv6(void **state)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct ifconfig_=
pool *p =3D pool_v6(&quot;2001:db8::fffe&quot;, 64);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    in_addr_t local =3D 0x12345678, remote =3D 0x12345678;</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct in6_addr r=
6;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    ifconfig_pool_handle h =3D ifcon=
fig_pool_acquire(p, &amp;local, &amp;remote, &amp;r6, NULL);</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(h, 0);</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(p-&gt;list=
[h]=2Ein_use);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    a=
ssert_null(p-&gt;list[h]=2Ecommon_name);</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    assert_ip6_equal(r6, &quot;2001:db8::fffe&quot;);<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* no IPv4 pool:=
 IPv4 output untouched */</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    assert_int_equal(local, 0x12345678);</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    assert_int_equal(remote, 0x12345678);</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    h =3D ifconfig_pool_acquire(p, NULL, NULL=
, &amp;r6, NULL);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  assert_int_equal(h, 1);</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    assert_true(p-&gt;list[h]=2Ein_use);</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    assert_null(p-&gt;list[h]=2Ecommon_name);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_ip6_equal(r=
6, &quot;2001:db8::ffff&quot;);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* =
carries over into the next 16 bit group */</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    h =3D ifconfig_pool_acquire(p, NULL, NULL, &amp;=
r6, NULL);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    asser=
t_int_equal(h, 2);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   assert_true(p-&gt;list[h]=2Ein_use);</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    assert_null(p-&gt;list[h]=2Ecommon_name);</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    assert_ip6_equal(r6, &quo=
t;2001:db8::1:0&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ifconfig_po=
ol_free(p);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+static void</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+test_acquire_dual_stack(void **state)</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    struct ifconfig_pool *p =3D</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        ifconfig_pool_init(true, IFCONFIG=
_POOL_30NET, IP4(10, 8, 0, 4), IP4(10, 8, 0, 255), false,</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+                           true, ip6(=
&quot;2001:db8::&quot;), 64);</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    for (=
int i =3D 0; i &lt; 5; i++)</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  char cn[32];</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   snprintf(cn, sizeof(cn), &quot;client%d&quot;, i);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        in_addr_t local, remote;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        struct in6_addr r6;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        ifconfig_poo=
l_handle h =3D ifconfig_pool_acquire(p, &amp;local, &amp;remote, &amp;r6, c=
n);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        assert_i=
nt_equal(h, i);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
    assert_true(p-&gt;list[h]=2Ein_use);</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+        /* the pool keeps its own copy of the common n=
ame */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        asser=
t_string_equal(p-&gt;list[h]=2Ecommon_name, cn);</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        assert_ptr_not_equal(p-&gt;list[h]=2Ec=
ommon_name, cn);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     assert_int_equal(local, IP4(10, 8, 0, 5) + 4 * (in_addr_t)i);</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        assert_int_equal(rem=
ote, IP4(10, 8, 0, 6) + 4 * (in_addr_t)i);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        char expected6[64];</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        snprintf(expected6, sizeof(expected6), &quot;2001:db8::=
%x&quot;, i + 1);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      assert_ip6_equal(r6, expected6);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ifconfig_p=
ool_free(p);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+static void</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+test_release_invalid(void **state)</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    struct ifconfig_pool *p =3D pool_v4(IFCONFIG_POOL_I=
NDIV, IP4(10, 1, 0, 1), IP4(10, 1, 0, 4),</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+                                      false);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    assert_false(ifconfig_pool_release(NULL, 0=
, true));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert=
_false(ifconfig_pool_release(p, -1, true));</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    assert_false(ifconfig_pool_release(p, p-&gt;siz=
e, true));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    asser=
t_false(ifconfig_pool_release(p, p-&gt;size + 1000, false));</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    /* releasing a slot that is not in use is harmles=
s */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_true=
(ifconfig_pool_release(p, 0, true));</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    assert_false(p-&gt;list[0]=2Ein_use);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    ifconfig_pool_free(p);</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/*</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+ * Fill a pool of 8 slots w=
ith clients c0=2E=2Ec7, then release slot 5 at time 100</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+ * and slot 2 at time 200=2E Slot 5 is =
now both the slot released earliest and</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+ * the slot previously held by &quot;c5&quot;, so witho=
ut duplicate_cn both selection</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+ * rules pick slot 5 for &quot;c5&quot;=2E With duplicate_cn the=
 first free slot (2) is</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+ * taken regardless of release time and common name=2E</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+static void</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+check_release_order(bool duplicate_cn)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    struct ifconfig_pool *p =3D pool_v4(IFCONFIG_POOL_INDIV=
, IP4(10, 1, 0, 1), IP4(10, 1, 0, 8),</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+                                      duplicate_cn);</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    for (int i =3D 0; i &lt; 8; i++)</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        char cn[32];</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        snprintf(cn, sizeof(cn), &quo=
t;c%d&quot;, i);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     assert_int_equal(ifconfig_pool_acquire(p, NULL, NULL, NULL, cn), i);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(ifconfig_pool_=
acquire(p, NULL, NULL, NULL, &quot;other&quot;), -1);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    now =3D 100;</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    assert_true(ifconfig_pool_release(p, 5, false));</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    now =3D 200;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    assert_true(ifconfig_pool_rel=
ease(p, 2, false));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    assert_false(p-&gt;list[2]=2Ein_use);</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    assert_false(p-&gt;list[5]=2Ein_use);</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    const int first =3D duplicate_cn ? 2 : 5;</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    const int second =3D=
 duplicate_cn ? 5 : 2;</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_e=
qual(ifconfig_pool_acquire(p, NULL, NULL, NULL, &quot;c5&quot;), first);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_string_equa=
l(p-&gt;list[first]=2Ecommon_name, &quot;c5&quot;);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(ifconfig_pool_acquir=
e(p, NULL, NULL, NULL, &quot;other&quot;), second);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_string_equal(p-&gt;list[second=
]=2Ecommon_name, &quot;other&quot;);</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    assert_int_equal(ifconfig_pool_acquire(p, NULL, NULL, =
NULL, NULL), -1);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ifconfig_pool_fre=
e(p);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+static void</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+test_release_duplicate_cn(void **state)</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    /* in duplicate_cn mode, the first free slot is alway=
s taken */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    check=
_release_order(true);</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    /* without it, the same scenario returns the client&#39;s old slot */=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    check_release_o=
rder(false);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    /* in duplicate_cn mod=
e, one common name can hold every slot */</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    struct ifconfig_pool *p =3D pool_v4(IFCONFIG_POOL=
_INDIV, IP4(10, 1, 0, 1), IP4(10, 1, 0, 8),</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+                                      true);</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    for (int i =3D 0; i &l=
t; 8; i++)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        assert_int_equa=
l(ifconfig_pool_acquire(p, NULL, NULL, NULL, &quot;same&quot;), i);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        assert_true(p-&gt;l=
ist[i]=2Ein_use);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      assert_string_equal(p-&gt;list[i]=2Ecommon_name, &quot;same&quot;);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(ifconfig_pool_=
acquire(p, NULL, NULL, NULL, &quot;same&quot;), -1);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    ifconfig_pool_free(p);</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+static void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test=
_release_soft_sticky(void **state)</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 struct ifconfig_pool *p =3D pool_v4(IFCONFIG_POOL_30NET, IP4(10, 1, 0, 0),=
 IP4(10, 1, 0, 31),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
                                      false);</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    assert_int_equal(p-&gt;size, 8);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    now =3D 1000;</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    assert_int_equal(ifconfig_pool_acquire(p, NULL, N=
ULL, NULL, &quot;alice&quot;), 0);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    assert_int_equal(ifconfig_pool_acquire(p, NULL, NULL, NU=
LL, &quot;bob&quot;), 1);</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    assert_int_equal(ifconfig_pool_acquire(p, NULL, NULL, NULL, &quot=
;carol&quot;), 2);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* soft release =
keeps the common name and records the release time */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_true(ifconfig_pool_release(p, =
1, false));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    asse=
rt_false(p-&gt;list[1]=2Ein_use);</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    assert_string_equal(p-&gt;list[1]=2Ecommon_name, &quot;bo=
b&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert=
_int_equal(p-&gt;list[1]=2Elast_release, 1000);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    /* a different client prefers never used slots over released o=
nes */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_in=
t_equal(ifconfig_pool_acquire(p, NULL, NULL, NULL, &quot;dave&quot;), 3);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    /* the returning client gets its old=
 address back */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 in_addr_t local, remote;</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    assert_int_equal(ifconfig_pool_acquire(p, &amp;local, &amp;remote=
, NULL, &quot;bob&quot;), 1);</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    assert_int_equal(local, IP4(10, 1, 0, 5));</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(remote, IP4(10, 1=
, 0, 6));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert=
_true(p-&gt;list[1]=2Ein_use);</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    assert_string_equal(p-&gt;list[1]=2Ecommon_name, &quot;bob&q=
uot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_in=
t_equal(p-&gt;list[1]=2Elast_release, 0);</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    /* a client without a common name never matches a previous allocatio=
n */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_true=
(ifconfig_pool_release(p, 2, false));</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    assert_int_equal(ifconfig_pool_acquire(p, NULL, NULL,=
 NULL, NULL), 4);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ifconfig_pool_fre=
e(p);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+static void</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+test_release_hard(void **state)</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    struct ifconfig_pool *p =3D pool_v4(IFCONFIG_POOL_INDIV, IP4(=
10, 1, 0, 1), IP4(10, 1, 0, 4),</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+                                      false);</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    now =3D 2000;</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    assert_int_equal(ifconfig_pool_acquire(p, NULL, NULL, =
NULL, &quot;placeholder&quot;), 0);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    assert_int_equal(ifconfig_pool_acquire(p, NULL, NULL, N=
ULL, &quot;alice&quot;), 1);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    assert_int_equal(ifconfig_pool_acquire(p, NULL, NULL, NULL, &q=
uot;bob&quot;), 2);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    assert_int_equal(ifconfig_pool_acquire(p, NULL, NULL, NULL, &quot;carol=
&quot;), 3);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    /* hard release forget=
s the client */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
assert_true(ifconfig_pool_release(p, 1, true));</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    assert_false(p-&gt;list[1]=2Ein_use);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_null(p-&gt;lis=
t[1]=2Ecommon_name);</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    assert_int_equal(p-&gt;list[1]=2Elast_release, 0);</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    /* free slot 0 with release time 0 as well, so it ties=
 with alice&#39;s old</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+     * slot and wins by its lower index */</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    assert_true(ifconfig_pool_release(p, 0, true))=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    /* soft release keeps the name */=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(ifc=
onfig_pool_release(p, 2, false));</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    assert_string_equal(p-&gt;list[2]=2Ecommon_name, &quot;bo=
b&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    /* &quot;alice&quot; is n=
ot remembered anymore: she gets the first of the slots</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+     * released earliest (0), not her ol=
d slot (1) */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    as=
sert_int_equal(ifconfig_pool_acquire(p, NULL, NULL, NULL, &quot;alice&quot;=
), 0);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* &quot;=
bob&quot; is still remembered and gets his old slot, even though slot 1</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+     * was released ear=
lier */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_i=
nt_equal(ifconfig_pool_acquire(p, NULL, NULL, NULL, &quot;bob&quot;), 2);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* alice&#39;s ol=
d slot is free for anyone */</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    assert_int_equal(ifconfig_pool_acquire(p, NULL, NULL, NULL, &q=
uot;dave&quot;), 1);</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    assert_int_equal(ifconfig_pool_acquire(p, NULL, NULL, NULL, &quot;erin=
&quot;), -1);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    ifconfig_pool_free(p)=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+static void</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+test_release_lru(void **state)</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    struct ifconfig_pool *p =3D pool_v4(IFCONFIG_POOL_INDIV, IP4(10, 1=
, 0, 1), IP4(10, 1, 0, 4),</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+                                      false);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    for (int i =3D 0; i &lt; 4; i++)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        char cn[32];</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+        snprintf(cn, sizeof(cn), &quot;c%d&quot;, i);<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        assert_int_e=
qual(ifconfig_pool_acquire(p, NULL, NULL, NULL, cn), i);</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    /* release in non-sequential order at increasing times */</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    now =3D 100;</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    ifconfig_pool_release(p, 2, =
false);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    now =3D =
200;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ifconfig_po=
ol_release(p, 0, false);</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    now =3D 300;</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    ifconfig_pool_release(p, 3, false);</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    /* new clients take over the slot released earliest */</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(ifconfig_poo=
l_acquire(p, NULL, NULL, NULL, &quot;n1&quot;), 2);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_string_equal(p-&gt;list[2]=2Ec=
ommon_name, &quot;n1&quot;);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    /* &quot;c3&quot; still gets its old slot, even though slot 0 =
was released earlier */</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    assert_int_equal(ifconfig_pool_acquire(p, NULL, NULL, NULL, &quot;c=
3&quot;), 3);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /*=
 the next new client gets the remaining slot */</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    assert_int_equal(ifconfig_pool_acquire(p, N=
ULL, NULL, NULL, &quot;n2&quot;), 0);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    assert_string_equal(p-&gt;list[0]=2Ecommon_name, &quo=
t;n2&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ass=
ert_int_equal(ifconfig_pool_acquire(p, NULL, NULL, NULL, &quot;n3&quot;), -=
1);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    ifconfig_pool_free(p);</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+static void</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+test_exhaust_and_refill(void **state)</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    /* the test that used to live in ifconfig_pool_test() */</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    struct ifconfig_pool *p =3D =
pool_v4(IFCONFIG_POOL_30NET, IP4(10, 1, 0, 4), IP4(10, 1, 0, 255),</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+                            =
          true);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 ifconfig_pool_handle array[256];</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    int count =3D 0;</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    /* range of handles released and reacquired, end is excl=
usive */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const i=
nt first_released =3D 256 / 16;</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    const int end_released =3D 256 / 8;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    for (int i =3D 0; i &lt; 256; ++i)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        array[i] =3D ifconfig_pool_acquire(p, NULL, NUL=
L, NULL, NULL);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
    if (array[i] &lt; 0)</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
       break;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        count++;=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(count, p-&gt=
;size);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    for (int i =3D first_releas=
ed; i &lt; end_released; ++i)</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
    assert_true(ifconfig_pool_release(p, array[i], false));</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    count =3D 0;</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    for (int i =3D 0; i &lt; 256; ++i)</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+        ifconfig_pool_handle h =3D ifconfig_pool_acquire(p, NULL, =
NULL, NULL, NULL);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       if (h &lt; 0)</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         =
   break;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        assert_int_e=
qual(h, first_released + i);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+        count++;</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    asse=
rt_int_equal(count, end_released - first_released);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    ifconfig_pool_free(p);</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* ------------=
---------------------------------------------------------- */</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+/* persistence: ifconfig_pool_rea=
d / ifconfig_pool_write                  */</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+/* ------------------------------------------------=
---------------------- */</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+struct persis=
t_state</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    struct gc_arena gc;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    const char *filename;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+};</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+static int</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+persist_setup(void **state)</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    struct persist_state *s =3D calloc(1, sizeof(*s));</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    assert_non_null(s);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    s-&gt;gc =3D gc_new();</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    s-&gt;filename =3D platfo=
rm_create_temp_file(platform_get_tmp_dir(), &quot;pool&quot;, &amp;s-&gt;gc=
);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_non_nu=
ll(s-&gt;filename);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    *state =3D s;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  return 0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+static int</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+persist_teardown(void **state)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    struct persist_state *s =3D *state;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    platform_unlink(s-&gt;filename);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    gc_free(&amp;s-&gt=
;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    free(s);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return 0;</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+static void</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+write_file(const char *filename, const char *content)</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    FILE *f =3D fopen(filename, &quot;wb&quot;);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_non_null(f);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(fw=
rite(content, 1, strlen(content), f), strlen(content));</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(fclose(f), 0);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+static char *</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+read_file(const char *filename)</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    FILE *f =3D fopen(filename, &quot;rb&quot;);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_non_null(f);</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    static char buf[4096];</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    size_t len =3D fread(buf, =
1, sizeof(buf) - 1, f);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    buf[len] =3D &#39;\0&#39;;</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    fclose(f);</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    return buf;</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+read_pool_file(struct ifconfig_pool *p,=
 const char *filename, int refresh_freq)</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    struct ifconfig_pool_persist *persist =3D ifconfig_pool_persist_init=
(filename, refresh_freq);</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    assert_non_null(persist);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    assert_non_null(persist-&gt;file);</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(persist-&gt;fixed, =
refresh_freq &lt;=3D 0);</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    ifconfig_pool_read(persist, p);</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    ifconfig_pool_persist_close(persist);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+static void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+te=
st_persist_read_v4(void **state)</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    s=
truct persist_state *s =3D *state;</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    write_file(s-&gt;filename, &quot;# a comment\n&quot;</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+                       =
     &quot;; another comment\n&quot;</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+                            &quot;\n&quot;</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+                            &quot;a=
lice,10=2E8=2E0=2E8,\n&quot;</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+                            &quot;bob,10=2E8=2E0=2E12\r\n&quot;</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+                      =
      &quot;carol,10=2E8=2E0=2E17,\n&quot;            /* not a /30 base: ro=
unded down */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
                      &quot;dave,10=2E9=2E0=2E4,\n&quot;              /* ou=
t of range */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
                      &quot;erin,not-an-ip,\n&quot;             /* invalid =
*/</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                 =
           &quot;frank\n&quot;                       /* missing IP */</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+                         =
   &quot;gina,,\n&quot;                      /* empty IP */</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+                            &quot;h=
arry,10=2E8=2E0=2E36,2001:db8::1\n&quot; /* IPv6 ignored, no v6 pool */</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+                       =
     &quot;ivan,10=2E8=2E0=2E252,\n&quot;            /* last /30 of the poo=
l */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+               =
             &quot;judy,10=2E8=2E1=2E0,\n&quot;              /* first /30 a=
fter the pool */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 );</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    struct ifconfig_pool *p =3D poo=
l_v4(IFCONFIG_POOL_30NET, IP4(10, 8, 0, 4), IP4(10, 8, 0, 255),</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+                               =
       false);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    r=
ead_pool_file(p, s-&gt;filename, 600);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    for (int i =3D 0; i &lt; p-&gt;size; i++)</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        assert_false(p-&gt;list[i]=2Ein_use);</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        assert_false(p-&gt;list[i]=2E=
fixed);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_null(p-&gt;list=
[0]=2Ecommon_name);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    assert_string_equal(p-&gt;list[1]=2Ecommon_name, &quot;alice&quot;);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_string_equa=
l(p-&gt;list[2]=2Ecommon_name, &quot;bob&quot;);</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    assert_string_equal(p-&gt;list[3]=2Ecommon=
_name, &quot;carol&quot;);</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    assert_null(p-&gt;list[4]=2Ecommon_name);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_null(p-&gt;list[5]=2Ecommon_na=
me);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_null=
(p-&gt;list[6]=2Ecommon_name);</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    assert_null(p-&gt;list[7]=2Ecommon_name);</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    assert_string_equal(p-&gt;list[8]=
=2Ecommon_name, &quot;harry&quot;);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    for (int i =3D 9; i &lt; 62; i++)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        assert_null(p-&gt;list[i]=2Ecommon_name);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    /* the handle is the offset in /30 =
units, so addresses beyond the first</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+     * pool-&gt;size addresses must still be found */</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(p-&=
gt;size, 63);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    as=
sert_non_null(p-&gt;list[62]=2Ecommon_name);</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    assert_string_equal(p-&gt;list[62]=2Ecommon_na=
me, &quot;ivan&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* clients g=
et their persisted addresses */</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    in_addr_t local, remote;</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    assert_int_equal(ifconfig_pool_acquire(p, &amp;loc=
al, &amp;remote, NULL, &quot;bob&quot;), 2);</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    assert_int_equal(remote, IP4(10, 8, 0, 14));</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(=
ifconfig_pool_acquire(p, NULL, NULL, NULL, &quot;harry&quot;), 8);</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(ifconfi=
g_pool_acquire(p, &amp;local, &amp;remote, NULL, &quot;ivan&quot;), 62);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(r=
emote, IP4(10, 8, 0, 254));</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* a ne=
w client gets a slot not used by a persisted client */</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(ifconfig_pool_acqui=
re(p, NULL, NULL, NULL, &quot;dave&quot;), 0);</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    assert_int_equal(ifconfig_pool_acquire(p, NU=
LL, NULL, NULL, &quot;erin&quot;), 4);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    ifconfig_pool_free(p);</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+test_persist_read_indiv(void **state)<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    struct persist_state *s =3D *state=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    write_file(s-&=
gt;filename, &quot;alice,10=2E8=2E0=2E100,\n&quot;</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+                            &quot;bob,10=2E8=
=2E0=2E99,\n&quot;   /* before the start */</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+                            &quot;carol,10=2E8=2E0=
=2E109\n&quot; /* last address */</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+                            &quot;dave,10=2E8=2E0=2E110\n&quo=
t;  /* after the end */</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    );</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    struct ifconfig_pool *p =
=3D pool_v4(IFCONFIG_POOL_INDIV, IP4(10, 8, 0, 100),</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                                      IP4=
(10, 8, 0, 109), false);</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    read_pool_file(p, s-&gt;filename, 600);</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    assert_string_equal(p-&gt;list[0]=2Ecommon_name, &quot;alice&=
quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_s=
tring_equal(p-&gt;list[9]=2Ecommon_name, &quot;carol&quot;);</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    for (int i =3D 1; i &lt; 9; i+=
+)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+        assert_null(p-&gt;list[=
i]=2Ecommon_name);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    ifconfig_pool_free(p);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+static void</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+test_persist_read_v6(void **state)</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    struct persist_state *s =3D *state;</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    write_file(s-&gt;filename, &quot;alice,,2001:db8::1=
\n&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+           =
                 &quot;bob,,2001:db8::3\n&quot;</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+                            &quot;carol,,2001:d=
b8:1::4\n&quot; /* different prefix */</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+                            &quot;dave,,2001:db8::\n&quo=
t;     /* before the base */</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+                            &quot;erin,,bogus\n&quot;          /* =
invalid */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         =
                   &quot;frank,,2001:db8::10\n&quot;  /* after the end */</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+                     =
       &quot;gina,,2001:db8::f\n&quot;    /* last */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    );</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    struct ifconfig_pool *p =3D pool_v6(&quot;2001:db8::&quot;, 124);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(p-=
&gt;size, 15);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    r=
ead_pool_file(p, s-&gt;filename, 600);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    assert_string_equal(p-&gt;list[0]=2Ecommon_name, &quot;alice&quot;);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_string_equa=
l(p-&gt;list[2]=2Ecommon_name, &quot;bob&quot;);</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    assert_string_equal(p-&gt;list[14]=2Ecommo=
n_name, &quot;gina&quot;);</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    int named =3D 0;</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    for (int i =3D 0; i &lt; p-&gt;size; i++)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        named +=3D p-&gt;list[i]=2Ecommon_name !=3D NUL=
L;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(named, 3);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    struct in6_addr r6;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(ifconfig_pool=
_acquire(p, NULL, NULL, &amp;r6, &quot;bob&quot;), 2);</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    assert_ip6_equal(r6, &quot;2001:db8:=
:3&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    ifconfig_pool_free(p);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+static void</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+test_persist_read_dual_stack(void **state)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    struct persist_state *s =3D *state;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    write_file(s-&gt;filename,</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+               &quot;alice,1=
0=2E8=2E0=2E4,2001:db8::1\n&quot; /* matching offsets */</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+               &quot;bob,10=2E8=2E0=2E=
8,2001:db8::5\n&quot;   /* mismatch: IPv4 wins */</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+               &quot;carol,10=2E9=2E0=2E0,200=
1:db8::3\n&quot; /* IPv4 out of range: IPv6 used */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+               &quot;dave,bogus,2001:db8:=
:4\n&quot;     /* IPv4 invalid: IPv6 used */</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+               &quot;erin,,2001:db8::5\n&quot;    =
      /* IPv6 only */</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    );</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    struct ifconfig_pool *p =
=3D</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        ifconfig=
_pool_init(true, IFCONFIG_POOL_30NET, IP4(10, 8, 0, 4), IP4(10, 8, 0, 255),=
 false,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            =
               true, ip6(&quot;2001:db8::&quot;), 64);</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    read_pool_file(p, s-&gt;filename, 60=
0);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    assert_string_equal(p-&gt;list[=
0]=2Ecommon_name, &quot;alice&quot;);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    assert_string_equal(p-&gt;list[1]=2Ecommon_name, &quo=
t;bob&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    as=
sert_string_equal(p-&gt;list[2]=2Ecommon_name, &quot;carol&quot;);</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    assert_string_equal(p-&g=
t;list[3]=2Ecommon_name, &quot;dave&quot;);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    assert_string_equal(p-&gt;list[4]=2Ecommon_name=
, &quot;erin&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ifconfig_pool_=
free(p);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+static void</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+test_persist_read_duplicate_entries(void **state)</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    struct persist_state *s =3D *state;</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    write_file(s-&gt;fil=
ename, &quot;alice,10=2E8=2E0=2E1,\n&quot;</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+                            &quot;bob,10=2E8=2E0=2E1=
,\n&quot;); /* later entry overwrites earlier */</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    struct ifconfig_pool *p =3D pool_v4(IFCONFIG_POOL_INDIV, IP4(=
10, 8, 0, 1), IP4(10, 8, 0, 10),</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+                                      false);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    read_pool_file(p, s-&gt;filename=
, 600);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_s=
tring_equal(p-&gt;list[0]=2Ecommon_name, &quot;bob&quot;);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    ifconfig_pool_free(p);</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+static void</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+test_persist_read_fixed(void **state)</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    struct persist_state *s =3D *state;</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    write_file(s-&gt;filename, &quot;alice,10=2E8=2E0=
=2E1,\n&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
                      &quot;bob,10=2E8=2E0=2E3,\n&quot;);</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    struct ifconfig_pool *p =3D pool_v4(IFCONFIG_POOL_IN=
DIV, IP4(10, 8, 0, 1), IP4(10, 8, 0, 4),</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+                                      false);</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    /* refresh_freq 0: entri=
es are fixed */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
read_pool_file(p, s-&gt;filename, 0);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   assert_true(p-&gt;list[0]=2Efixed);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    assert_false(p-&gt;list[1]=2Efixed);</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    assert_true(p-&gt;list[2]=2Efix=
ed);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_fals=
e(p-&gt;list[3]=2Efixed);</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* other =
clients never get the fixed addresses */</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    assert_int_equal(ifconfig_pool_acquire(p, NULL, NU=
LL, NULL, &quot;x&quot;), 1);</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    assert_int_equal(ifconfig_pool_acquire(p, NULL, NULL, NULL, &=
quot;y&quot;), 3);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   assert_int_equal(ifconfig_pool_acquire(p, NULL, NULL, NULL, &quot;z&quot=
;), -1);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    /* but the owner does */</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(=
ifconfig_pool_acquire(p, NULL, NULL, NULL, &quot;bob&quot;), 2);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(ifconfig_=
pool_acquire(p, NULL, NULL, NULL, &quot;alice&quot;), 0);</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    ifconfig_pool_free(p);</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static void=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_persist_read_m=
issing_file(void **state)</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct p=
ersist_state *s =3D *state;</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    platform_unlink(s-&gt;filename);</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    struct ifconfig_pool *p =3D pool_v4(IFCONFIG_POOL_INDIV, IP4(10, =
8, 0, 1), IP4(10, 8, 0, 4),</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+                                      false);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    /* read only: file cannot be opened *=
/</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct ifconfi=
g_pool_persist *persist =3D ifconfig_pool_persist_init(s-&gt;filename, 0);<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_non_null(=
persist);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ifconf=
ig_pool_read(persist, p);</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    assert_false(ifconfig_pool_write_trigger(persist));</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    ifconfig_pool_persist_close(p=
ersist);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    for (int i =3D 0; i &lt; p=
-&gt;size; i++)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        assert_nul=
l(p-&gt;list[i]=2Ecommon_name);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* NULL arguments=
 are ignored */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
ifconfig_pool_read(NULL, p);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    ifconfig_pool_write(NULL, p);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    ifconfig_pool_persist_close(NULL);</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    ifconfig_pool_free(p);</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static =
void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_persist_wr=
ite(void **state)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct persist_s=
tate *s =3D *state;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    platform_unlink(s-&gt;filename);</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  struct ifconfig_pool *p =3D</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+        ifconfig_pool_init(true, IFCONFIG_POOL_30NET, IP4(10, 8, =
0, 4), IP4(10, 8, 0, 255), false,</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+                           true, ip6(&quot;2001:db8::&quot;),=
 64);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int=
_equal(ifconfig_pool_acquire(p, NULL, NULL, NULL, &quot;alice&quot;), 0);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(=
ifconfig_pool_acquire(p, NULL, NULL, NULL, NULL), 1);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(ifconfig_pool_acquir=
e(p, NULL, NULL, NULL, &quot;carol&quot;), 2);</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    assert_int_equal(ifconfig_pool_acquire(p, NU=
LL, NULL, NULL, &quot;dave&quot;), 3);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    /* soft released clients are still written, hard rel=
eased are not */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 ifconfig_pool_release(p, 2, false);</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    ifconfig_pool_release(p, 3, true);</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    struct ifconfig_pool_persist *persist =3D ifconfig_poo=
l_persist_init(s-&gt;filename, 600);</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    ifconfig_pool_write(persist, p);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    ifconfig_pool_persist_close(persist);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    assert_string_equal(read_file(s-&g=
t;filename), &quot;alice,10=2E8=2E0=2E4,2001:db8::1\n&quot;</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+                                   =
             &quot;carol,10=2E8=2E0=2E12,2001:db8::3\n&quot;);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    /* round trip */</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    struct ifconfig_pool *p2 =3D</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        ifconfig_pool_init(true, IFCO=
NFIG_POOL_30NET, IP4(10, 8, 0, 4), IP4(10, 8, 0, 255), false,</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+                           true, =
ip6(&quot;2001:db8::&quot;), 64);</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    read_pool_file(p2, s-&gt;filename, 600);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    for (int i =3D 0; i &lt; p-&gt;s=
ize; i++)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (i =3D=3D 0 |=
| i =3D=3D 2)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            asse=
rt_string_equal(p2-&gt;list[i]=2Ecommon_name, p-&gt;list[i]=2Ecommon_name);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+        else</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+            assert_null(p2-&gt;list[i]=2Ecommo=
n_name);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    /* writing again replaces the old content */</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    ifconfig_pool_release=
(p, 0, true);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    pe=
rsist =3D ifconfig_pool_persist_init(s-&gt;filename, 600);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    ifconfig_pool_write(persist, p);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ifconfig_pool_p=
ersist_close(persist);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    assert_string_equal(read_file(s-&gt;filename), &quot;carol,10=2E8=2E=
0=2E12,2001:db8::3\n&quot;);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ifconf=
ig_pool_free(p2);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  ifconfig_pool_free(p);</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+test_persist_write_single_stack(void **s=
tate)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    struct persist_state *s =3D =
*state;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    struct ifconfig_pool *p =3D=
 pool_v4(IFCONFIG_POOL_INDIV, IP4(10, 8, 0, 1), IP4(10, 8, 0, 4),</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+                             =
         false);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 ifconfig_pool_acquire(p, NULL, NULL, NULL, &quot;alice&quot;);</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    struct ifconfig_pool_persis=
t *persist =3D ifconfig_pool_persist_init(s-&gt;filename, 600);</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    ifconfig_pool_write(persist=
, p);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ifconfig_p=
ool_persist_close(persist);</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    assert_string_equal(read_file(s-&gt;filename), &quot;alice,10=
=2E8=2E0=2E1,\n&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    ifconfig_pool_free(p);</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    p =
=3D pool_v6(&quot;2001:db8::100&quot;, 64);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    ifconfig_pool_acquire(p, NULL, NULL, NULL, &quo=
t;bob&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    pe=
rsist =3D ifconfig_pool_persist_init(s-&gt;filename, 600);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    ifconfig_pool_write(persist, p);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ifconfig_pool_p=
ersist_close(persist);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    assert_string_equal(read_file(s-&gt;filename), &quot;bob,,2001:db8::=
100\n&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if=
config_pool_free(p);</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+test_persist_write_readonly(void **state)</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    struct persist_state *s =3D *state;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    write_file(s-&gt=
;filename, &quot;old,10=2E8=2E0=2E1,\n&quot;);</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    struct ifconfig_pool *p =3D pool_v4(IFCONFIG_POOL_INDIV, IP4(10=
, 8, 0, 1), IP4(10, 8, 0, 4),</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+                                      false);</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    ifconfig_pool_acquire(p, NULL, NULL=
, NULL, &quot;alice&quot;);</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* refr=
esh_freq 0 opens the file read only, nothing is written */</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    struct ifconfig_pool_persist *pe=
rsist =3D ifconfig_pool_persist_init(s-&gt;filename, 0);</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    ifconfig_pool_write(persist, p);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_false(ifco=
nfig_pool_write_trigger(persist));</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    ifconfig_pool_persist_close(persist);</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    assert_string_equal(read_file(s-&g=
t;filename), &quot;old,10=2E8=2E0=2E1,\n&quot;);</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    ifconfig_pool_free(p);</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+static void</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+test_persist_write_trigger(v=
oid **state)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct persist_state =
*s =3D *state;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    now =3D 10000;</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct ifconfig_pool_=
persist *persist =3D ifconfig_pool_persist_init(s-&gt;filename, 60);</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    /* first trigger fires=
 immediately, then only after refresh_freq */</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    assert_true(ifconfig_pool_write_trigger(persi=
st));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_fal=
se(ifconfig_pool_write_trigger(persist));</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    now +=3D 59;</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    assert_false(ifconfig_pool_write_trigger(persist));<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    now +=3D 1;</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(ifconfig=
_pool_write_trigger(persist));</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    assert_false(ifconfig_pool_write_trigger(persist));</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    ifconfig_pool_persist_cl=
ose(persist);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+#define PERSIST_TEST(t) cmocka_unit_test_=
setup_teardown(t, persist_setup, persist_teardown)</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+int</span><br><span style=3D"color: hsl(120, 100%, 40%);">+main=
(void)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    openvpn_unit_test_setup();<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    const struct CMUnitTest tests[] =3D=
 {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        cmocka_un=
it_test(test_verify_range),</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+        cmocka_unit_test(test_init_30net),</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_init_indiv),</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_t=
est(test_init_invalid_range),</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+        cmocka_unit_test(test_init_ipv6),</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_init_dual_s=
tack),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        cmock=
a_unit_test(test_free_null),</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+        cmocka_unit_test(test_acquire_30net),</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_acquire_in=
div),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        cmocka=
_unit_test(test_acquire_null_outputs),</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+        cmocka_unit_test(test_acquire_ipv6),</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_a=
cquire_dual_stack),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
        cmocka_unit_test(test_release_invalid),</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_release_duplicate=
_cn),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        cmocka=
_unit_test(test_release_soft_sticky),</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+        cmocka_unit_test(test_release_hard),</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_re=
lease_lru),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
cmocka_unit_test(test_exhaust_and_refill),</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        PERSIST_TEST(test_persist_read_v4),</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        PERSIST_TEST(test_pe=
rsist_read_indiv),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       PERSIST_TEST(test_persist_read_v6),</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        PERSIST_TEST(test_persist_read_dual_stack),<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        PERSIST_TEST=
(test_persist_read_duplicate_entries),</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+        PERSIST_TEST(test_persist_read_fixed),</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+        PERSIST_TEST(test_per=
sist_read_missing_file),</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+        PERSIST_TEST(test_persist_write),</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        PERSIST_TEST(test_persist_write_single_s=
tack),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        PERSI=
ST_TEST(test_persist_write_readonly),</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+        PERSIST_TEST(test_persist_write_trigger),</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    };</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    return cmocka_run_group_tests_name(&quot;pool&quot;, te=
sts, NULL, NULL);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}<=
/span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet=
/c/openvpn/+/2465?usp=3Demail">change 2465</a>=2E To unsubscribe, or for he=
lp writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/se=
ttings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://sc=
hema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"htt=
p://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2465?usp=3Demail"/><meta itemprop=3D"name" con=
tent=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Mes=
sageType: newchange </div>
<div style=3D"display:none"> Gerrit-Project: ope=
nvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div =
style=3D"display:none"> Gerrit-Change-Id: Ic9998b21e0ff24652fd7ee5cf983cfd2=
c335cc61 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2465 </d=
iv>
<div style=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"di=
splay:none"> Gerrit-Owner: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt=
; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arn=
e-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: =
openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div s=
tyle=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2=
549=2Eorg&gt; </div>

</body></html>
--HH1u4S6ZMBo=--


--===============0434467134015780984==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0434467134015780984==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0434467134015780984==--

