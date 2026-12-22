Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E1B4606A31A
	for <openvpn-devel@archiver.kernel.org>; Tue, 22 Dec 2026 17:18:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=jS2kCxle;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=DMF1ursd;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Iv2lLRnP;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=XQem2+R4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HKQViuMy55hJAD+k6SjQB42p4z4wo3xV/bTxPO3Up68=; b=jS2kCxle60KfFd8zeyB2X+fSnk
	gyHJMvBa8l3S9ld7FlQw6DlHkkuMe98NCUet9x4fJlV5Z1Nyh7UMtTQunqXsQ0MjN49r7SnG8gc6f
	Onp404JWsxjKBhrqyMdndDucDIA19suVcv3l2CKxrRp61nxH04U1O0pXruCamWEjiuR4=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xg3Vi-000000000jx-40mG;
	Tue, 22 Dec 2026 17:18:50 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xg3VX-000000000jk-1jzt
 for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 17:18:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=rPR9fWAqHvQPpUQcpuBXDLlT1oD+B/7Dxly+Vz8M+Uc=; b=DMF1ursdx4XKNSKsblA8fIM8O1
 2wGuWElkANQubuO6JsKJzPRzehFcY+iUVeFg4YxIK5Q7QSSYflYc5s+XUmKr5WdsKWtn5/s+YPCc5
 CFEm6i1oBpi/jg/SZFEeyWLoy5/+JyVS5bOIpm9Q0jJ1M0SwvT+QyUkLuPYq65HG+OrE=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=rPR9fWAqHvQPpUQcpuBXDLlT1oD+B/7Dxly+Vz8M+Uc=; b=Iv2lLRnPKBY52JAUQsoDgOUKRU
 yptnwJDPDKQwwwPZF2kNURwFJWrBOivLP/QcqSeRQAwTjKMkHdKIepemerldUROOuxJ69vx1ju8Rf
 vrExu827OdKwRbS1aIGA9sS4CwwpA3V5YN8LtFz64Ix/4BPjbUx+0dau+SJBHG1NQ3HY=;
Received: from mail-wr1-f46.google.com ([209.85.221.46])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xg3VR-000000007VQ-1Dcj for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 17:18:39 +0000
Received: by mail-wr1-f46.google.com with SMTP id
 ffacd0b85a97d-4ec860521d9so820917f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 22 Dec 2026 09:18:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797959907; x=1798564707; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=rPR9fWAqHvQPpUQcpuBXDLlT1oD+B/7Dxly+Vz8M+Uc=;
 b=XQem2+R4p/8z3/g/BNHHhkle3Hj0GH10u/W4AA4raVLwDsJAlL2GA5PoDb5CACx2Ez
 je0SuuvInSkHM6ea4kO/7zM+vTF3+hu5R29yf5HGqQhfSxdoSZQNGrOCiNGrIW8fGESi
 lwPA78JnRgAKuvkzie6AeANk7DN6FoONeOIlXqoqF455x+vwdncZphsjO/hAWHC5uzXT
 yif9/W9uh8syIibVuCg+hVE4hkRasCdJBK22mTUqTcC37KJv8EFwSzidWD/oZ28kT7n1
 NPaTf/Q9TADbuPlRUWsRBVImKK3cC+gErZJMGSSNrBlUbuC0KFYnKd2pafXOoMQQOpp1
 Nxhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797959907; x=1798564707;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=rPR9fWAqHvQPpUQcpuBXDLlT1oD+B/7Dxly+Vz8M+Uc=;
 b=e3JupUYqGPAga9BgLMWT6Llgk/7f6ZhGnIisEAQncNYIFHAMm7eYORvZj+TYhJwZwx
 eRpVE8HcXRMnRQWR4ncwzilyc5SWLUurZVghBBIYsAAPJG5sdNlL0PhLOir6zlpHIb/K
 M0jspIx/v5HvUKE5dTyJ7gGUrcXCNSth5cM4SC688Iap/mN0C7gc+UrE64cRtQd4yeDc
 xmFHe9XEuj1t2jQiZztYHBJHNjlebh6wuIbol1pwcXCpRTFC5H8boNDIUyI9neHecfqs
 1Lq6ICsmzqMf8fOVtFJ/zJ/1otinBGCPQIpRvop8SfAqUeMaJygdI0s3Lt1ZxKLNmEMo
 w0MQ==
X-Gm-Message-State: AB4q+uGCFiuGmXk/JMrZ/k4FoyP2GmuKnD5zZjklRW1KEimOlMGydIiO
 zFo2+8X7oxs78YGYmvCKyADjsRrDdyFXIHDr6dzCE0p5nvPsWbMFmgJlmqywrh8V6Sh+L+Tsq2j
 WsFS9b2wLsYYWuz3fSiuu9i4PKvr0Z9p7t3aTZ+bP9brlu94R59fUUu5zM5jOEV2G5xvA
X-Gm-Gg: AZFdTZed8WcPr+TsT68ANmTg2UOgDTvNcUx5AF5vV55me18mRgGhXkdg2gdw79ucmY1
 JKtGUY4DbeLtMb4PjEKJcLNWgHChq3ZQhCSlr7Ahxdr9EhsFgiBFMgYfP9Moulc6OasDLlCRyaW
 cWGEPv1ZTc634KYDpiShEGNFeRaC3snU+0G8OCM4fM7l2RBF3UhgCqEffig/22VV/kM3EtAUh1E
 vhG8AjlRhmWiiGWDlfk/bWeLgEGtPFYjLAY5N94Us9l3UG93aJn1uSACpiXRSxdSoDJDQzdXA5O
 1H66F456+1vk81HaFftFR3rxE/t/2J5GIJKdADBHeImJh6YhprX4IQrgfZzdd2wQ7w+FUFbo8IS
 +eGTp3w2L5I8/W0T6sH2kFQXaWfnz0ZeQWMgDeNUeeSuZC3rHjdqm2g9gGMB01QHvv0oSQPErBb
 /CGkQzXljXwAw1Ct6sEGbqAn4UvLqWGN1+/YLrBk2ZDqiLRJCEhEqBJg3lWKcJbKfsWU86tnJd/
 jmyJpe9MrgAD5C/4GX/rKD5Zj/S8qdmbPdTO8OGedcbvvF2357dS3i6zb0J7V5wuo8exvjc/G8x
 GhWZ3QGhmQAtQFK7lsNXl0/61zAuKy6X00u2z5Q0zjsxdNOxeh/rSNj4zoIeoaE0OUIdO5ehALD
 zsTiHcvuTOJF6JAgTmzBGnET87trKuuUyErHwVM2Dd3YbrsaGuUltnA503I5BffPJGu3XOClZ+X
 fk8GOou7k1RX//NxO94KQP1kmNVh3xGZZ4Aujvjg==
X-Received: by 2002:a05:6000:4504:b0:4ab:6077:32a5 with SMTP id
 ffacd0b85a97d-4f00dbfda58mr3404914f8f.30.1797959905903; 
 Tue, 22 Dec 2026 09:18:25 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efd74898d5sm18068156f8f.25.2026.12.22.09.18.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 09:18:25 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 22 Dec 2026 17:18:24 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: Ic9998b21e0ff24652fd7ee5cf983cfd2c335cc61
X-Gerrit-Change-Number: 2465
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2465?usp=email>
X-Gerrit-Commit: 4679fc2a9123ab2b2412b1d30fddca69b0ea559d
In-Reply-To: <gerrit.1797951573000.Ic9998b21e0ff24652fd7ee5cf983cfd2c335cc61@gerrit.openvpn.net>
References: <gerrit.1797951573000.Ic9998b21e0ff24652fd7ee5cf983cfd2c335cc61@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3OTUxNTczMDAwLkljOTk5OGIyMWUwZmYyNDY1MmZkN2VlNWNmOTgzY2ZkMmMzMzVjYzYxQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <7864c54b182789dfe7b177b6f97f7e630bad2f11-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xg3VR-000000007VQ-1Dcj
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
Content-Type: multipart/mixed; boundary="===============2744058484446212732=="
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2744058484446212732==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="7IESA3u50B0="; charset=UTF-8

--7IESA3u50B0=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe, =


I'd like you to reexamine a change=2E Please visit

    https://gerrit=2E=
openvpn=2Enet/c/openvpn/+/2465?usp=3Demail

to look at the new patch set (#=
3)=2E


Change subject: pool: replace IFCONFIG_POOL_TEST with a unit test
=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

pool: replace=
 IFCONFIG_POOL_TEST with a unit test

ifconfig_pool_test() could only be en=
abled by editing pool=2Eh and then
ran in init_static() instead of OpenVPN =
itself=2E It no longer compiled,
since it still called ifconfig_pool_init()=
 and ifconfig_pool_release()
with outdated arguments, and it only printed t=
he assigned addresses
without checking them=2E

Remove it and add cmocka un=
it tests for pool=2Ec=2E They are built into
test_misc to avoid another tes=
t runner, but run as their own "pool"
test group=2E They cover:
- ifconfig_=
pool_verify_range() and the range check in
  ifconfig_pool_init()
- pool se=
tup for IPv4 (30net and individual addresses), IPv6 and
  dual stack pools,=
 including the skipping of the all-zero IPv6 host
  address and the pool si=
ze warnings
- acquiring addresses, including a full pool and NULL outputs
-=
 the slot selection on reacquire: the first free slot in
  duplicate_cn mod=
e, otherwise the client's previous slot or the slot
  released earliest, an=
d hard releases forgetting the client
- reading and writing the ifconfig-po=
ol-persist file, including
  invalid and out of range entries, IPv4/IPv6 of=
fset mismatches,
  fixed (read only) mode and the write trigger

getaddr() =
and get_ipv6_addr() are replaced by inet_pton() based stubs
in the new mock=
_resolve=2Ec to avoid pulling in resolve=2Ec and its
dependencies=2E

Chang=
e-Id: Ic9998b21e0ff24652fd7ee5cf983cfd2c335cc61
Signed-off-by: Frank Lichte=
nheld <frank@lichtenheld=2Ecom>
---
M CMakeLists=2Etxt
M src/openvpn/init=
=2Ec
M src/openvpn/pool=2Ec
M src/openvpn/pool=2Eh
M tests/unit_tests/openv=
pn/Makefile=2Eam
A tests/unit_tests/openvpn/mock_resolve=2Ec
M tests/unit_t=
ests/openvpn/test_misc=2Ec
A tests/unit_tests/openvpn/test_pool=2Ec
A tests=
/unit_tests/openvpn/test_pool=2Eh
9 files changed, 1,215 insertions(+), 97 =
deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/c=
hanges/65/2465/3

diff --git a/CMakeLists=2Etxt b/CMakeLists=2Etxt
index 97=
aa81b=2E=2E4c3d5fc 100644
--- a/CMakeLists=2Etxt
+++ b/CMakeLists=2Etxt
@@ =
-875,9 +875,16 @@
 
     target_sources(test_misc PRIVATE
         tests/un=
it_tests/openvpn/mock_get_random=2Ec
+        tests/unit_tests/openvpn/mock=
_resolve=2Ec
+        tests/unit_tests/openvpn/test_pool=2Ec
         tests=
/unit_tests/openvpn/test_schedule=2Ec
+        src/openvpn/fdmisc=2Ec
+    =
    src/openvpn/interval=2Ec
         src/openvpn/options_util=2Ec
        =
 src/openvpn/otime=2Ec
+        src/openvpn/pool=2Ec
+        src/openvpn/s=
ocket_util=2Ec
+        src/openvpn/status=2Ec
         src/openvpn/ssl_uti=
l=2Ec
         src/openvpn/list=2Ec
         src/openvpn/session_id=2Ec
dif=
f --git a/src/openvpn/init=2Ec b/src/openvpn/init=2Ec
index fdb26ab=2E=2E8a=
4f150 100644
--- a/src/openvpn/init=2Ec
+++ b/src/openvpn/init=2Ec
@@ -847,=
11 +847,6 @@
 
     init_ssl_lib();
 
-#ifdef IFCONFIG_POOL_TEST
-    ifcon=
fig_pool_test(0x0A010004, 0x0A0100FF);
-    return false;
-#endif
-
 #ifdef=
 TIME_TEST
     time_test();
     return false;
diff --git a/src/openvpn/po=
ol=2Ec b/src/openvpn/pool=2Ec
index 9ee7601=2E=2Ee4fc082 100644
--- a/src/o=
penvpn/pool=2Ec
+++ b/src/openvpn/pool=2Ec
@@ -726,87 +726,3 @@
         st=
atus_flush(persist->file);
     }
 }
-
-/*
- * TESTING ONLY
- */
-
-#ifdef =
IFCONFIG_POOL_TEST
-
-#define DUP_CN
-
-void
-ifconfig_pool_test(in_addr_t =
start, in_addr_t end)
-{
-    struct gc_arena gc =3D gc_new();
-    struct =
ifconfig_pool *p =3D ifconfig_pool_init(IFCONFIG_POOL_30NET, start, end);
-=
    /*struct ifconfig_pool *p =3D ifconfig_pool_init (IFCONFIG_POOL_INDIV, =
start, end);*/
-    ifconfig_pool_handle array[256];
-    int i;
-
-    CLE=
AR(array);
-
-    msg(M_INFO | M_NOPREFIX, "************ 1");
-    for (i =
=3D 0; i < (int)SIZE(array); ++i)
-    {
-        char *cn;
-        ifconf=
ig_pool_handle h;
-        in_addr_t local, remote;
-        char buf[256];=

-        snprintf(buf, sizeof(buf), "common-name-%d", i);
-#ifdef DUP_CN
-=
        cn =3D NULL;
-#else
-        cn =3D buf;
-#endif
-        h =3D ifc=
onfig_pool_acquire(p, &local, &remote, NULL, cn);
-        if (h < 0)
-    =
    {
-            break;
-        }
-        msg(M_INFO | M_NOPREFIX, "IFC=
ONFIG_POOL TEST pass 1: l=3D%s r=3D%s cn=3D%s",
-            print_in_addr_=
t(local, 0, &gc), print_in_addr_t(remote, 0, &gc), cn ? cn : "[NULL]");
-  =
      array[i] =3D h;
-    }
-
-    msg(M_INFO | M_NOPREFIX, "*************=
 2");
-    for (i =3D (int)SIZE(array) / 16; i < (int)SIZE(array) / 8; ++i)=

-    {
-        msg(M_INFO, "Attempt to release %d cn=3D%s", array[i], p->=
list[i]=2Ecommon_name);
-        if (!ifconfig_pool_release(p, array[i]))
-=
        {
-            break;
-        }
-        msg(M_INFO, "Succeeded");=

-    }
-
-    CLEAR(array);
-
-    msg(M_INFO | M_NOPREFIX, "*************=
*** 3");
-    for (i =3D 0; i < (int)SIZE(array); ++i)
-    {
-        char=
 *cn;
-        ifconfig_pool_handle h;
-        in_addr_t local, remote;
- =
       char buf[256];
-        snprintf(buf, sizeof(buf), "common-name-%d",=
 i + 24);
-#ifdef DUP_CN
-        cn =3D NULL;
-#else
-        cn =3D buf;
=
-#endif
-        h =3D ifconfig_pool_acquire(p, &local, &remote, NULL, cn);=

-        if (h < 0)
-        {
-            break;
-        }
-        msg=
(M_INFO | M_NOPREFIX, "IFCONFIG_POOL TEST pass 3: l=3D%s r=3D%s cn=3D%s",
-=
            print_in_addr_t(local, 0, &gc), print_in_addr_t(remote, 0, &gc)=
, cn ? cn : "[NULL]");
-        array[i] =3D h;
-    }
-
-    ifconfig_pool=
_free(p);
-    gc_free(&gc);
-}
-
-#endif /* ifdef IFCONFIG_POOL_TEST */
di=
ff --git a/src/openvpn/pool=2Eh b/src/openvpn/pool=2Eh
index e2d3f82=2E=2Ee=
16bd8c 100644
--- a/src/openvpn/pool=2Eh
+++ b/src/openvpn/pool=2Eh
@@ -23,=
8 +23,6 @@
 #ifndef POOL_H
 #define POOL_H
 
-/*#define IFCONFIG_POOL_TEST*=
/
-
 #include "basic=2Eh"
 #include "status=2Eh"
 
@@ -96,9 +94,4 @@
 
 voi=
d ifconfig_pool_write(struct ifconfig_pool_persist *persist, const struct i=
fconfig_pool *pool);
 
-#ifdef IFCONFIG_POOL_TEST
-void ifconfig_pool_test(=
in_addr_t start, in_addr_t end);
-
-#endif
-
 #endif /* ifndef POOL_H */
di=
ff --git a/tests/unit_tests/openvpn/Makefile=2Eam b/tests/unit_tests/openvp=
n/Makefile=2Eam
index de498d2=2E=2E9768b0f 100644
--- a/tests/unit_tests/op=
envpn/Makefile=2Eam
+++ b/tests/unit_tests/openvpn/Makefile=2Eam
@@ -405,13=
 +405,20 @@
 misc_testdriver_LDFLAGS =3D @TEST_LDFLAGS@
 
 misc_testdriver_=
SOURCES =3D test_misc=2Ec \
+	test_pool=2Ec test_pool=2Eh \
 	test_schedule=
=2Ec test_schedule=2Eh \
 	mock_msg=2Ec test_common=2Eh  \
 	mock_get_rando=
m=2Ec \
+	mock_resolve=2Ec \
 	$(top_srcdir)/src/compat/compat-strlcpy=2Ec =
\
 	$(top_srcdir)/src/openvpn/buffer=2Ec \
+	$(top_srcdir)/src/openvpn/fdmi=
sc=2Ec \
+	$(top_srcdir)/src/openvpn/interval=2Ec \
 	$(top_srcdir)/src/ope=
nvpn/options_util=2Ec \
+	$(top_srcdir)/src/openvpn/pool=2Ec \
+	$(top_srcd=
ir)/src/openvpn/socket_util=2Ec \
 	$(top_srcdir)/src/openvpn/ssl_util=2Ec =
\
+	$(top_srcdir)/src/openvpn/status=2Ec \
 	$(top_srcdir)/src/openvpn/win3=
2-util=2Ec \
 	$(top_srcdir)/src/openvpn/platform=2Ec \
 	$(top_srcdir)/src=
/openvpn/list=2Ec \
diff --git a/tests/unit_tests/openvpn/mock_resolve=2Ec =
b/tests/unit_tests/openvpn/mock_resolve=2Ec
new file mode 100644
index 0000=
000=2E=2Ea99e014
--- /dev/null
+++ b/tests/unit_tests/openvpn/mock_resolve=
=2Ec
@@ -0,0 +1,70 @@
+/*
+ *  OpenVPN -- An application to securely tunnel=
 IP networks
+ *             over a single UDP port, with support for SSL/T=
LS-based
+ *             session authentication and key exchange,
+ *      =
       packet encryption, packet authentication, and
+ *             packet=
 compression=2E
+ *
+ *  Copyright (C) 2026 OpenVPN Inc <sales@openvpn=2Ene=
t>
+ *
+ *  This program is free software; you can redistribute it and/or m=
odify
+ *  it under the terms of the GNU General Public License version 2
+=
 *  as published by the Free Software Foundation=2E
+ *
+ *  This program i=
s distributed in the hope that it will be useful,
+ *  but WITHOUT ANY WARR=
ANTY; without even the implied warranty of
+ *  MERCHANTABILITY or FITNESS =
FOR A PARTICULAR PURPOSE=2E  See the
+ *  GNU General Public License for mo=
re details=2E
+ *
+ *  You should have received a copy of the GNU General P=
ublic License along
+ *  with this program; if not, see <https://www=2Egnu=
=2Eorg/licenses/>=2E
+ */
+
+/* Stubs for the name resolution functions in =
resolve=2Ec, for tests that only
+ * deal with numeric addresses=2E They av=
oid pulling in resolve=2Ec with all its
+ * dependencies=2E Do not link thi=
s together with resolve=2Ec=2E */
+
+#ifdef HAVE_CONFIG_H
+#include "config=
=2Eh"
+#endif
+
+#include "syshead=2Eh"
+
+#include "resolve=2Eh"
+
+in_add=
r_t
+getaddr(unsigned int flags, const char *hostname, int resolve_retry_se=
conds, bool *succeeded,
+        struct signal_info *sig_info)
+{
+    stru=
ct in_addr addr;
+    if (inet_pton(AF_INET, hostname, &addr) !=3D 1)
+    =
{
+        if (succeeded)
+        {
+            *succeeded =3D false;
+  =
      }
+        return 0;
+    }
+    if (succeeded)
+    {
+        *succ=
eeded =3D true;
+    }
+    return (flags & GETADDR_HOST_ORDER) ? ntohl(add=
r=2Es_addr) : addr=2Es_addr;
+}
+
+bool
+get_ipv6_addr(const char *hostname=
, struct in6_addr *network, unsigned int *netbits,
+              msglvl_t =
msglevel)
+{
+    /* like the real function, allow NULL to only validate th=
e address */
+    struct in6_addr addr;
+    if (inet_pton(AF_INET6, hostna=
me, &addr) !=3D 1)
+    {
+        return false;
+    }
+    if (network)
+=
    {
+        *network =3D addr;
+    }
+    return true;
+}
diff --git a/=
tests/unit_tests/openvpn/test_misc=2Ec b/tests/unit_tests/openvpn/test_misc=
=2Ec
index aea40f0=2E=2E0366336 100644
--- a/tests/unit_tests/openvpn/test_=
misc=2Ec
+++ b/tests/unit_tests/openvpn/test_misc=2Ec
@@ -45,6 +45,7 @@
 #i=
nclude "win32-util=2Eh"
 #endif
 #include "test_schedule=2Eh"
+#include "te=
st_pool=2Eh"
 
 static void
 test_compat_lzo_string(void **state)
@@ -568,5=
 +569,8 @@
 main(void)
 {
     openvpn_unit_test_setup();
-    return cmock=
a_run_group_tests(misc_tests, NULL, NULL);
+
+    int ret =3D cmocka_run_gr=
oup_tests(misc_tests, NULL, NULL);
+    ret +=3D pool_tests_run();
+    ret=
urn ret;
 }
diff --git a/tests/unit_tests/openvpn/test_pool=2Ec b/tests/uni=
t_tests/openvpn/test_pool=2Ec
new file mode 100644
index 0000000=2E=2E6ad70=
50
--- /dev/null
+++ b/tests/unit_tests/openvpn/test_pool=2Ec
@@ -0,0 +1,10=
96 @@
+/*
+ *  OpenVPN -- An application to securely tunnel IP networks
+ *=
             over a single UDP port, with support for SSL/TLS-based
+ *    =
         session authentication and key exchange,
+ *             packet en=
cryption, packet authentication, and
+ *             packet compression=2E
=
+ *
+ *  Copyright (C) 2026 OpenVPN Inc <sales@openvpn=2Enet>
+ *
+ *  This=
 program is free software; you can redistribute it and/or modify
+ *  it un=
der the terms of the GNU General Public License version 2
+ *  as published=
 by the Free Software Foundation=2E
+ *
+ *  This program is distributed in=
 the hope that it will be useful,
+ *  but WITHOUT ANY WARRANTY; without ev=
en the implied warranty of
+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR=
 PURPOSE=2E  See the
+ *  GNU General Public License for more details=2E
+ =
*
+ *  You should have received a copy of the GNU General Public License al=
ong
+ *  with this program; if not, see <https://www=2Egnu=2Eorg/licenses/>=
=2E
+ */
+
+#ifdef HAVE_CONFIG_H
+#include "config=2Eh"
+#endif
+
+#include=
 "syshead=2Eh"
+
+#include <stdio=2Eh>
+#include <stdlib=2Eh>
+#include <st=
darg=2Eh>
+#include <string=2Eh>
+#include <setjmp=2Eh>
+#include <cmocka=
=2Eh>
+
+#include "pool=2Eh"
+#include "buffer=2Eh"
+#include "otime=2Eh"
+=
#include "platform=2Eh"
+#include "status=2Eh"
+#include "env_set=2Eh"
+
+#=
include "test_common=2Eh"
+#include "mock_msg=2Eh"
+#include "test_pool=2Eh=
"
+
+/* used by socket_util=2Ec, but not by the code under test */
+void
+s=
etenv_str(struct env_set *es, const char *name, const char *value)
+{
+    =
assert_true(0);
+}
+
+void
+setenv_int(struct env_set *es, const char *name=
, int value)
+{
+    assert_true(0);
+}
+
+#define IP4(a, b, c, d) ((in_add=
r_t)(((a) << 24) | ((b) << 16) | ((c) << 8) | (d)))
+
+static struct in6_ad=
dr
+ip6(const char *str)
+{
+    struct in6_addr a;
+    assert_int_equal(i=
net_pton(AF_INET6, str, &a), 1);
+    return a;
+}
+
+static void
+assert_i=
p6_equal(const struct in6_addr a, const char *expected)
+{
+    struct in6_=
addr e =3D ip6(expected);
+    if (memcmp(&a, &e, sizeof(a)) !=3D 0)
+    {=

+        char buf[INET6_ADDRSTRLEN];
+        inet_ntop(AF_INET6, &a, buf,=
 sizeof(buf));
+        fail_msg("IPv6 address mismatch: got %s, expected %=
s", buf, expected);
+    }
+}
+
+static const struct in6_addr no_ipv6 =3D I=
N6ADDR_ANY_INIT;
+
+static struct ifconfig_pool *
+pool_v4(enum pool_type t=
ype, in_addr_t start, in_addr_t end, bool duplicate_cn)
+{
+    return ifco=
nfig_pool_init(true, type, start, end, duplicate_cn, false, no_ipv6, 0);
+}=

+
+static struct ifconfig_pool *
+pool_v6(const char *base, int netbits)
+=
{
+    return ifconfig_pool_init(false, IFCONFIG_POOL_INDIV, 0, 0, false, t=
rue, ip6(base), netbits);
+}
+
+/* ----------------------------------------=
------------------------------ */
+/* ifconfig_pool_verify_range           =
                                  */
+/* ----------------------------------=
------------------------------------ */
+
+static void
+test_verify_range(v=
oid **state)
+{
+    const in_addr_t start =3D IP4(10, 1, 0, 0);
+
+    ass=
ert_true(ifconfig_pool_verify_range(M_WARN, start, start));
+    assert_tru=
e(ifconfig_pool_verify_range(M_WARN, start, start + 100));
+    assert_true=
(ifconfig_pool_verify_range(M_WARN, start, start + IFCONFIG_POOL_MAX - 1));=

+
+    assert_false(ifconfig_pool_verify_range(M_WARN, start, start + IFCO=
NFIG_POOL_MAX));
+    assert_non_null(strstr(mock_msg_buf, "too large"));
+=

+    /* start > end, this also triggers the "too large" check since
+     =
* end - start wraps around */
+    assert_false(ifconfig_pool_verify_range(=
M_WARN, start + 1, start));
+}
+
+/* --------------------------------------=
-------------------------------- */
+/* ifconfig_pool_init                 =
                                    */
+/* --------------------------------=
-------------------------------------- */
+
+static void
+test_init_30net(v=
oid **state)
+{
+    /* the classic example: 10=2E1=2E0=2E4 - 10=2E1=2E0=2E=
255 */
+    struct ifconfig_pool *p =3D pool_v4(IFCONFIG_POOL_30NET, IP4(10=
, 1, 0, 4), IP4(10, 1, 0, 255),
+                                      fals=
e);
+    assert_true(p->ipv4=2Eenabled);
+    assert_false(p->ipv6=2Eenable=
d);
+    assert_int_equal(p->ipv4=2Etype, IFCONFIG_POOL_30NET);
+    assert=
_int_equal(p->ipv4=2Ebase, IP4(10, 1, 0, 4));
+    assert_int_equal(p->size=
, 63);
+    assert_false(p->duplicate_cn);
+    ifconfig_pool_free(p);
+
+ =
   /* start and end not aligned to /30 boundaries */
+    p =3D pool_v4(IFC=
ONFIG_POOL_30NET, IP4(10, 1, 0, 6), IP4(10, 1, 0, 13), true);
+    assert_i=
nt_equal(p->ipv4=2Ebase, IP4(10, 1, 0, 4));
+    /* 10=2E1=2E0=2E4/30, =2E8=
/30, =2E12/30 */
+    assert_int_equal(p->size, 3);
+    assert_true(p->dup=
licate_cn);
+    ifconfig_pool_free(p);
+
+    /* smallest possible pool: t=
wo /30 */
+    p =3D pool_v4(IFCONFIG_POOL_30NET, IP4(10, 1, 0, 0), IP4(10,=
 1, 0, 7), false);
+    assert_int_equal(p->size, 2);
+    ifconfig_pool_fr=
ee(p);
+}
+
+static void
+test_init_indiv(void **state)
+{
+    struct ifco=
nfig_pool *p =3D pool_v4(IFCONFIG_POOL_INDIV, IP4(10, 1, 0, 6), IP4(10, 1, =
0, 13),
+                                      false);
+    assert_int_equa=
l(p->ipv4=2Etype, IFCONFIG_POOL_INDIV);
+    assert_int_equal(p->ipv4=2Ebas=
e, IP4(10, 1, 0, 6));
+    assert_int_equal(p->size, 8);
+    ifconfig_pool=
_free(p);
+
+    /* maximum size */
+    p =3D pool_v4(IFCONFIG_POOL_INDIV,=
 IP4(10, 1, 0, 0), IP4(10, 1, 0, 0) + IFCONFIG_POOL_MAX - 1,
+             =
   false);
+    assert_int_equal(p->size, IFCONFIG_POOL_MAX);
+    ifconfig=
_pool_free(p);
+}
+
+/* NOTE: expect_assert_failure() does not work with MS=
VC=2E It catches the ASSERT
+ * by longjmp()ing out of assert_failed(), and=
 MSVC's longjmp() unwinds the
+ * intervening frames through RtlUnwindEx() =
instead of just restoring the
+ * registers, which faults=2E */
+#ifndef _M=
SC_VER
+static void
+test_init_invalid_range(void **state)
+{
+    /* start=
 > end */
+    expect_assert_failure(pool_v4(IFCONFIG_POOL_INDIV, IP4(10, 1=
, 0, 10), IP4(10, 1, 0, 1), false));
+    /* too large */
+    expect_asser=
t_failure(pool_v4(IFCONFIG_POOL_INDIV, IP4(10, 1, 0, 0),
+                 =
                 IP4(10, 1, 0, 0) + IFCONFIG_POOL_MAX, false));
+}
+#endif =
/* ifndef _MSC_VER */
+
+static void
+test_init_ipv6(void **state)
+{
+    =
/* base with host part zero gets incremented to avoid ::0 */
+    struct if=
config_pool *p =3D pool_v6("2001:db8::", 64);
+    assert_false(p->ipv4=2Ee=
nabled);
+    assert_true(p->ipv6=2Eenabled);
+    assert_ip6_equal(p->ipv6=
=2Ebase, "2001:db8::1");
+    assert_int_equal(p->size, IFCONFIG_POOL_MAX);=

+    ifconfig_pool_free(p);
+
+    /* base not at the start of the subnet =
is used as-is */
+    p =3D pool_v6("2001:db8::1000", 64);
+    assert_ip6_=
equal(p->ipv6=2Ebase, "2001:db8::1000");
+    assert_int_equal(p->size, IFC=
ONFIG_POOL_MAX);
+    ifconfig_pool_free(p);
+
+    /* small networks: size=
 is limited by the end of the network */
+    p =3D pool_v6("2001:db8::", 1=
24);
+    assert_ip6_equal(p->ipv6=2Ebase, "2001:db8::1");
+    assert_int_=
equal(p->size, 15);
+    ifconfig_pool_free(p);
+
+    p =3D pool_v6("2001:=
db8::8", 124);
+    assert_ip6_equal(p->ipv6=2Ebase, "2001:db8::8");
+    a=
ssert_int_equal(p->size, 8);
+    ifconfig_pool_free(p);
+
+    /* network =
bits inside the last 32 bits must be ignored when computing
+     * the off=
set into the network=2E 2001:db8::1:0/112 has host part 0 */
+    p =3D poo=
l_v6("2001:db8::1:0", 112);
+    assert_ip6_equal(p->ipv6=2Ebase, "2001:db8=
::1:1");
+    assert_int_equal(p->size, 65535);
+    ifconfig_pool_free(p);=

+
+    p =3D pool_v6("2001:db8::ffff:fff0", 124);
+    assert_ip6_equal(p-=
>ipv6=2Ebase, "2001:db8::ffff:fff1");
+    assert_int_equal(p->size, 15);
+=
    ifconfig_pool_free(p);
+
+    /* netbits < 112: always the maximum size=
 */
+    p =3D pool_v6("2001:db8::ffff:fff0", 96);
+    assert_ip6_equal(p-=
>ipv6=2Ebase, "2001:db8::ffff:fff0");
+    assert_int_equal(p->size, IFCONF=
IG_POOL_MAX);
+    ifconfig_pool_free(p);
+
+    /* smallest possible pool =
*/
+    p =3D pool_v6("2001:db8::", 126);
+    assert_int_equal(p->size, 3)=
;
+    ifconfig_pool_free(p);
+    p =3D pool_v6("2001:db8::1", 126);
+    =
assert_ip6_equal(p->ipv6=2Ebase, "2001:db8::1");
+    assert_int_equal(p->s=
ize, 3);
+    ifconfig_pool_free(p);
+}
+
+static void
+test_init_dual_stac=
k(void **state)
+{
+    /* the pool size notice is M_INFO */
+    mock_set_=
debug_level(1);
+
+    /* IPv4 pool smaller: IPv4 pool size wins */
+    st=
ruct ifconfig_pool *p =3D
+        ifconfig_pool_init(true, IFCONFIG_POOL_3=
0NET, IP4(10, 1, 0, 4), IP4(10, 1, 0, 255), false,
+                       =
    true, ip6("2001:db8::"), 64);
+    assert_true(p->ipv4=2Eenabled);
+   =
 assert_true(p->ipv6=2Eenabled);
+    assert_int_equal(p->size, 63);
+    a=
ssert_non_null(strstr(mock_msg_buf, "IPv4 pool size limits"));
+    ifconfi=
g_pool_free(p);
+
+    /* IPv6 pool smaller: IPv6 pool size wins, warning i=
s printed */
+    p =3D ifconfig_pool_init(true, IFCONFIG_POOL_INDIV, IP4(1=
0, 1, 0, 1), IP4(10, 1, 0, 100), false,
+                           true, i=
p6("2001:db8::"), 124);
+    assert_int_equal(p->size, 15);
+    assert_non=
_null(strstr(mock_msg_buf, "IPv6 pool size limits"));
+    ifconfig_pool_fr=
ee(p);
+
+    /* equal size: no message about the pool size */
+    CLEAR(m=
ock_msg_buf);
+    p =3D ifconfig_pool_init(true, IFCONFIG_POOL_INDIV, IP4(=
10, 1, 0, 1), IP4(10, 1, 0, 15), false,
+                           true, i=
p6("2001:db8::"), 124);
+    assert_int_equal(p->size, 15);
+    assert_nul=
l(strstr(mock_msg_buf, "pool size limits"));
+    ifconfig_pool_free(p);
+
=
+    mock_set_debug_level(0);
+}
+
+static void
+test_free_null(void **stat=
e)
+{
+    ifconfig_pool_free(NULL);
+}
+
+/* -----------------------------=
----------------------------------------- */
+/* ifconfig_pool_acquire / if=
config_pool_release                          */
+/* -----------------------=
----------------------------------------------- */
+
+static void
+test_acq=
uire_30net(void **state)
+{
+    struct ifconfig_pool *p =3D pool_v4(IFCONF=
IG_POOL_30NET, IP4(10, 1, 0, 4), IP4(10, 1, 0, 255),
+                     =
                 true);
+    assert_int_equal(p->size, 63);
+
+    for (int=
 i =3D 0; i < p->size; i++)
+    {
+        in_addr_t local =3D 0, remote =
=3D 0;
+        ifconfig_pool_handle h =3D ifconfig_pool_acquire(p, &local,=
 &remote, NULL, NULL);
+        assert_int_equal(h, i);
+        assert_tru=
e(p->list[h]=2Ein_use);
+        assert_null(p->list[h]=2Ecommon_name);
+  =
      in_addr_t b =3D IP4(10, 1, 0, 4) + 4 * (in_addr_t)i;
+        assert_=
int_equal(local, b + 1);
+        assert_int_equal(remote, b + 2);
+    }
+=

+    /* pool exhausted */
+    in_addr_t local =3D 0x12345678, remote =3D =
0x12345678;
+    assert_int_equal(ifconfig_pool_acquire(p, &local, &remote,=
 NULL, NULL), -1);
+    /* output is not touched */
+    assert_int_equal(l=
ocal, 0x12345678);
+    assert_int_equal(remote, 0x12345678);
+
+    ifconf=
ig_pool_free(p);
+}
+
+static void
+test_acquire_indiv(void **state)
+{
+  =
  struct ifconfig_pool *p =3D pool_v4(IFCONFIG_POOL_INDIV, IP4(10, 1, 0, 10=
), IP4(10, 1, 0, 19),
+                                      true);
+    as=
sert_int_equal(p->size, 10);
+
+    for (int i =3D 0; i < p->size; i++)
+  =
  {
+        in_addr_t local =3D 0xffffffff, remote =3D 0;
+        ifconfi=
g_pool_handle h =3D ifconfig_pool_acquire(p, &local, &remote, NULL, NULL);
=
+        assert_int_equal(h, i);
+        assert_true(p->list[h]=2Ein_use);=

+        assert_null(p->list[h]=2Ecommon_name);
+        assert_int_equal(=
local, 0);
+        assert_int_equal(remote, IP4(10, 1, 0, 10) + (in_addr_t=
)i);
+    }
+
+    /* pool exhausted */
+    in_addr_t local =3D 0x12345678=
, remote =3D 0x12345678;
+    assert_int_equal(ifconfig_pool_acquire(p, &lo=
cal, &remote, NULL, NULL), -1);
+    /* output is not touched */
+    asser=
t_int_equal(local, 0x12345678);
+    assert_int_equal(remote, 0x12345678);
=
+
+    ifconfig_pool_free(p);
+}
+
+static void
+test_acquire_null_outputs(=
void **state)
+{
+    struct ifconfig_pool *p =3D
+        ifconfig_pool_in=
it(true, IFCONFIG_POOL_INDIV, IP4(10, 1, 0, 10), IP4(10, 1, 0, 19), false,
=
+                           true, ip6("2001:db8::"), 64);
+
+    /* local w=
ithout remote: IPv4 output is skipped */
+    in_addr_t local =3D 0x1234567=
8;
+    ifconfig_pool_handle h =3D ifconfig_pool_acquire(p, &local, NULL, N=
ULL, "cn1");
+    assert_int_equal(h, 0);
+    assert_true(p->list[h]=2Ein_=
use);
+    assert_string_equal(p->list[h]=2Ecommon_name, "cn1");
+    asser=
t_int_equal(local, 0x12345678);
+
+    /* nothing requested at all still al=
locates a slot */
+    h =3D ifconfig_pool_acquire(p, NULL, NULL, NULL, "cn=
2");
+    assert_int_equal(h, 1);
+    assert_true(p->list[h]=2Ein_use);
+ =
   assert_string_equal(p->list[h]=2Ecommon_name, "cn2");
+
+    ifconfig_po=
ol_free(p);
+}
+
+static void
+test_acquire_ipv6(void **state)
+{
+    stru=
ct ifconfig_pool *p =3D pool_v6("2001:db8::fffe", 64);
+
+    in_addr_t loc=
al =3D 0x12345678, remote =3D 0x12345678;
+    struct in6_addr r6;
+
+    i=
fconfig_pool_handle h =3D ifconfig_pool_acquire(p, &local, &remote, &r6, NU=
LL);
+    assert_int_equal(h, 0);
+    assert_true(p->list[h]=2Ein_use);
+ =
   assert_null(p->list[h]=2Ecommon_name);
+    assert_ip6_equal(r6, "2001:d=
b8::fffe");
+    /* no IPv4 pool: IPv4 output untouched */
+    assert_int_=
equal(local, 0x12345678);
+    assert_int_equal(remote, 0x12345678);
+
+   =
 h =3D ifconfig_pool_acquire(p, NULL, NULL, &r6, NULL);
+    assert_int_equ=
al(h, 1);
+    assert_true(p->list[h]=2Ein_use);
+    assert_null(p->list[h=
]=2Ecommon_name);
+    assert_ip6_equal(r6, "2001:db8::ffff");
+
+    /* ca=
rries over into the next 16 bit group */
+    h =3D ifconfig_pool_acquire(p=
, NULL, NULL, &r6, NULL);
+    assert_int_equal(h, 2);
+    assert_true(p->=
list[h]=2Ein_use);
+    assert_null(p->list[h]=2Ecommon_name);
+    assert_=
ip6_equal(r6, "2001:db8::1:0");
+
+    ifconfig_pool_free(p);
+}
+
+static =
void
+test_acquire_dual_stack(void **state)
+{
+    struct ifconfig_pool *p=
 =3D
+        ifconfig_pool_init(true, IFCONFIG_POOL_30NET, IP4(10, 8, 0, 4=
), IP4(10, 8, 0, 255), false,
+                           true, ip6("2001:d=
b8::"), 64);
+
+    for (int i =3D 0; i < 5; i++)
+    {
+        char cn[3=
2];
+        snprintf(cn, sizeof(cn), "client%d", i);
+        in_addr_t lo=
cal, remote;
+        struct in6_addr r6;
+        ifconfig_pool_handle h =
=3D ifconfig_pool_acquire(p, &local, &remote, &r6, cn);
+        assert_int=
_equal(h, i);
+        assert_true(p->list[h]=2Ein_use);
+        /* the po=
ol keeps its own copy of the common name */
+        assert_string_equal(p-=
>list[h]=2Ecommon_name, cn);
+        assert_ptr_not_equal(p->list[h]=2Ecom=
mon_name, cn);
+        assert_int_equal(local, IP4(10, 8, 0, 5) + 4 * (in_=
addr_t)i);
+        assert_int_equal(remote, IP4(10, 8, 0, 6) + 4 * (in_add=
r_t)i);
+
+        char expected6[64];
+        snprintf(expected6, sizeof(=
expected6), "2001:db8::%x", i + 1);
+        assert_ip6_equal(r6, expected6=
);
+    }
+
+    ifconfig_pool_free(p);
+}
+
+static void
+test_release_inv=
alid(void **state)
+{
+    struct ifconfig_pool *p =3D pool_v4(IFCONFIG_POO=
L_INDIV, IP4(10, 1, 0, 1), IP4(10, 1, 0, 4),
+                             =
         false);
+
+    assert_false(ifconfig_pool_release(NULL, 0, true));=

+    assert_false(ifconfig_pool_release(p, -1, true));
+    assert_false(i=
fconfig_pool_release(p, p->size, true));
+    assert_false(ifconfig_pool_re=
lease(p, p->size + 1000, false));
+
+    /* releasing a slot that is not in=
 use is harmless */
+    assert_true(ifconfig_pool_release(p, 0, true));
+ =
   assert_false(p->list[0]=2Ein_use);
+
+    ifconfig_pool_free(p);
+}
+
+/=
*
+ * Fill a pool of 8 slots with clients c0=2E=2Ec7, then release slot 5 a=
t time 100
+ * and slot 2 at time 200=2E Slot 5 is now both the slot releas=
ed earliest and
+ * the slot previously held by "c5", so without duplicate_=
cn both selection
+ * rules pick slot 5 for "c5"=2E With duplicate_cn the f=
irst free slot (2) is
+ * taken regardless of release time and common name=
=2E
+ */
+static void
+check_release_order(bool duplicate_cn)
+{
+    struc=
t ifconfig_pool *p =3D pool_v4(IFCONFIG_POOL_INDIV, IP4(10, 1, 0, 1), IP4(1=
0, 1, 0, 8),
+                                      duplicate_cn);
+
+    f=
or (int i =3D 0; i < 8; i++)
+    {
+        char cn[32];
+        snprintf=
(cn, sizeof(cn), "c%d", i);
+        assert_int_equal(ifconfig_pool_acquire=
(p, NULL, NULL, NULL, cn), i);
+    }
+    assert_int_equal(ifconfig_pool_a=
cquire(p, NULL, NULL, NULL, "other"), -1);
+
+    now =3D 100;
+    assert_=
true(ifconfig_pool_release(p, 5, false));
+    now =3D 200;
+    assert_tru=
e(ifconfig_pool_release(p, 2, false));
+    assert_false(p->list[2]=2Ein_us=
e);
+    assert_false(p->list[5]=2Ein_use);
+
+    const int first =3D dupl=
icate_cn ? 2 : 5;
+    const int second =3D duplicate_cn ? 5 : 2;
+
+    as=
sert_int_equal(ifconfig_pool_acquire(p, NULL, NULL, NULL, "c5"), first);
+ =
   assert_string_equal(p->list[first]=2Ecommon_name, "c5");
+    assert_int=
_equal(ifconfig_pool_acquire(p, NULL, NULL, NULL, "other"), second);
+    a=
ssert_string_equal(p->list[second]=2Ecommon_name, "other");
+    assert_int=
_equal(ifconfig_pool_acquire(p, NULL, NULL, NULL, NULL), -1);
+
+    ifconf=
ig_pool_free(p);
+}
+
+static void
+test_release_duplicate_cn(void **state)=

+{
+    /* in duplicate_cn mode, the first free slot is always taken */
+ =
   check_release_order(true);
+    /* without it, the same scenario returns=
 the client's old slot */
+    check_release_order(false);
+
+    /* in dup=
licate_cn mode, one common name can hold every slot */
+    struct ifconfig=
_pool *p =3D pool_v4(IFCONFIG_POOL_INDIV, IP4(10, 1, 0, 1), IP4(10, 1, 0, 8=
),
+                                      true);
+    for (int i =3D 0; i <=
 8; i++)
+    {
+        assert_int_equal(ifconfig_pool_acquire(p, NULL, NU=
LL, NULL, "same"), i);
+        assert_true(p->list[i]=2Ein_use);
+        =
assert_string_equal(p->list[i]=2Ecommon_name, "same");
+    }
+    assert_i=
nt_equal(ifconfig_pool_acquire(p, NULL, NULL, NULL, "same"), -1);
+    ifco=
nfig_pool_free(p);
+}
+
+static void
+test_release_soft_sticky(void **state=
)
+{
+    struct ifconfig_pool *p =3D pool_v4(IFCONFIG_POOL_30NET, IP4(10, =
1, 0, 0), IP4(10, 1, 0, 31),
+                                      false);=

+    assert_int_equal(p->size, 8);
+
+    now =3D 1000;
+    assert_int_eq=
ual(ifconfig_pool_acquire(p, NULL, NULL, NULL, "alice"), 0);
+    assert_in=
t_equal(ifconfig_pool_acquire(p, NULL, NULL, NULL, "bob"), 1);
+    assert_=
int_equal(ifconfig_pool_acquire(p, NULL, NULL, NULL, "carol"), 2);
+
+    /=
* soft release keeps the common name and records the release time */
+    a=
ssert_true(ifconfig_pool_release(p, 1, false));
+    assert_false(p->list[1=
]=2Ein_use);
+    assert_string_equal(p->list[1]=2Ecommon_name, "bob");
+  =
  assert_int_equal(p->list[1]=2Elast_release, 1000);
+
+    /* a different =
client prefers never used slots over released ones */
+    assert_int_equal=
(ifconfig_pool_acquire(p, NULL, NULL, NULL, "dave"), 3);
+
+    /* the retu=
rning client gets its old address back */
+    in_addr_t local, remote;
+  =
  assert_int_equal(ifconfig_pool_acquire(p, &local, &remote, NULL, "bob"), =
1);
+    assert_int_equal(local, IP4(10, 1, 0, 5));
+    assert_int_equal(r=
emote, IP4(10, 1, 0, 6));
+    assert_true(p->list[1]=2Ein_use);
+    asser=
t_string_equal(p->list[1]=2Ecommon_name, "bob");
+    assert_int_equal(p->l=
ist[1]=2Elast_release, 0);
+
+    /* a client without a common name never m=
atches a previous allocation */
+    assert_true(ifconfig_pool_release(p, 2=
, false));
+    assert_int_equal(ifconfig_pool_acquire(p, NULL, NULL, NULL,=
 NULL), 4);
+
+    ifconfig_pool_free(p);
+}
+
+static void
+test_release_h=
ard(void **state)
+{
+    struct ifconfig_pool *p =3D pool_v4(IFCONFIG_POOL=
_INDIV, IP4(10, 1, 0, 1), IP4(10, 1, 0, 4),
+                              =
        false);
+
+    now =3D 2000;
+    assert_int_equal(ifconfig_pool_ac=
quire(p, NULL, NULL, NULL, "placeholder"), 0);
+    assert_int_equal(ifconf=
ig_pool_acquire(p, NULL, NULL, NULL, "alice"), 1);
+    assert_int_equal(if=
config_pool_acquire(p, NULL, NULL, NULL, "bob"), 2);
+    assert_int_equal(=
ifconfig_pool_acquire(p, NULL, NULL, NULL, "carol"), 3);
+
+    /* hard rel=
ease forgets the client */
+    assert_true(ifconfig_pool_release(p, 1, tru=
e));
+    assert_false(p->list[1]=2Ein_use);
+    assert_null(p->list[1]=2E=
common_name);
+    assert_int_equal(p->list[1]=2Elast_release, 0);
+
+    /=
* free slot 0 with release time 0 as well, so it ties with alice's old
+   =
  * slot and wins by its lower index */
+    assert_true(ifconfig_pool_rele=
ase(p, 0, true));
+
+    /* soft release keeps the name */
+    assert_true=
(ifconfig_pool_release(p, 2, false));
+    assert_string_equal(p->list[2]=
=2Ecommon_name, "bob");
+
+    /* "alice" is not remembered anymore: she ge=
ts the first of the slots
+     * released earliest (0), not her old slot (=
1) */
+    assert_int_equal(ifconfig_pool_acquire(p, NULL, NULL, NULL, "ali=
ce"), 0);
+    /* "bob" is still remembered and gets his old slot, even tho=
ugh slot 1
+     * was released earlier */
+    assert_int_equal(ifconfig_p=
ool_acquire(p, NULL, NULL, NULL, "bob"), 2);
+    /* alice's old slot is fr=
ee for anyone */
+    assert_int_equal(ifconfig_pool_acquire(p, NULL, NULL,=
 NULL, "dave"), 1);
+    assert_int_equal(ifconfig_pool_acquire(p, NULL, NU=
LL, NULL, "erin"), -1);
+
+    ifconfig_pool_free(p);
+}
+
+static void
+te=
st_release_lru(void **state)
+{
+    struct ifconfig_pool *p =3D pool_v4(IF=
CONFIG_POOL_INDIV, IP4(10, 1, 0, 1), IP4(10, 1, 0, 4),
+                   =
                   false);
+
+    for (int i =3D 0; i < 4; i++)
+    {
+   =
     char cn[32];
+        snprintf(cn, sizeof(cn), "c%d", i);
+        ass=
ert_int_equal(ifconfig_pool_acquire(p, NULL, NULL, NULL, cn), i);
+    }
+
=
+    /* release in non-sequential order at increasing times */
+    now =3D=
 100;
+    ifconfig_pool_release(p, 2, false);
+    now =3D 200;
+    ifcon=
fig_pool_release(p, 0, false);
+    now =3D 300;
+    ifconfig_pool_release=
(p, 3, false);
+
+    /* new clients take over the slot released earliest *=
/
+    assert_int_equal(ifconfig_pool_acquire(p, NULL, NULL, NULL, "n1"), 2=
);
+    assert_string_equal(p->list[2]=2Ecommon_name, "n1");
+    /* "c3" s=
till gets its old slot, even though slot 0 was released earlier */
+    ass=
ert_int_equal(ifconfig_pool_acquire(p, NULL, NULL, NULL, "c3"), 3);
+    /*=
 the next new client gets the remaining slot */
+    assert_int_equal(ifcon=
fig_pool_acquire(p, NULL, NULL, NULL, "n2"), 0);
+    assert_string_equal(p=
->list[0]=2Ecommon_name, "n2");
+    assert_int_equal(ifconfig_pool_acquire=
(p, NULL, NULL, NULL, "n3"), -1);
+
+    ifconfig_pool_free(p);
+}
+
+stati=
c void
+test_exhaust_and_refill(void **state)
+{
+    /* the test that used=
 to live in ifconfig_pool_test() */
+    struct ifconfig_pool *p =3D pool_v=
4(IFCONFIG_POOL_30NET, IP4(10, 1, 0, 4), IP4(10, 1, 0, 255),
+             =
                         true);
+    ifconfig_pool_handle array[256];
+    =
int count =3D 0;
+    /* range of handles released and reacquired, end is e=
xclusive */
+    const int first_released =3D 256 / 16;
+    const int end_=
released =3D 256 / 8;
+
+    for (int i =3D 0; i < 256; ++i)
+    {
+      =
  array[i] =3D ifconfig_pool_acquire(p, NULL, NULL, NULL, NULL);
+        i=
f (array[i] < 0)
+        {
+            break;
+        }
+        count++=
;
+    }
+    assert_int_equal(count, p->size);
+
+    for (int i =3D first=
_released; i < end_released; ++i)
+    {
+        assert_true(ifconfig_pool=
_release(p, array[i], false));
+    }
+
+    count =3D 0;
+    for (int i =
=3D 0; i < 256; ++i)
+    {
+        ifconfig_pool_handle h =3D ifconfig_po=
ol_acquire(p, NULL, NULL, NULL, NULL);
+        if (h < 0)
+        {
+    =
        break;
+        }
+        assert_int_equal(h, first_released + i);=

+        count++;
+    }
+    assert_int_equal(count, end_released - first=
_released);
+
+    ifconfig_pool_free(p);
+}
+
+/* ------------------------=
---------------------------------------------- */
+/* persistence: ifconfig=
_pool_read / ifconfig_pool_write                  */
+/* ------------------=
---------------------------------------------------- */
+
+struct persist_s=
tate
+{
+    struct gc_arena gc;
+    const char *filename;
+};
+
+static i=
nt
+persist_setup(void **state)
+{
+    struct persist_state *s =3D calloc(=
1, sizeof(*s));
+    assert_non_null(s);
+    s->gc =3D gc_new();
+    s->f=
ilename =3D platform_create_temp_file(platform_get_tmp_dir(), "pool", &s->g=
c);
+    assert_non_null(s->filename);
+    *state =3D s;
+    return 0;
+}=

+
+static int
+persist_teardown(void **state)
+{
+    struct persist_state=
 *s =3D *state;
+    platform_unlink(s->filename);
+    gc_free(&s->gc);
+ =
   free(s);
+    return 0;
+}
+
+static void
+write_file(const char *filena=
me, const char *content)
+{
+    FILE *f =3D platform_fopen(filename, "wb")=
;
+    assert_non_null(f);
+    assert_int_equal(fwrite(content, 1, strlen(=
content), f), strlen(content));
+    int ret =3D fclose(f);
+    assert_int=
_equal(ret, 0);
+}
+
+static char *
+read_file(const char *filename)
+{
+  =
  /* text mode: status files are written in text mode as well, which uses
+=
     * CRLF line endings on Windows */
+    FILE *f =3D platform_fopen(file=
name, "r");
+    assert_non_null(f);
+    static char buf[4096];
+    size_=
t len =3D fread(buf, 1, sizeof(buf) - 1, f);
+    buf[len] =3D '\0';
+    f=
close(f);
+    return buf;
+}
+
+static void
+read_pool_file(struct ifconfi=
g_pool *p, const char *filename, int refresh_freq)
+{
+    struct ifconfig_=
pool_persist *persist =3D ifconfig_pool_persist_init(filename, refresh_freq=
);
+    assert_non_null(persist);
+    assert_non_null(persist->file);
+   =
 assert_int_equal(persist->fixed, refresh_freq <=3D 0);
+    ifconfig_pool_=
read(persist, p);
+    ifconfig_pool_persist_close(persist);
+}
+
+static v=
oid
+test_persist_read_v4(void **state)
+{
+    const struct persist_state =
*s =3D *state;
+    write_file(s->filename, "# a comment\n"
+              =
              "; another comment\n"
+                            "\n"
+    =
                        "alice,10=2E8=2E0=2E8,\n"
+                        =
    "bob,10=2E8=2E0=2E12\r\n"
+                            "carol,10=2E8=2E=
0=2E17,\n"            /* not a /30 base: rounded down */
+                 =
           "dave,10=2E9=2E0=2E4,\n"              /* out of range */
+      =
                      "erin,not-an-ip,\n"             /* invalid */
+      =
                      "frank\n"                       /* missing IP */
+   =
                         "gina,,\n"                      /* empty IP */
+  =
                          "harry,10=2E8=2E0=2E36,2001:db8::1\n" /* IPv6 ign=
ored, no v6 pool */
+                            "ivan,10=2E8=2E0=2E252,\n"=
            /* last /30 of the pool */
+                            "judy,1=
0=2E8=2E1=2E0,\n"              /* first /30 after the pool */
+    );
+
+  =
  struct ifconfig_pool *p =3D pool_v4(IFCONFIG_POOL_30NET, IP4(10, 8, 0, 4)=
, IP4(10, 8, 0, 255),
+                                      false);
+    r=
ead_pool_file(p, s->filename, 600);
+
+    for (int i =3D 0; i < p->size; i=
++)
+    {
+        assert_false(p->list[i]=2Ein_use);
+        assert_fals=
e(p->list[i]=2Efixed);
+    }
+    assert_null(p->list[0]=2Ecommon_name);
+=
    assert_string_equal(p->list[1]=2Ecommon_name, "alice");
+    assert_str=
ing_equal(p->list[2]=2Ecommon_name, "bob");
+    assert_string_equal(p->lis=
t[3]=2Ecommon_name, "carol");
+    assert_null(p->list[4]=2Ecommon_name);
+=
    assert_null(p->list[5]=2Ecommon_name);
+    assert_null(p->list[6]=2Eco=
mmon_name);
+    assert_null(p->list[7]=2Ecommon_name);
+    assert_string_=
equal(p->list[8]=2Ecommon_name, "harry");
+    for (int i =3D 9; i < 62; i+=
+)
+    {
+        assert_null(p->list[i]=2Ecommon_name);
+    }
+    /* th=
e handle is the offset in /30 units, so addresses beyond the first
+     * =
pool->size addresses must still be found */
+    assert_int_equal(p->size, =
63);
+    assert_non_null(p->list[62]=2Ecommon_name);
+    assert_string_eq=
ual(p->list[62]=2Ecommon_name, "ivan");
+
+    /* clients get their persist=
ed addresses */
+    in_addr_t local, remote;
+    assert_int_equal(ifconfi=
g_pool_acquire(p, &local, &remote, NULL, "bob"), 2);
+    assert_int_equal(=
remote, IP4(10, 8, 0, 14));
+    assert_int_equal(ifconfig_pool_acquire(p, =
NULL, NULL, NULL, "harry"), 8);
+    assert_int_equal(ifconfig_pool_acquire=
(p, &local, &remote, NULL, "ivan"), 62);
+    assert_int_equal(remote, IP4(=
10, 8, 0, 254));
+
+    /* a new client gets a slot not used by a persisted=
 client */
+    assert_int_equal(ifconfig_pool_acquire(p, NULL, NULL, NULL,=
 "dave"), 0);
+    assert_int_equal(ifconfig_pool_acquire(p, NULL, NULL, NU=
LL, "erin"), 4);
+
+    ifconfig_pool_free(p);
+}
+
+static void
+test_pers=
ist_read_indiv(void **state)
+{
+    const struct persist_state *s =3D *sta=
te;
+    write_file(s->filename, "alice,10=2E8=2E0=2E100,\n"
+             =
               "bob,10=2E8=2E0=2E99,\n"   /* before the start */
+         =
                   "carol,10=2E8=2E0=2E109\n" /* last address */
+         =
                   "dave,10=2E8=2E0=2E110\n"  /* after the end */
+    );
+=

+    struct ifconfig_pool *p =3D pool_v4(IFCONFIG_POOL_INDIV, IP4(10, 8, 0=
, 100),
+                                      IP4(10, 8, 0, 109), false);
=
+    read_pool_file(p, s->filename, 600);
+
+    assert_string_equal(p->lis=
t[0]=2Ecommon_name, "alice");
+    assert_string_equal(p->list[9]=2Ecommon_=
name, "carol");
+    for (int i =3D 1; i < 9; i++)
+    {
+        assert_n=
ull(p->list[i]=2Ecommon_name);
+    }
+
+    ifconfig_pool_free(p);
+}
+
+s=
tatic void
+test_persist_read_v6(void **state)
+{
+    const struct persist=
_state *s =3D *state;
+    write_file(s->filename, "alice,,2001:db8::1\n"
+=
                            "bob,,2001:db8::3\n"
+                         =
   "carol,,2001:db8:1::4\n" /* different prefix */
+                       =
     "dave,,2001:db8::\n"     /* before the base */
+                      =
      "erin,,bogus\n"          /* invalid */
+                            "=
frank,,2001:db8::10\n"  /* after the end */
+                            "g=
ina,,2001:db8::f\n"    /* last */
+    );
+
+    struct ifconfig_pool *p =
=3D pool_v6("2001:db8::", 124);
+    assert_int_equal(p->size, 15);
+    re=
ad_pool_file(p, s->filename, 600);
+
+    assert_string_equal(p->list[0]=2E=
common_name, "alice");
+    assert_string_equal(p->list[2]=2Ecommon_name, "=
bob");
+    assert_string_equal(p->list[14]=2Ecommon_name, "gina");
+    in=
t named =3D 0;
+    for (int i =3D 0; i < p->size; i++)
+    {
+        nam=
ed +=3D p->list[i]=2Ecommon_name !=3D NULL;
+    }
+    assert_int_equal(na=
med, 3);
+
+    struct in6_addr r6;
+    assert_int_equal(ifconfig_pool_acq=
uire(p, NULL, NULL, &r6, "bob"), 2);
+    assert_ip6_equal(r6, "2001:db8::3=
");
+
+    ifconfig_pool_free(p);
+}
+
+static void
+test_persist_read_dual=
_stack(void **state)
+{
+    const struct persist_state *s =3D *state;
+   =
 write_file(s->filename,
+               "alice,10=2E8=2E0=2E4,2001:db8::1\=
n" /* matching offsets */
+               "bob,10=2E8=2E0=2E8,2001:db8::5\n=
"   /* mismatch: IPv4 wins */
+               "carol,10=2E9=2E0=2E0,2001:db=
8::3\n" /* IPv4 out of range: IPv6 used */
+               "dave,bogus,2001=
:db8::4\n"     /* IPv4 invalid: IPv6 used */
+               "erin,,2001:db=
8::5\n"          /* IPv6 only */
+    );
+
+    struct ifconfig_pool *p =3D=

+        ifconfig_pool_init(true, IFCONFIG_POOL_30NET, IP4(10, 8, 0, 4), I=
P4(10, 8, 0, 255), false,
+                           true, ip6("2001:db8::=
"), 64);
+    read_pool_file(p, s->filename, 600);
+
+    assert_string_equ=
al(p->list[0]=2Ecommon_name, "alice");
+    assert_string_equal(p->list[1]=
=2Ecommon_name, "bob");
+    assert_string_equal(p->list[2]=2Ecommon_name, =
"carol");
+    assert_string_equal(p->list[3]=2Ecommon_name, "dave");
+    =
assert_string_equal(p->list[4]=2Ecommon_name, "erin");
+
+    ifconfig_pool=
_free(p);
+}
+
+static void
+test_persist_read_duplicate_entries(void **sta=
te)
+{
+    const struct persist_state *s =3D *state;
+    write_file(s->fi=
lename, "alice,10=2E8=2E0=2E1,\n"
+                            "bob,10=2E8=
=2E0=2E1,\n"); /* later entry overwrites earlier */
+
+    struct ifconfig_=
pool *p =3D pool_v4(IFCONFIG_POOL_INDIV, IP4(10, 8, 0, 1), IP4(10, 8, 0, 10=
),
+                                      false);
+    read_pool_file(p, s-=
>filename, 600);
+    assert_string_equal(p->list[0]=2Ecommon_name, "bob");=

+    ifconfig_pool_free(p);
+}
+
+static void
+test_persist_read_fixed(voi=
d **state)
+{
+    const struct persist_state *s =3D *state;
+    write_fil=
e(s->filename, "alice,10=2E8=2E0=2E1,\n"
+                            "bob,=
10=2E8=2E0=2E3,\n");
+
+    struct ifconfig_pool *p =3D pool_v4(IFCONFIG_PO=
OL_INDIV, IP4(10, 8, 0, 1), IP4(10, 8, 0, 4),
+                            =
          false);
+    /* refresh_freq 0: entries are fixed */
+    read_po=
ol_file(p, s->filename, 0);
+
+    assert_true(p->list[0]=2Efixed);
+    as=
sert_false(p->list[1]=2Efixed);
+    assert_true(p->list[2]=2Efixed);
+    =
assert_false(p->list[3]=2Efixed);
+
+    /* other clients never get the fix=
ed addresses */
+    assert_int_equal(ifconfig_pool_acquire(p, NULL, NULL, =
NULL, "x"), 1);
+    assert_int_equal(ifconfig_pool_acquire(p, NULL, NULL, =
NULL, "y"), 3);
+    assert_int_equal(ifconfig_pool_acquire(p, NULL, NULL, =
NULL, "z"), -1);
+
+    /* but the owner does */
+    assert_int_equal(ifco=
nfig_pool_acquire(p, NULL, NULL, NULL, "bob"), 2);
+    assert_int_equal(if=
config_pool_acquire(p, NULL, NULL, NULL, "alice"), 0);
+
+    ifconfig_pool=
_free(p);
+}
+
+static void
+test_persist_read_missing_file(void **state)
+=
{
+    const struct persist_state *s =3D *state;
+    platform_unlink(s->fi=
lename);
+
+    struct ifconfig_pool *p =3D pool_v4(IFCONFIG_POOL_INDIV, IP=
4(10, 8, 0, 1), IP4(10, 8, 0, 4),
+                                      fa=
lse);
+    /* read only: file cannot be opened */
+    struct ifconfig_pool=
_persist *persist =3D ifconfig_pool_persist_init(s->filename, 0);
+    asse=
rt_non_null(persist);
+    ifconfig_pool_read(persist, p);
+    assert_fals=
e(ifconfig_pool_write_trigger(persist));
+    ifconfig_pool_persist_close(p=
ersist);
+
+    for (int i =3D 0; i < p->size; i++)
+    {
+        assert_=
null(p->list[i]=2Ecommon_name);
+    }
+
+    /* NULL arguments are ignored=
 */
+    ifconfig_pool_read(NULL, p);
+    ifconfig_pool_write(NULL, p);
+ =
   ifconfig_pool_persist_close(NULL);
+
+    ifconfig_pool_free(p);
+}
+
+s=
tatic void
+test_persist_write(void **state)
+{
+    const struct persist_s=
tate *s =3D *state;
+    platform_unlink(s->filename);
+
+    struct ifconf=
ig_pool *p =3D
+        ifconfig_pool_init(true, IFCONFIG_POOL_30NET, IP4(1=
0, 8, 0, 4), IP4(10, 8, 0, 255), false,
+                           true, i=
p6("2001:db8::"), 64);
+    assert_int_equal(ifconfig_pool_acquire(p, NULL,=
 NULL, NULL, "alice"), 0);
+    assert_int_equal(ifconfig_pool_acquire(p, N=
ULL, NULL, NULL, NULL), 1);
+    assert_int_equal(ifconfig_pool_acquire(p, =
NULL, NULL, NULL, "carol"), 2);
+    assert_int_equal(ifconfig_pool_acquire=
(p, NULL, NULL, NULL, "dave"), 3);
+    /* soft released clients are still =
written, hard released are not */
+    ifconfig_pool_release(p, 2, false);
=
+    ifconfig_pool_release(p, 3, true);
+
+    struct ifconfig_pool_persist=
 *persist =3D ifconfig_pool_persist_init(s->filename, 600);
+    ifconfig_p=
ool_write(persist, p);
+    ifconfig_pool_persist_close(persist);
+
+    as=
sert_string_equal(read_file(s->filename), "alice,10=2E8=2E0=2E4,2001:db8::1=
\n"
+                                                "carol,10=2E8=2E0=2E12=
,2001:db8::3\n");
+
+    /* round trip */
+    struct ifconfig_pool *p2 =3D=

+        ifconfig_pool_init(true, IFCONFIG_POOL_30NET, IP4(10, 8, 0, 4), I=
P4(10, 8, 0, 255), false,
+                           true, ip6("2001:db8::=
"), 64);
+    read_pool_file(p2, s->filename, 600);
+    for (int i =3D 0; =
i < p->size; i++)
+    {
+        if (i =3D=3D 0 || i =3D=3D 2)
+        {
=
+            assert_string_equal(p2->list[i]=2Ecommon_name, p->list[i]=2Eco=
mmon_name);
+        }
+        else
+        {
+            assert_null(p2=
->list[i]=2Ecommon_name);
+        }
+    }
+
+    /* writing again replace=
s the old content */
+    ifconfig_pool_release(p, 0, true);
+    persist =
=3D ifconfig_pool_persist_init(s->filename, 600);
+    ifconfig_pool_write(=
persist, p);
+    ifconfig_pool_persist_close(persist);
+    assert_string_=
equal(read_file(s->filename), "carol,10=2E8=2E0=2E12,2001:db8::3\n");
+
+  =
  ifconfig_pool_free(p2);
+    ifconfig_pool_free(p);
+}
+
+static void
+te=
st_persist_write_single_stack(void **state)
+{
+    const struct persist_st=
ate *s =3D *state;
+
+    struct ifconfig_pool *p =3D pool_v4(IFCONFIG_POOL=
_INDIV, IP4(10, 8, 0, 1), IP4(10, 8, 0, 4),
+                              =
        false);
+    ifconfig_pool_acquire(p, NULL, NULL, NULL, "alice");
+=
    struct ifconfig_pool_persist *persist =3D ifconfig_pool_persist_init(s-=
>filename, 600);
+    ifconfig_pool_write(persist, p);
+    ifconfig_pool_p=
ersist_close(persist);
+    assert_string_equal(read_file(s->filename), "al=
ice,10=2E8=2E0=2E1,\n");
+    ifconfig_pool_free(p);
+
+    p =3D pool_v6("=
2001:db8::100", 64);
+    ifconfig_pool_acquire(p, NULL, NULL, NULL, "bob")=
;
+    persist =3D ifconfig_pool_persist_init(s->filename, 600);
+    ifcon=
fig_pool_write(persist, p);
+    ifconfig_pool_persist_close(persist);
+   =
 assert_string_equal(read_file(s->filename), "bob,,2001:db8::100\n");
+    =
ifconfig_pool_free(p);
+}
+
+static void
+test_persist_write_readonly(void =
**state)
+{
+    const struct persist_state *s =3D *state;
+    write_file(=
s->filename, "old,10=2E8=2E0=2E1,\n");
+
+    struct ifconfig_pool *p =3D p=
ool_v4(IFCONFIG_POOL_INDIV, IP4(10, 8, 0, 1), IP4(10, 8, 0, 4),
+          =
                            false);
+    ifconfig_pool_acquire(p, NULL, NUL=
L, NULL, "alice");
+
+    /* refresh_freq 0 opens the file read only, nothi=
ng is written */
+    struct ifconfig_pool_persist *persist =3D ifconfig_po=
ol_persist_init(s->filename, 0);
+    ifconfig_pool_write(persist, p);
+   =
 assert_false(ifconfig_pool_write_trigger(persist));
+    ifconfig_pool_per=
sist_close(persist);
+    assert_string_equal(read_file(s->filename), "old,=
10=2E8=2E0=2E1,\n");
+
+    ifconfig_pool_free(p);
+}
+
+static void
+test_=
persist_write_trigger(void **state)
+{
+    const struct persist_state *s =
=3D *state;
+
+    now =3D 10000;
+    struct ifconfig_pool_persist *persis=
t =3D ifconfig_pool_persist_init(s->filename, 60);
+    /* first trigger fi=
res immediately, then only after refresh_freq */
+    assert_true(ifconfig_=
pool_write_trigger(persist));
+    assert_false(ifconfig_pool_write_trigger=
(persist));
+    now +=3D 59;
+    assert_false(ifconfig_pool_write_trigger=
(persist));
+    now +=3D 1;
+    assert_true(ifconfig_pool_write_trigger(p=
ersist));
+    assert_false(ifconfig_pool_write_trigger(persist));
+    ifc=
onfig_pool_persist_close(persist);
+}
+
+#define PERSIST_TEST(t) cmocka_uni=
t_test_setup_teardown(t, persist_setup, persist_teardown)
+
+int
+pool_test=
s_run(void)
+{
+    const struct CMUnitTest tests[] =3D {
+        cmocka_u=
nit_test(test_verify_range),
+        cmocka_unit_test(test_init_30net),
+ =
       cmocka_unit_test(test_init_indiv),
+#ifndef _MSC_VER
+        cmocka=
_unit_test(test_init_invalid_range),
+#endif
+        cmocka_unit_test(test=
_init_ipv6),
+        cmocka_unit_test(test_init_dual_stack),
+        cmoc=
ka_unit_test(test_free_null),
+        cmocka_unit_test(test_acquire_30net)=
,
+        cmocka_unit_test(test_acquire_indiv),
+        cmocka_unit_test(=
test_acquire_null_outputs),
+        cmocka_unit_test(test_acquire_ipv6),
+=
        cmocka_unit_test(test_acquire_dual_stack),
+        cmocka_unit_tes=
t(test_release_invalid),
+        cmocka_unit_test(test_release_duplicate_c=
n),
+        cmocka_unit_test(test_release_soft_sticky),
+        cmocka_un=
it_test(test_release_hard),
+        cmocka_unit_test(test_release_lru),
+ =
       cmocka_unit_test(test_exhaust_and_refill),
+        PERSIST_TEST(tes=
t_persist_read_v4),
+        PERSIST_TEST(test_persist_read_indiv),
+      =
  PERSIST_TEST(test_persist_read_v6),
+        PERSIST_TEST(test_persist_re=
ad_dual_stack),
+        PERSIST_TEST(test_persist_read_duplicate_entries),=

+        PERSIST_TEST(test_persist_read_fixed),
+        PERSIST_TEST(test=
_persist_read_missing_file),
+        PERSIST_TEST(test_persist_write),
+  =
      PERSIST_TEST(test_persist_write_single_stack),
+        PERSIST_TEST(=
test_persist_write_readonly),
+        PERSIST_TEST(test_persist_write_trig=
ger),
+    };
+
+    return cmocka_run_group_tests_name("pool", tests, NULL=
, NULL);
+}
diff --git a/tests/unit_tests/openvpn/test_pool=2Eh b/tests/uni=
t_tests/openvpn/test_pool=2Eh
new file mode 100644
index 0000000=2E=2Efe298=
50
--- /dev/null
+++ b/tests/unit_tests/openvpn/test_pool=2Eh
@@ -0,0 +1,30=
 @@
+/*
+ *  OpenVPN -- An application to securely tunnel IP networks
+ *  =
           over a single UDP port, with support for SSL/TLS-based
+ *      =
       session authentication and key exchange,
+ *             packet encr=
yption, packet authentication, and
+ *             packet compression=2E
+ =
*
+ *  Copyright (C) 2026 OpenVPN Inc <sales@openvpn=2Enet>
+ *
+ *  This p=
rogram is free software; you can redistribute it and/or modify
+ *  it unde=
r the terms of the GNU General Public License version 2
+ *  as published b=
y the Free Software Foundation=2E
+ *
+ *  This program is distributed in t=
he hope that it will be useful,
+ *  but WITHOUT ANY WARRANTY; without even=
 the implied warranty of
+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR P=
URPOSE=2E  See the
+ *  GNU General Public License for more details=2E
+ *
=
+ *  You should have received a copy of the GNU General Public License alon=
g
+ *  with this program; if not, see <https://www=2Egnu=2Eorg/licenses/>=
=2E
+ */
+
+#ifndef TEST_POOL_H
+#define TEST_POOL_H
+
+/** Runs the ifconf=
ig pool tests as their own test group
+ *  @return the number of failed tes=
ts */
+int pool_tests_run(void);
+
+#endif /* TEST_POOL_H */

-- 
To view, =
visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2465?usp=3Demail
To unsubs=
cribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2En=
et/settings?usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Project: op=
envpn
Gerrit-Branch: master
Gerrit-Change-Id: Ic9998b21e0ff24652fd7ee5cf983=
cfd2c335cc61
Gerrit-Change-Number: 2465
Gerrit-PatchSet: 3
Gerrit-Owner: Fr=
ank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne Schwabe <ar=
ne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Es=
ourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eor=
g>

--7IESA3u50B0=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Frank Lichtenheld <strong>upl=
oaded patch set #3</strong> to this change=2E</p><p><a href=3D"https://gerr=
it=2Eopenvpn=2Enet/c/openvpn/+/2465?usp=3Demail">View Change</a></p><pre cl=
ass=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-=
wrap;">pool: replace IFCONFIG_POOL_TEST with a unit test<br><br>ifconfig_po=
ol_test() could only be enabled by editing pool=2Eh and then<br>ran in init=
_static() instead of OpenVPN itself=2E It no longer compiled,<br>since it s=
till called ifconfig_pool_init() and ifconfig_pool_release()<br>with outdat=
ed arguments, and it only printed the assigned addresses<br>without checkin=
g them=2E<br><br>Remove it and add cmocka unit tests for pool=2Ec=2E They a=
re built into<br>test_misc to avoid another test runner, but run as their o=
wn &quot;pool&quot;<br>test group=2E They cover:<br>- ifconfig_pool_verify_=
range() and the range check in<br>  ifconfig_pool_init()<br>- pool setup fo=
r IPv4 (30net and individual addresses), IPv6 and<br>  dual stack pools, in=
cluding the skipping of the all-zero IPv6 host<br>  address and the pool si=
ze warnings<br>- acquiring addresses, including a full pool and NULL output=
s<br>- the slot selection on reacquire: the first free slot in<br>  duplica=
te_cn mode, otherwise the client&#39;s previous slot or the slot<br>  relea=
sed earliest, and hard releases forgetting the client<br>- reading and writ=
ing the ifconfig-pool-persist file, including<br>  invalid and out of range=
 entries, IPv4/IPv6 offset mismatches,<br>  fixed (read only) mode and the =
write trigger<br><br>getaddr() and get_ipv6_addr() are replaced by inet_pto=
n() based stubs<br>in the new mock_resolve=2Ec to avoid pulling in resolve=
=2Ec and its<br>dependencies=2E<br><br>Change-Id: Ic9998b21e0ff24652fd7ee5c=
f983cfd2c335cc61<br>Signed-off-by: Frank Lichtenheld &lt;frank@lichtenheld=
=2Ecom&gt;<br>---<br>M CMakeLists=2Etxt<br>M src/openvpn/init=2Ec<br>M src/=
openvpn/pool=2Ec<br>M src/openvpn/pool=2Eh<br>M tests/unit_tests/openvpn/Ma=
kefile=2Eam<br>A tests/unit_tests/openvpn/mock_resolve=2Ec<br>M tests/unit_=
tests/openvpn/test_misc=2Ec<br>A tests/unit_tests/openvpn/test_pool=2Ec<br>=
A tests/unit_tests/openvpn/test_pool=2Eh<br>9 files changed, 1,215 insertio=
ns(+), 97 deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-fam=
ily: monospace,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eo=
penvpn=2Enet:29418/openvpn refs/changes/65/2465/3</pre><pre style=3D"font-f=
amily: monospace,monospace; white-space: pre-wrap;"><span>diff --git a/CMak=
eLists=2Etxt b/CMakeLists=2Etxt</span><br><span>index 97aa81b=2E=2E4c3d5fc =
100644</span><br><span>--- a/CMakeLists=2Etxt</span><br><span>+++ b/CMakeLi=
sts=2Etxt</span><br><span>@@ -875,9 +875,16 @@</span><br><span> </span><br>=
<span>     target_sources(test_misc PRIVATE</span><br><span>         tests/=
unit_tests/openvpn/mock_get_random=2Ec</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+        tests/unit_tests/openvpn/mock_resolve=2Ec</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+        tests/unit_tests/o=
penvpn/test_pool=2Ec</span><br><span>         tests/unit_tests/openvpn/test=
_schedule=2Ec</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  src/openvpn/fdmisc=2Ec</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+        src/openvpn/interval=2Ec</span><br><span>         src/openvpn/=
options_util=2Ec</span><br><span>         src/openvpn/otime=2Ec</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+        src/openvpn/pool=2Ec</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+        src/openvpn/so=
cket_util=2Ec</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  src/openvpn/status=2Ec</span><br><span>         src/openvpn/ssl_util=2Ec<=
/span><br><span>         src/openvpn/list=2Ec</span><br><span>         src/=
openvpn/session_id=2Ec</span><br><span>diff --git a/src/openvpn/init=2Ec b/=
src/openvpn/init=2Ec</span><br><span>index fdb26ab=2E=2E8a4f150 100644</spa=
n><br><span>--- a/src/openvpn/init=2Ec</span><br><span>+++ b/src/openvpn/in=
it=2Ec</span><br><span>@@ -847,11 +847,6 @@</span><br><span> </span><br><sp=
an>     init_ssl_lib();</span><br><span> </span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-#ifdef IFCONFIG_POOL_TEST</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-    ifconfig_pool_test(0x0A010004, 0x0A0100FF);</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-    return false;</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-#endif</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-</span><br><span> #ifdef TIME_TEST</span><b=
r><span>     time_test();</span><br><span>     return false;</span><br><spa=
n>diff --git a/src/openvpn/pool=2Ec b/src/openvpn/pool=2Ec</span><br><span>=
index 9ee7601=2E=2Ee4fc082 100644</span><br><span>--- a/src/openvpn/pool=2E=
c</span><br><span>+++ b/src/openvpn/pool=2Ec</span><br><span>@@ -726,87 +72=
6,3 @@</span><br><span>         status_flush(persist-&gt;file);</span><br><=
span>     }</span><br><span> }</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-/*</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">- * TESTING ONLY</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">- */</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#=
ifdef IFCONFIG_POOL_TEST</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#define DUP_CN</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-void</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-ifconfig_pool_test(in_addr_t start, in_addr_t end)</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-{</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-    struct gc_arena gc =3D gc_new();</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-    struct ifconfig_pool *p =3D ifconfi=
g_pool_init(IFCONFIG_POOL_30NET, start, end);</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-    /*struct ifconfig_pool *p =3D ifconfig_pool_ini=
t (IFCONFIG_POOL_INDIV, start, end);*/</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-    ifconfig_pool_handle array[256];</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    int i;</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
    CLEAR(array);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-    msg(M_INFO | M_NOPREF=
IX, &quot;************ 1&quot;);</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-    for (i =3D 0; i &lt; (int)SIZE(array); ++i)</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-    {</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-        char *cn;</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-        ifconfig_pool_handle h;</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-        in_addr_t local, remote;</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-        char buf[256];</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-        snprintf(buf, sizeof(buf), &=
quot;common-name-%d&quot;, i);</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-#ifdef DUP_CN</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-        cn =3D NULL;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
#else</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        cn =3D b=
uf;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#endif</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-        h =3D ifconfig_pool_acqui=
re(p, &amp;local, &amp;remote, NULL, cn);</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-        if (h &lt; 0)</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-        {</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-            break;</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-        }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-       =
 msg(M_INFO | M_NOPREFIX, &quot;IFCONFIG_POOL TEST pass 1: l=3D%s r=3D%s cn=
=3D%s&quot;,</span><br><span style=3D"color: hsl(0, 100%, 40%);">-         =
   print_in_addr_t(local, 0, &amp;gc), print_in_addr_t(remote, 0, &amp;gc),=
 cn ? cn : &quot;[NULL]&quot;);</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-        array[i] =3D h;</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-    }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-    msg(M_INFO | M_NOPREF=
IX, &quot;************* 2&quot;);</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-    for (i =3D (int)SIZE(array) / 16; i &lt; (int)SIZE(array) /=
 8; ++i)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    {</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-        msg(M_INFO, &quot;Att=
empt to release %d cn=3D%s&quot;, array[i], p-&gt;list[i]=2Ecommon_name);</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-        if (!ifconfig_p=
ool_release(p, array[i]))</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-        {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        =
    break;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        }</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-        msg(M_INFO, &qu=
ot;Succeeded&quot;);</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
   }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-    CLEAR(array);</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-    msg(M_INFO | M_NOPREFIX, &quot;**************** 3&quot;);</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-    for (i =3D 0; i &lt=
; (int)SIZE(array); ++i)</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-    {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        char =
*cn;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        ifconfig_=
pool_handle h;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-       =
 in_addr_t local, remote;</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-        char buf[256];</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-        snprintf(buf, sizeof(buf), &quot;common-name-%d&quot;, i + 24)=
;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#ifdef DUP_CN</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-        cn =3D NULL;</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-#else</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-        cn =3D buf;</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-#endif</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-        h =3D ifconfig_pool_acquire(p, &amp;local, &amp;re=
mote, NULL, cn);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-     =
   if (h &lt; 0)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-     =
   {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            break=
;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        }</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-        msg(M_INFO | M_NOPREFIX,=
 &quot;IFCONFIG_POOL TEST pass 3: l=3D%s r=3D%s cn=3D%s&quot;,</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-            print_in_addr_t(local,=
 0, &amp;gc), print_in_addr_t(remote, 0, &amp;gc), cn ? cn : &quot;[NULL]&q=
uot;);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        array[i=
] =3D h;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    }</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-    ifconfig_pool_free(p);</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    gc_free(&amp;gc);</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-}</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#endif /*=
 ifdef IFCONFIG_POOL_TEST */</span><br><span>diff --git a/src/openvpn/pool=
=2Eh b/src/openvpn/pool=2Eh</span><br><span>index e2d3f82=2E=2Ee16bd8c 1006=
44</span><br><span>--- a/src/openvpn/pool=2Eh</span><br><span>+++ b/src/ope=
nvpn/pool=2Eh</span><br><span>@@ -23,8 +23,6 @@</span><br><span> #ifndef PO=
OL_H</span><br><span> #define POOL_H</span><br><span> </span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-/*#define IFCONFIG_POOL_TEST*/</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span> #include &quot;=
basic=2Eh&quot;</span><br><span> #include &quot;status=2Eh&quot;</span><br>=
<span> </span><br><span>@@ -96,9 +94,4 @@</span><br><span> </span><br><span=
> void ifconfig_pool_write(struct ifconfig_pool_persist *persist, const str=
uct ifconfig_pool *pool);</span><br><span> </span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-#ifdef IFCONFIG_POOL_TEST</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-void ifconfig_pool_test(in_addr_t start, in_addr_=
t end);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-#endif</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-</span><br><span> #endif /* ifndef POOL_H */</span=
><br><span>diff --git a/tests/unit_tests/openvpn/Makefile=2Eam b/tests/unit=
_tests/openvpn/Makefile=2Eam</span><br><span>index de498d2=2E=2E9768b0f 100=
644</span><br><span>--- a/tests/unit_tests/openvpn/Makefile=2Eam</span><br>=
<span>+++ b/tests/unit_tests/openvpn/Makefile=2Eam</span><br><span>@@ -405,=
13 +405,20 @@</span><br><span> misc_testdriver_LDFLAGS =3D @TEST_LDFLAGS@</=
span><br><span> </span><br><span> misc_testdriver_SOURCES =3D test_misc=2Ec=
 \</span><br><span style=3D"color: hsl(120, 100%, 40%);">+	test_pool=2Ec te=
st_pool=2Eh \</span><br><span> 	test_schedule=2Ec test_schedule=2Eh \</span=
><br><span> 	mock_msg=2Ec test_common=2Eh  \</span><br><span> 	mock_get_ran=
dom=2Ec \</span><br><span style=3D"color: hsl(120, 100%, 40%);">+	mock_reso=
lve=2Ec \</span><br><span> 	$(top_srcdir)/src/compat/compat-strlcpy=2Ec \</=
span><br><span> 	$(top_srcdir)/src/openvpn/buffer=2Ec \</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+	$(top_srcdir)/src/openvpn/fdmisc=2Ec \=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+	$(top_srcdir)/src/=
openvpn/interval=2Ec \</span><br><span> 	$(top_srcdir)/src/openvpn/options_=
util=2Ec \</span><br><span style=3D"color: hsl(120, 100%, 40%);">+	$(top_sr=
cdir)/src/openvpn/pool=2Ec \</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+	$(top_srcdir)/src/openvpn/socket_util=2Ec \</span><br><span> 	$(t=
op_srcdir)/src/openvpn/ssl_util=2Ec \</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+	$(top_srcdir)/src/openvpn/status=2Ec \</span><br><span> =
	$(top_srcdir)/src/openvpn/win32-util=2Ec \</span><br><span> 	$(top_srcdir)=
/src/openvpn/platform=2Ec \</span><br><span> 	$(top_srcdir)/src/openvpn/lis=
t=2Ec \</span><br><span>diff --git a/tests/unit_tests/openvpn/mock_resolve=
=2Ec b/tests/unit_tests/openvpn/mock_resolve=2Ec</span><br><span>new file m=
ode 100644</span><br><span>index 0000000=2E=2Ea99e014</span><br><span>--- /=
dev/null</span><br><span>+++ b/tests/unit_tests/openvpn/mock_resolve=2Ec</s=
pan><br><span>@@ -0,0 +1,70 @@</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+/*</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  Op=
enVPN -- An application to securely tunnel IP networks</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+ *             over a single UDP port, w=
ith support for SSL/TLS-based</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+ *             session authentication and key exchange,</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+ *             packet encrypt=
ion, packet authentication, and</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+ *             packet compression=2E</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+ *  Copyright (C) 2026 OpenVPN Inc &lt;sales@openvpn=2Enet&gt;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+ *  This program is free software; yo=
u can redistribute it and/or modify</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+ *  it under the terms of the GNU General Public License ve=
rsion 2</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  as publi=
shed by the Free Software Foundation=2E</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+ *  This program is distributed in the hope that it will be useful,</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  but WITHOUT ANY WARR=
ANTY; without even the implied warranty of</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURP=
OSE=2E  See the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  =
GNU General Public License for more details=2E</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+ *  You should have received a copy of the GNU General Public Lic=
ense along</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  with =
this program; if not, see &lt;https://www=2Egnu=2Eorg/licenses/&gt;=2E</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+/* Stubs for the name resolution functions in resolve=2Ec, =
for tests that only</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
 * deal with numeric addresses=2E They avoid pulling in resolve=2Ec with al=
l its</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * dependencie=
s=2E Do not link this together with resolve=2Ec=2E */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+#ifdef HAVE_CONFIG_H</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+#include &quot;config=2Eh&quot;</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+#endif</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#inc=
lude &quot;syshead=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &=
quot;resolve=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+in_addr_t</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+getaddr(unsigned int flags=
, const char *hostname, int resolve_retry_seconds, bool *succeeded,</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        struct signal_info =
*sig_info)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    struct in_addr addr;</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (inet_pton(AF_I=
NET, hostname, &amp;addr) !=3D 1)</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
        if (succeeded)</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
     *succeeded =3D false;</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     return 0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (succeeded)<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+        *succeeded =3D true;</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    return (flags &amp; GETADDR_HOST_OR=
DER) ? ntohl(addr=2Es_addr) : addr=2Es_addr;</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+bool</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+get_ipv6_addr(const char *h=
ostname, struct in6_addr *network, unsigned int *netbits,</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+              msglvl_t msglevel)</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    /* like the real function, allow NULL=
 to only validate the address */</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    struct in6_addr addr;</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    if (inet_pton(AF_INET6, hostname, &amp;addr) !=3D 1)=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        return false;</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    if (network)</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+        *network =3D addr;</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    return true;</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+}</span><br><span>diff --git a/tests/unit_tests/openvpn/test_misc=2Ec b/=
tests/unit_tests/openvpn/test_misc=2Ec</span><br><span>index aea40f0=2E=2E0=
366336 100644</span><br><span>--- a/tests/unit_tests/openvpn/test_misc=2Ec<=
/span><br><span>+++ b/tests/unit_tests/openvpn/test_misc=2Ec</span><br><spa=
n>@@ -45,6 +45,7 @@</span><br><span> #include &quot;win32-util=2Eh&quot;</s=
pan><br><span> #endif</span><br><span> #include &quot;test_schedule=2Eh&quo=
t;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;te=
st_pool=2Eh&quot;</span><br><span> </span><br><span> static void</span><br>=
<span> test_compat_lzo_string(void **state)</span><br><span>@@ -568,5 +569,=
8 @@</span><br><span> main(void)</span><br><span> {</span><br><span>     op=
envpn_unit_test_setup();</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-    return cmocka_run_group_tests(misc_tests, NULL, NULL);</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    int ret =3D cmocka_run_group_tests(misc_tests, N=
ULL, NULL);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ret =
+=3D pool_tests_run();</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    return ret;</span><br><span> }</span><br><span>diff --git a/tests/un=
it_tests/openvpn/test_pool=2Ec b/tests/unit_tests/openvpn/test_pool=2Ec</sp=
an><br><span>new file mode 100644</span><br><span>index 0000000=2E=2E6ad705=
0</span><br><span>--- /dev/null</span><br><span>+++ b/tests/unit_tests/open=
vpn/test_pool=2Ec</span><br><span>@@ -0,0 +1,1096 @@</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+/*</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+ *  OpenVPN -- An application to securely tunnel IP networ=
ks</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *             ov=
er a single UDP port, with support for SSL/TLS-based</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ *             session authentication and=
 key exchange,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *   =
          packet encryption, packet authentication, and</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+ *             packet compression=2E</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+ *  Copyright (C) 2026 OpenVPN Inc &lt;=
sales@openvpn=2Enet&gt;</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  This prog=
ram is free software; you can redistribute it and/or modify</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+ *  it under the terms of the GNU G=
eneral Public License version 2</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+ *  as published by the Free Software Foundation=2E</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+ *  This program is distributed in the hope that=
 it will be useful,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
 *  but WITHOUT ANY WARRANTY; without even the implied warranty of</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+ *  MERCHANTABILITY or FITNE=
SS FOR A PARTICULAR PURPOSE=2E  See the</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+ *  GNU General Public License for more details=2E</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ *  You should have received a copy of th=
e GNU General Public License along</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+ *  with this program; if not, see &lt;https://www=2Egnu=2Eo=
rg/licenses/&gt;=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
 */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+#ifdef HAVE_CONFIG_H</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+#include &quot;config=2Eh&quot;</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+#include &quot;syshead=2Eh&quot;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+#include &lt;stdio=2Eh&gt;</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+#include &lt;stdlib=2Eh&gt;</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+#include &lt;stdarg=2Eh&gt;</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+#include &lt;string=2Eh&gt;</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+#include &lt;setjmp=2Eh&gt;</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &lt;cmocka=
=2Eh&gt;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;pool=2Eh&quot;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;buffe=
r=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include=
 &quot;otime=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+#include &quot;platform=2Eh&quot;</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+#include &quot;status=2Eh&quot;</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+#include &quot;env_set=2Eh&quot;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+#include &quot;test_common=2Eh&quot;</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+#include &quot;mock_msg=2Eh&quot;</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;test_p=
ool=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+/* used by socket_util=2E=
c, but not by the code under test */</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+void</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+setenv_str(struct env_set *es, const char *name, const char *value)</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_true(0);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+voi=
d</span><br><span style=3D"color: hsl(120, 100%, 40%);">+setenv_int(struct =
env_set *es, const char *name, int value)</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    assert_true(0);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+#define IP4(a, b, c, d) ((in_addr=
_t)(((a) &lt;&lt; 24) | ((b) &lt;&lt; 16) | ((c) &lt;&lt; 8) | (d)))</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+static struct in6_addr</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ip6(const char *str)</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    struct in6_addr a;</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    assert_int_equal(inet_pton(AF_INET6, str, &amp;a), =
1);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return a;</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+static void</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+assert_ip6_equal(const struct in6_addr a, const char *expected)</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    struct in6_addr e =3D ip6(expected);<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (memcmp(&amp;=
a, &amp;e, sizeof(a)) !=3D 0)</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
    char buf[INET6_ADDRSTRLEN];</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        inet_ntop(AF_INET6, &amp;a, buf, sizeof(buf));</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        fail_msg(&quot;IPv6 =
address mismatch: got %s, expected %s&quot;, buf, expected);</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static con=
st struct in6_addr no_ipv6 =3D IN6ADDR_ANY_INIT;</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+static struct ifconfig_pool *</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+pool_v4(enum pool_type type, in_addr_t start, in_addr_t=
 end, bool duplicate_cn)</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return if=
config_pool_init(true, type, start, end, duplicate_cn, false, no_ipv6, 0);<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+static struct ifconfig_pool *</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+pool_v6(const char *base, int netbits)</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    return ifconfig_pool_init(false, IFCONFIG_=
POOL_INDIV, 0, 0, false, true, ip6(base), netbits);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* =
---------------------------------------------------------------------- */</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* ifconfig_pool_veri=
fy_range                                             */</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+/* ------------------------------------=
---------------------------------- */</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+s=
tatic void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_veri=
fy_range(void **state)</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const in_ad=
dr_t start =3D IP4(10, 1, 0, 0);</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    as=
sert_true(ifconfig_pool_verify_range(M_WARN, start, start));</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    assert_true(ifconfig_pool_veri=
fy_range(M_WARN, start, start + 100));</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    assert_true(ifconfig_pool_verify_range(M_WARN, start=
, start + IFCONFIG_POOL_MAX - 1));</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
assert_false(ifconfig_pool_verify_range(M_WARN, start, start + IFCONFIG_POO=
L_MAX));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_=
non_null(strstr(mock_msg_buf, &quot;too large&quot;));</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    /* start &gt; end, this also triggers the &quot;too lar=
ge&quot; check since</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+     * end - start wraps around */</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    assert_false(ifconfig_pool_verify_range(M_WARN, start +=
 1, start));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+/* -----------------------------------------=
----------------------------- */</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+/* ifconfig_pool_init                                         =
            */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* --=
-------------------------------------------------------------------- */</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+test_init_30net(void **state)</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    /* the classic example: 10=2E1=2E0=2E4 - 10=2E1=2E0=
=2E255 */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct=
 ifconfig_pool *p =3D pool_v4(IFCONFIG_POOL_30NET, IP4(10, 1, 0, 4), IP4(10=
, 1, 0, 255),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
                                false);</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    assert_true(p-&gt;ipv4=2Eenabled);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    assert_false(p-&gt;ipv6=2Eenable=
d);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_e=
qual(p-&gt;ipv4=2Etype, IFCONFIG_POOL_30NET);</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    assert_int_equal(p-&gt;ipv4=2Ebase, IP4(10, 1=
, 0, 4));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert=
_int_equal(p-&gt;size, 63);</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    assert_false(p-&gt;duplicate_cn);</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    ifconfig_pool_free(p);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    /* start and end not aligned to /30 boundaries */</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    p =3D pool_v4(IFCONFIG=
_POOL_30NET, IP4(10, 1, 0, 6), IP4(10, 1, 0, 13), true);</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(p-&gt;ipv4=2Ebase=
, IP4(10, 1, 0, 4));</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    /* 10=2E1=2E0=2E4/30, =2E8/30, =2E12/30 */</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    assert_int_equal(p-&gt;size, 3);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(p-&gt;duplicat=
e_cn);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ifconfig_=
pool_free(p);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* smallest possible =
pool: two /30 */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 p =3D pool_v4(IFCONFIG_POOL_30NET, IP4(10, 1, 0, 0), IP4(10, 1, 0, 7), fal=
se);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_=
equal(p-&gt;size, 2);</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    ifconfig_pool_free(p);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+test_init_indiv(void **state)</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    struct ifconfig_pool *p =3D pool_v4(IFCO=
NFIG_POOL_INDIV, IP4(10, 1, 0, 6), IP4(10, 1, 0, 13),</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                                      fal=
se);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_=
equal(p-&gt;ipv4=2Etype, IFCONFIG_POOL_INDIV);</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    assert_int_equal(p-&gt;ipv4=2Ebase, IP4(10, =
1, 0, 6));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    asser=
t_int_equal(p-&gt;size, 8);</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    ifconfig_pool_free(p);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
/* maximum size */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   p =3D pool_v4(IFCONFIG_POOL_INDIV, IP4(10, 1, 0, 0), IP4(10, 1, 0, 0) + =
IFCONFIG_POOL_MAX - 1,</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+                false);</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    assert_int_equal(p-&gt;size, IFCONFIG_POOL_MAX);</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    ifconfig_pool_free(p);</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+/* NOTE: expect_assert_failure() does not work with MSVC=2E It ca=
tches the ASSERT</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * =
by longjmp()ing out of assert_failed(), and MSVC&#39;s longjmp() unwinds th=
e</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * intervening fra=
mes through RtlUnwindEx() instead of just restoring the</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+ * registers, which faults=2E */</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+#ifndef _MSC_VER</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+test_init_invalid_range(void **state)=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    /* start &gt; end */</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    expect_assert_failure(pool_v=
4(IFCONFIG_POOL_INDIV, IP4(10, 1, 0, 10), IP4(10, 1, 0, 1), false));</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    /* too large */</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    expect_assert_failure(=
pool_v4(IFCONFIG_POOL_INDIV, IP4(10, 1, 0, 0),</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+                                  IP4(10, 1, 0, =
0) + IFCONFIG_POOL_MAX, false));</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endi=
f /* ifndef _MSC_VER */</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static void</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+test_init_ipv6(void **s=
tate)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    /* base with host part zero =
gets incremented to avoid ::0 */</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    struct ifconfig_pool *p =3D pool_v6(&quot;2001:db8::&quot;=
, 64);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_fa=
lse(p-&gt;ipv4=2Eenabled);</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    assert_true(p-&gt;ipv6=2Eenabled);</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    assert_ip6_equal(p-&gt;ipv6=2Ebase, &quot;200=
1:db8::1&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 assert_int_equal(p-&gt;size, IFCONFIG_POOL_MAX);</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    ifconfig_pool_free(p);</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    /* base not at the start of the subnet is used as-is =
*/</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    p =3D pool_v6=
(&quot;2001:db8::1000&quot;, 64);</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    assert_ip6_equal(p-&gt;ipv6=2Ebase, &quot;2001:db8::1000&=
quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_i=
nt_equal(p-&gt;size, IFCONFIG_POOL_MAX);</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    ifconfig_pool_free(p);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    /* small networks: size is limited by the end of the network *=
/</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    p =3D pool_v6(=
&quot;2001:db8::&quot;, 124);</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    assert_ip6_equal(p-&gt;ipv6=2Ebase, &quot;2001:db8::1&quot;);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equa=
l(p-&gt;size, 15);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   ifconfig_pool_free(p);</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    p =3D poo=
l_v6(&quot;2001:db8::8&quot;, 124);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    assert_ip6_equal(p-&gt;ipv6=2Ebase, &quot;2001:db8::8&q=
uot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_in=
t_equal(p-&gt;size, 8);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    ifconfig_pool_free(p);</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* n=
etwork bits inside the last 32 bits must be ignored when computing</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+     * the offset into the n=
etwork=2E 2001:db8::1:0/112 has host part 0 */</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    p =3D pool_v6(&quot;2001:db8::1:0&quot;, 112=
);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_ip6_eq=
ual(p-&gt;ipv6=2Ebase, &quot;2001:db8::1:1&quot;);</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    assert_int_equal(p-&gt;size, 65535);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    ifconfig_pool_free(=
p);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    p =3D pool_v6(&quot;2001:db8::f=
fff:fff0&quot;, 124);</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    assert_ip6_equal(p-&gt;ipv6=2Ebase, &quot;2001:db8::ffff:fff1&quot;);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equa=
l(p-&gt;size, 15);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   ifconfig_pool_free(p);</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* netbit=
s &lt; 112: always the maximum size */</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    p =3D pool_v6(&quot;2001:db8::ffff:fff0&quot;, 96);<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_ip6_equal=
(p-&gt;ipv6=2Ebase, &quot;2001:db8::ffff:fff0&quot;);</span><br><span style=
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
120, 100%, 40%);">+    FILE *f =3D platform_fopen(filename, &quot;wb&quot;)=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_non_nul=
l(f);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int=
_equal(fwrite(content, 1, strlen(content), f), strlen(content));</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    int ret =3D fclose(f);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(re=
t, 0);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+static char *</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+read_file(const char *filename)</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    /* text mode: status files are written in text mode as wel=
l, which uses</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     *=
 CRLF line endings on Windows */</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    FILE *f =3D platform_fopen(filename, &quot;r&quot;);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_non_null(f);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    static char buf[4=
096];</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    size_t len=
 =3D fread(buf, 1, sizeof(buf) - 1, f);</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    buf[len] =3D &#39;\0&#39;;</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    fclose(f);</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    return buf;</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static void</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+read_pool_file(struct i=
fconfig_pool *p, const char *filename, int refresh_freq)</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    struct ifconfig_pool_persist *persist =3D ifconfig_p=
ool_persist_init(filename, refresh_freq);</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    assert_non_null(persist);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_non_null(persist-&gt;file);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(p=
ersist-&gt;fixed, refresh_freq &lt;=3D 0);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    ifconfig_pool_read(persist, p);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    ifconfig_pool_persist_close(pers=
ist);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+static void</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+test_persist_read_v4(void **state)</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    const struct persist_state *s =3D *state;</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    write_file(s-&gt;filename, &quot=
;# a comment\n&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+                            &quot;; another comment\n&quot;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+                            &quot;=
\n&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+           =
                 &quot;alice,10=2E8=2E0=2E8,\n&quot;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                            &quot;bob,10=
=2E8=2E0=2E12\r\n&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+                            &quot;carol,10=2E8=2E0=2E17,\n&quot;       =
     /* not a /30 base: rounded down */</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+                            &quot;dave,10=2E9=2E0=2E4,\=
n&quot;              /* out of range */</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+                            &quot;erin,not-an-ip,\n&quo=
t;             /* invalid */</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+                            &quot;frank\n&quot;                   =
    /* missing IP */</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+                            &quot;gina,,\n&quot;                      /* e=
mpty IP */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         =
                   &quot;harry,10=2E8=2E0=2E36,2001:db8::1\n&quot; /* IPv6 =
ignored, no v6 pool */</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+                            &quot;ivan,10=2E8=2E0=2E252,\n&quot;        =
    /* last /30 of the pool */</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+                            &quot;judy,10=2E8=2E1=2E0,\n&quot;  =
            /* first /30 after the pool */</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    );</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struc=
t ifconfig_pool *p =3D pool_v4(IFCONFIG_POOL_30NET, IP4(10, 8, 0, 4), IP4(1=
0, 8, 0, 255),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
                                 false);</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    read_pool_file(p, s-&gt;filename, 600);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    for (int i =3D 0; i &lt; p-&gt;size; i++)</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        assert_false(p-&gt;list[i]=2E=
in_use);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        ass=
ert_false(p-&gt;list[i]=2Efixed);</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    assert_null(p-&gt;list[0]=2Ecommon_name);</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    assert_string_equal(p-&gt;list[1]=2Ecommon_na=
me, &quot;alice&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    assert_string_equal(p-&gt;list[2]=2Ecommon_name, &quot;bob&quot;);<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_string_eq=
ual(p-&gt;list[3]=2Ecommon_name, &quot;carol&quot;);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_null(p-&gt;list[4]=2Ecommon_na=
me);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_null=
(p-&gt;list[5]=2Ecommon_name);</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    assert_null(p-&gt;list[6]=2Ecommon_name);</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    assert_null(p-&gt;list[7]=2Ecommon=
_name);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_s=
tring_equal(p-&gt;list[8]=2Ecommon_name, &quot;harry&quot;);</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    for (int i =3D 9; i &lt; 62; i=
++)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+        assert_null(p-&gt;list=
[i]=2Ecommon_name);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* the han=
dle is the offset in /30 units, so addresses beyond the first</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+     * pool-&gt;size addresses mu=
st still be found */</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    assert_int_equal(p-&gt;size, 63);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    assert_non_null(p-&gt;list[62]=2Ecommon_name);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_string_equal(p=
-&gt;list[62]=2Ecommon_name, &quot;ivan&quot;);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    /* clients get their persisted addresses */</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    in_addr_t local, remote;</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(ifconfig=
_pool_acquire(p, &amp;local, &amp;remote, NULL, &quot;bob&quot;), 2);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(remo=
te, IP4(10, 8, 0, 14));</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    assert_int_equal(ifconfig_pool_acquire(p, NULL, NULL, NULL, &quot;h=
arry&quot;), 8);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 assert_int_equal(ifconfig_pool_acquire(p, &amp;local, &amp;remote, NULL, &=
quot;ivan&quot;), 62);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    assert_int_equal(remote, IP4(10, 8, 0, 254));</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    /* a new client gets a slot not used by a persisted clie=
nt */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int=
_equal(ifconfig_pool_acquire(p, NULL, NULL, NULL, &quot;dave&quot;), 0);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(i=
fconfig_pool_acquire(p, NULL, NULL, NULL, &quot;erin&quot;), 4);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    ifconfig_pool_free(p);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+sta=
tic void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_persis=
t_read_indiv(void **state)</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const s=
truct persist_state *s =3D *state;</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    write_file(s-&gt;filename, &quot;alice,10=2E8=2E0=2E100,=
\n&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+           =
                 &quot;bob,10=2E8=2E0=2E99,\n&quot;   /* before the start *=
/</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                  =
          &quot;carol,10=2E8=2E0=2E109\n&quot; /* last address */</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+                            &=
quot;dave,10=2E8=2E0=2E110\n&quot;  /* after the end */</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    );</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    struct ifconfig_pool *p =3D pool_v4(IFCONFIG_POOL_INDIV, IP4(10, 8,=
 0, 100),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          =
                            IP4(10, 8, 0, 109), false);</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    read_pool_file(p, s-&gt;filename, 6=
00);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    assert_string_equal(p-&gt;list=
[0]=2Ecommon_name, &quot;alice&quot;);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    assert_string_equal(p-&gt;list[9]=2Ecommon_name, &qu=
ot;carol&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 for (int i =3D 1; i &lt; 9; i++)</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
        assert_null(p-&gt;list[i]=2Ecommon_name);</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 ifconfig_pool_free(p);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+test_persist_read_v6(void **state)</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    const struct persist_state *s =3D *state=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    write_file(s-&=
gt;filename, &quot;alice,,2001:db8::1\n&quot;</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+                            &quot;bob,,2001:db8::=
3\n&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          =
                  &quot;carol,,2001:db8:1::4\n&quot; /* different prefix */=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                   =
         &quot;dave,,2001:db8::\n&quot;     /* before the base */</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+                            &=
quot;erin,,bogus\n&quot;          /* invalid */</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+                            &quot;frank,,2001:d=
b8::10\n&quot;  /* after the end */</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+                            &quot;gina,,2001:db8::f\n&quot;=
    /* last */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    )=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    struct ifconfig_pool *p =3D pool_=
v6(&quot;2001:db8::&quot;, 124);</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    assert_int_equal(p-&gt;size, 15);</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    read_pool_file(p, s-&gt;filename, 600);<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    assert_string_equal(p-&gt;list[0]=
=2Ecommon_name, &quot;alice&quot;);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    assert_string_equal(p-&gt;list[2]=2Ecommon_name, &quot;=
bob&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    asse=
rt_string_equal(p-&gt;list[14]=2Ecommon_name, &quot;gina&quot;);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    int named =3D 0;</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    for (int i =3D 0; i &lt; =
p-&gt;size; i++)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        named +=
=3D p-&gt;list[i]=2Ecommon_name !=3D NULL;</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    assert_int_equal(named, 3);</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    struct in6_addr r6;</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    assert_int_equal(ifconfig_pool_acquire(p, NULL, NULL, &amp;r6, &q=
uot;bob&quot;), 2);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    assert_ip6_equal(r6, &quot;2001:db8::3&quot;);</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    ifconfig_pool_free(p);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static void</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+test_persist_read_dual_sta=
ck(void **state)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const struct pers=
ist_state *s =3D *state;</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    write_file(s-&gt;filename,</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+               &quot;alice,10=2E8=2E0=2E4,2001:db8::1\n&quo=
t; /* matching offsets */</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+               &quot;bob,10=2E8=2E0=2E8,2001:db8::5\n&quot;   /* mism=
atch: IPv4 wins */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
              &quot;carol,10=2E9=2E0=2E0,2001:db8::3\n&quot; /* IPv4 out of=
 range: IPv6 used */</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+               &quot;dave,bogus,2001:db8::4\n&quot;     /* IPv4 invalid: I=
Pv6 used */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
       &quot;erin,,2001:db8::5\n&quot;          /* IPv6 only */</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    );</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    struct ifconfig_pool *p =3D</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        ifconfig_pool_init(true, IFCONFIG_POOL_30NE=
T, IP4(10, 8, 0, 4), IP4(10, 8, 0, 255), false,</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+                           true, ip6(&quot;2001=
:db8::&quot;), 64);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    read_pool_file(p, s-&gt;filename, 600);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    assert_string_equal(p-&gt;list[0]=2Ecommon_name, &quot;alice&quot;=
);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_string=
_equal(p-&gt;list[1]=2Ecommon_name, &quot;bob&quot;);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_string_equal(p-&gt;list[2]=2Ec=
ommon_name, &quot;carol&quot;);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    assert_string_equal(p-&gt;list[3]=2Ecommon_name, &quot;dave=
&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_=
string_equal(p-&gt;list[4]=2Ecommon_name, &quot;erin&quot;);</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    ifconfig_pool_free(p);</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static v=
oid</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_persist_rea=
d_duplicate_entries(void **state)</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
const struct persist_state *s =3D *state;</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    write_file(s-&gt;filename, &quot;alice,10=2E8=2E0=
=2E1,\n&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
                      &quot;bob,10=2E8=2E0=2E1,\n&quot;); /* later entry ov=
erwrites earlier */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct ifconfig=
_pool *p =3D pool_v4(IFCONFIG_POOL_INDIV, IP4(10, 8, 0, 1), IP4(10, 8, 0, 1=
0),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                =
                      false);</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    read_pool_file(p, s-&gt;filename, 600);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_string_equal(p-&gt;list[0]=2Ec=
ommon_name, &quot;bob&quot;);</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    ifconfig_pool_free(p);</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+static void</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+test_persist_read_fixed(void=
 **state)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    const struct persist_sta=
te *s =3D *state;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  write_file(s-&gt;filename, &quot;alice,10=2E8=2E0=2E1,\n&quot;</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+                            &q=
uot;bob,10=2E8=2E0=2E3,\n&quot;);</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    s=
truct ifconfig_pool *p =3D pool_v4(IFCONFIG_POOL_INDIV, IP4(10, 8, 0, 1), I=
P4(10, 8, 0, 4),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
                                   false);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    /* refresh_freq 0: entries are fixed */</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    read_pool_file(p, s-&gt;=
filename, 0);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(p-&gt;lis=
t[0]=2Efixed);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    a=
ssert_false(p-&gt;list[1]=2Efixed);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    assert_true(p-&gt;list[2]=2Efixed);</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    assert_false(p-&gt;list[3]=2Efixed)=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    /* other clients never get the fi=
xed addresses */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 assert_int_equal(ifconfig_pool_acquire(p, NULL, NULL, NULL, &quot;x&quot;)=
, 1);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int=
_equal(ifconfig_pool_acquire(p, NULL, NULL, NULL, &quot;y&quot;), 3);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(ifco=
nfig_pool_acquire(p, NULL, NULL, NULL, &quot;z&quot;), -1);</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    /* but the owner does */</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    assert_int_equal(ifconfig_pool_acquire(p,=
 NULL, NULL, NULL, &quot;bob&quot;), 2);</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    assert_int_equal(ifconfig_pool_acquire(p, NULL, NU=
LL, NULL, &quot;alice&quot;), 0);</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    i=
fconfig_pool_free(p);</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+test_persist_read_missing_file(void **sta=
te)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    const struct persist_state *s =
=3D *state;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    plat=
form_unlink(s-&gt;filename);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct=
 ifconfig_pool *p =3D pool_v4(IFCONFIG_POOL_INDIV, IP4(10, 8, 0, 1), IP4(10=
, 8, 0, 4),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
                              false);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    /* read only: file cannot be opened */</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    struct ifconfig_pool_persist *=
persist =3D ifconfig_pool_persist_init(s-&gt;filename, 0);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    assert_non_null(persist);</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    ifconfig_pool_read(per=
sist, p);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert=
_false(ifconfig_pool_write_trigger(persist));</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    ifconfig_pool_persist_close(persist);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    for (int i =3D 0; i &lt; p-&gt;size; i++)<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+        assert_null(p-&gt;list[i]=
=2Ecommon_name);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    /* NULL arguments are ignored */=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ifconfig_pool_r=
ead(NULL, p);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if=
config_pool_write(NULL, p);</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    ifconfig_pool_persist_close(NULL);</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    ifconfig_pool_free(p);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+static void</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+test_persist_write(void **stat=
e)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    const struct persist_state *s =
=3D *state;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    plat=
form_unlink(s-&gt;filename);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct=
 ifconfig_pool *p =3D</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        ifconfig_pool_init(true, IFCONFIG_POOL_30NET, IP4(10, 8, 0, 4), I=
P4(10, 8, 0, 255), false,</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+                           true, ip6(&quot;2001:db8::&quot;), 64);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(i=
fconfig_pool_acquire(p, NULL, NULL, NULL, &quot;alice&quot;), 0);</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(ifconfig=
_pool_acquire(p, NULL, NULL, NULL, NULL), 1);</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    assert_int_equal(ifconfig_pool_acquire(p, NUL=
L, NULL, NULL, &quot;carol&quot;), 2);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    assert_int_equal(ifconfig_pool_acquire(p, NULL, NULL=
, NULL, &quot;dave&quot;), 3);</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    /* soft released clients are still written, hard released ar=
e not */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ifconfi=
g_pool_release(p, 2, false);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    ifconfig_pool_release(p, 3, true);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    struct ifconfig_pool_persist *persist =3D ifconfig_pool_persis=
t_init(s-&gt;filename, 600);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    ifconfig_pool_write(persist, p);</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    ifconfig_pool_persist_close(persist);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    assert_string_equal(read_file(s-&gt;filena=
me), &quot;alice,10=2E8=2E0=2E4,2001:db8::1\n&quot;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                                         =
       &quot;carol,10=2E8=2E0=2E12,2001:db8::3\n&quot;);</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    /* round trip */</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    struct ifconfig_pool *p2 =3D</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        ifconfig_pool_init(true, IFCONFIG=
_POOL_30NET, IP4(10, 8, 0, 4), IP4(10, 8, 0, 255), false,</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+                           true, ip6(=
&quot;2001:db8::&quot;), 64);</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    read_pool_file(p2, s-&gt;filename, 600);</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    for (int i =3D 0; i &lt; p-&gt;size;=
 i++)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        if (i =3D=3D 0 || i =
=3D=3D 2)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+            assert_s=
tring_equal(p2-&gt;list[i]=2Ecommon_name, p-&gt;list[i]=2Ecommon_name);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        else</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+            assert_null(p2-&gt;list[i]=2Ecommon_na=
me);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    /* writing again replaces the old content */</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    ifconfig_pool_release(p, =
0, true);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    persis=
t =3D ifconfig_pool_persist_init(s-&gt;filename, 600);</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    ifconfig_pool_write(persist, p);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    ifconfig_pool_persi=
st_close(persist);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   assert_string_equal(read_file(s-&gt;filename), &quot;carol,10=2E8=2E0=2E=
12,2001:db8::3\n&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ifconfig_p=
ool_free(p2);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if=
config_pool_free(p);</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+test_persist_write_single_stack(void **state=
)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    const struct persist_state *s =
=3D *state;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    struct ifconfig_pool *p=
 =3D pool_v4(IFCONFIG_POOL_INDIV, IP4(10, 8, 0, 1), IP4(10, 8, 0, 4),</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+                         =
             false);</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    ifconfig_pool_acquire(p, NULL, NULL, NULL, &quot;alice&quot;);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    struct ifconfig_pool_pe=
rsist *persist =3D ifconfig_pool_persist_init(s-&gt;filename, 600);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    ifconfig_pool_write(per=
sist, p);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ifconf=
ig_pool_persist_close(persist);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    assert_string_equal(read_file(s-&gt;filename), &quot;alice,=
10=2E8=2E0=2E1,\n&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    ifconfig_pool_free(p);</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    p =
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
e=3D"color: hsl(120, 100%, 40%);">+    const struct persist_state *s =3D *s=
tate;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    write_file=
(s-&gt;filename, &quot;old,10=2E8=2E0=2E1,\n&quot;);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    struct ifconfig_pool *p =3D pool_v4(IFCONFIG_POOL_INDIV,=
 IP4(10, 8, 0, 1), IP4(10, 8, 0, 4),</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+                                      false);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    ifconfig_pool_acquire(p, NUL=
L, NULL, NULL, &quot;alice&quot;);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
/* refresh_freq 0 opens the file read only, nothing is written */</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    struct ifconfig_pool_pers=
ist *persist =3D ifconfig_pool_persist_init(s-&gt;filename, 0);</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    ifconfig_pool_write(persist=
, p);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_fal=
se(ifconfig_pool_write_trigger(persist));</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    ifconfig_pool_persist_close(persist);</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    assert_string_equal(read_fi=
le(s-&gt;filename), &quot;old,10=2E8=2E0=2E1,\n&quot;);</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    ifconfig_pool_free(p);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static void</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_persist_write_tr=
igger(void **state)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const struct p=
ersist_state *s =3D *state;</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    now =3D=
 10000;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct i=
fconfig_pool_persist *persist =3D ifconfig_pool_persist_init(s-&gt;filename=
, 60);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* first =
trigger fires immediately, then only after refresh_freq */</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    assert_true(ifconfig_pool_write_=
trigger(persist));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   assert_false(ifconfig_pool_write_trigger(persist));</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    now +=3D 59;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_false(ifconfig_pool_write_trig=
ger(persist));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    n=
ow +=3D 1;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    asser=
t_true(ifconfig_pool_write_trigger(persist));</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    assert_false(ifconfig_pool_write_trigger(pers=
ist));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ifconfig_=
pool_persist_close(persist);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+#define PERSIST_TEST(t) cmoc=
ka_unit_test_setup_teardown(t, persist_setup, persist_teardown)</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+int</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+pool_tests_run(void)</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    cons=
t struct CMUnitTest tests[] =3D {</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+        cmocka_unit_test(test_verify_range),</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_init_3=
0net),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        cmock=
a_unit_test(test_init_indiv),</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+#ifndef _MSC_VER</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        cmocka_unit_test(test_init_invalid_range),</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_init_ipv6),</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(tes=
t_init_dual_stack),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
        cmocka_unit_test(test_free_null),</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+        cmocka_unit_test(test_acquire_30net),</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(te=
st_acquire_indiv),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       cmocka_unit_test(test_acquire_null_outputs),</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_acquire_ipv=
6),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        cmocka_u=
nit_test(test_acquire_dual_stack),</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        cmocka_unit_test(test_release_invalid),</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_re=
lease_duplicate_cn),</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        cmocka_unit_test(test_release_soft_sticky),</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_release_har=
d),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        cmocka_u=
nit_test(test_release_lru),</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+        cmocka_unit_test(test_exhaust_and_refill),</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        PERSIST_TEST(test_persist_re=
ad_v4),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        PERS=
IST_TEST(test_persist_read_indiv),</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        PERSIST_TEST(test_persist_read_v6),</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        PERSIST_TEST(test_persist_re=
ad_dual_stack),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
    PERSIST_TEST(test_persist_read_duplicate_entries),</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+        PERSIST_TEST(test_persist_read_f=
ixed),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        PERSI=
ST_TEST(test_persist_read_missing_file),</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+        PERSIST_TEST(test_persist_write),</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        PERSIST_TEST(test_persis=
t_write_single_stack),</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        PERSIST_TEST(test_persist_write_readonly),</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        PERSIST_TEST(test_persist_write_t=
rigger),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    };</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    return cmocka_run_group_tests_name(&q=
uot;pool&quot;, tests, NULL, NULL);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+}</span><br><span>diff --git a/tests/unit_tests/openvpn/tes=
t_pool=2Eh b/tests/unit_tests/openvpn/test_pool=2Eh</span><br><span>new fil=
e mode 100644</span><br><span>index 0000000=2E=2Efe29850</span><br><span>--=
- /dev/null</span><br><span>+++ b/tests/unit_tests/openvpn/test_pool=2Eh</s=
pan><br><span>@@ -0,0 +1,30 @@</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+/*</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  Op=
enVPN -- An application to securely tunnel IP networks</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+ *             over a single UDP port, w=
ith support for SSL/TLS-based</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+ *             session authentication and key exchange,</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+ *             packet encrypt=
ion, packet authentication, and</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+ *             packet compression=2E</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+ *  Copyright (C) 2026 OpenVPN Inc &lt;sales@openvpn=2Enet&gt;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+ *  This program is free software; yo=
u can redistribute it and/or modify</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+ *  it under the terms of the GNU General Public License ve=
rsion 2</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  as publi=
shed by the Free Software Foundation=2E</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+ *  This program is distributed in the hope that it will be useful,</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  but WITHOUT ANY WARR=
ANTY; without even the implied warranty of</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURP=
OSE=2E  See the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  =
GNU General Public License for more details=2E</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+ *  You should have received a copy of the GNU General Public Lic=
ense along</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  with =
this program; if not, see &lt;https://www=2Egnu=2Eorg/licenses/&gt;=2E</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+#ifndef TEST_POOL_H</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+#define TEST_POOL_H</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/**=
 Runs the ifconfig pool tests as their own test group</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ *  @return the number of failed tests */=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+int pool_tests_run(=
void);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+#endif /* TEST_POOL_H */</span><=
br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/open=
vpn/+/2465?usp=3Demail">change 2465</a>=2E To unsubscribe, or for help writ=
ing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?=
usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2E=
org/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://sch=
ema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/2465?usp=3Demail"/><meta itemprop=3D"name" content=3D"=
View Change"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType=
: newpatchset </div>
<div style=3D"display:none"> Gerrit-Project: openvpn <=
/div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=
=3D"display:none"> Gerrit-Change-Id: Ic9998b21e0ff24652fd7ee5cf983cfd2c335c=
c61 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2465 </div>
<=
div style=3D"display:none"> Gerrit-PatchSet: 3 </div>
<div style=3D"display=
:none"> Gerrit-Owner: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </d=
iv>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-ope=
nvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openv=
pn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=
=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>

</body></html>
--7IESA3u50B0=--


--===============2744058484446212732==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2744058484446212732==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2744058484446212732==--

