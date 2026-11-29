Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7997606A31C
	for <openvpn-devel@archiver.kernel.org>; Sun, 29 Nov 2026 14:06:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=SpwYHzsj;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=FRziOQPy;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Hx/1O3rx;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=JglNR1du
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=5TO4h5iAsvw0qUawQlxAnYeHMy2kd+nWJXCr7ldx8B4=; b=SpwYHzsj6QN5zTpfAkaxnGfKYD
	DDUpYlOb0FSvowgD6y1Db4L7yHM3AuvDB7qupSvN93BjTnZsomNbc/5FwVXjIsmIn60gUpO06ivrD
	zG8GIDwN6uWSHb77VH00Hb2uk6sCmFMXjV3+1ssmqYvBTScSRPST6oo6Xsd1z5O1SUdA=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xXfXg-000000007YM-1AbZ;
	Sun, 29 Nov 2026 14:06:12 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xXfXe-000000007YF-1KLt
 for openvpn-devel@lists.sourceforge.net;
 Sun, 29 Nov 2026 14:06:10 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=DQWSpLW3TRkZj6ekJQS/eUE/Iqrw1kn7nyZVIsF5lS4=; b=FRziOQPyZK69y4a4gyO3gZ1zD8
 aXulEYw++w3gNlB1aZXfMI3aFuRipBY2Ztm3ELxrctRpmu8ocVRlw+5vieXJMGSOc/tEHYK8n85P+
 JIT8omdw/Clh55pf1JXs7RJVR9kOovlYwzfYGYxN3j0wVVYve9J66818WUNz9SX/WchY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=DQWSpLW3TRkZj6ekJQS/eUE/Iqrw1kn7nyZVIsF5lS4=; b=Hx/1O3rxJwGBvbSp+eNfRwLxwl
 9Nh2IydIO9N0Sle1GLGk3ZkfanGKMy7HnMakiWJyoLGdhlc7Zeb1V92VYR25vp13yFuAdG/Tjmg3u
 t2Z1ui/dwRORGPOLvoa6aQ36ydqXppWLkMC3IkShaSLmfzNK23A6NgxcCgxp0kQs4N4E=;
Received: from mail-wr1-f45.google.com ([209.85.221.45])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xXfXc-000000008Qa-1jJ4 for openvpn-devel@lists.sourceforge.net;
 Sun, 29 Nov 2026 14:06:10 +0000
Received: by mail-wr1-f45.google.com with SMTP id
 ffacd0b85a97d-49465892f7bso7031776f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 29 Nov 2026 06:06:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1795961162; x=1796565962; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=DQWSpLW3TRkZj6ekJQS/eUE/Iqrw1kn7nyZVIsF5lS4=;
 b=JglNR1duGDPextss8/kj8b6iDwiLu/pPrVqFAp0j8m2KmesoXyuMb5d8Y+DAGvHONW
 Z2owXIM0aJEe9uh4oEaf5514QOvJvXk6MiRZMB5OrXu1ZrisgctdmBRrdQgrHAvN4HPq
 XWgjbK24e/MaqXJzTVYqFpYQ4ejbCtSCpeY7o7wCHt06wWy4+emMhRkLyxRAow8j76/A
 sXLBzdVInT+ygPLdBsKIiJoJ+XW7q/rf1JcUsCTBFTslO+gYxRnhRZ/jhhbKN8Pu4U3/
 4psy70xs9BpESmwO04PlKCHBtoD0Ttkq6zhh+5Do6bDfdNs04hQL2cmsik3snhZnkFFt
 8Xqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795961162; x=1796565962;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DQWSpLW3TRkZj6ekJQS/eUE/Iqrw1kn7nyZVIsF5lS4=;
 b=Zf9luDlvUkMU2Lk0tCzUwSLg0ovp5px/5wrS/0cfUUMm5QBdIY9NEUkROGIkSOAyiV
 Xo1hoMEA6k7l4gw1vw4C/EGO/xUx0w6GgX6uR6zqZhXsJnIQnr3K7o+HpnCJaM/F1l0E
 1RlwQqOxgpSGPu9xVdzA2wJxw+7qnaFqTBr1iMg5qGWfIrYx5o4YUTQdNJmmUDBn+sLh
 kyiNUkSjalQ76ZCaNAfx85X2RB93djGOgfO5YsarF6xScU+72c6Xi6VO/t44Grke/Qcx
 9SpNCLFkvc4zBrZi1VBB65jhJve1c9snLWedhIzdxReRtc1rMFG92hxDACohWBVWmk40
 5PIA==
X-Gm-Message-State: APuU4Z95XpTU1UePiN+Z9EfYym6TlHbOVpNFeZXoraz4DvgOPuDUrWoW
 6AVa4vry5FXE+tfDDR5l9BHlY086MeLlzaZ3aQRx0i/RX8+C1j4G5mZEl0ORfYN/5FWE2Sk4Zpc
 Ayr62+E+3qU4VQaw1RYRQHwF4ykSwXGOIq1JIVKhsr3g5ecL+2JIy9bE3zlTVICfIPcKJu7EfEs
 Jg2d22/A==
X-Gm-Gg: AZFdTZdnueb3mjuLgMfnDm3ErqybusQZdcAGuamLFcn4hOYnG6TzSGFWFmeRoFCOFaJ
 RVYR+QR9k1WMo1v66W47W/oXpJ5UqotXQdWit1LnJnYtGtG+YV8w+N66goEsZFOOFEVLol5z0kk
 e/RQ/lwByi+kLX19AsA6+9HRHxjXIGPpMO46Xj+ZokAP1u+MHk6SVnwgkJu3kpZOUYugQ/wcAcA
 AXQz8PgkRRQUPqftS/iXUzAu2tepYPa8dqVpUtsz0OeRAWaZkCrckRsyBeIeSO34NFfVsnhydJ/
 cc8GuqPu2paEXaD9gF5Zknk/NpY1JYBiygydu5S4WZ1vovYL9Z8s1mF7MZDMkVOP6XEGWuzvvVm
 /3R8KmWE+GNuVA8vlIsnx6Xn9/kNFYBaceiKN8gsCMWsBgj2uWwruDiPL3zYB/UoAX18GhRZ3AW
 Q2uIw1U4SscMEJNFt2su9EGRYHxiKsMQJDQY9Z+g5HagovkdJ1P8f2fcznhW7uvHxQeTfOHdECD
 STuyks7fywRdYFOuhQf5vpMFPx6rfBzoS05q3dI0F14szmY9uCM7jXNCxzAg8Hf1fgRRaqrf83B
 /yS+xY+hNB+2J1rVamOu+FSZYbEhUsRvXn0gzM4a9oCFPFLDKC4E0nyhaAUoAdUhjdxle42M9uV
 tlf1c4LMqvADzaQbKyaZLrX6DEz5E/DBN5I2w9GY8a+3QZ8+SgFThr+ZZNa9NNgHaX2dmrTyznR
 urQixN6kF89vOTXvhB
X-Received: by 2002:a5d:64c9:0:b0:491:92e5:b5c2 with SMTP id
 ffacd0b85a97d-4abb1baaaa5mr61432342f8f.15.1795961161573; 
 Sun, 29 Nov 2026 06:06:01 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab5ffcad11sm56902950f8f.0.2026.11.29.06.06.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 06:06:01 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 29 Nov 2026 14:06:00 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I6af9b27b5fd47aaf4a099823118bd4d1be9dfd12
X-Gerrit-Change-Number: 2366
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2366?usp=email>
X-Gerrit-Commit: 0238c662d589df46c9075865c290bc0fa218d868
References: <gerrit.1795961159000.I6af9b27b5fd47aaf4a099823118bd4d1be9dfd12@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk1OTYxMTU5MDAwLkk2YWY5YjI3YjVmZDQ3YWFmNGEwOTk4MjMxMThiZDRkMWJlOWRmZDEyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <98f3282f4d29dee6bfe9f5e7b8eb890425b99604-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xXfXc-000000008Qa-1jJ4
Subject: [Openvpn-devel] [S] Change in openvpn[master]: Remove the no-op
 VALGRIND_MAKE_READABLE() macro
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= via Openvpn-devel
 <openvpn-devel@lists.sourceforge.net>
Reply-To: razvanc@mailbox.org, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============3119653701147208824=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3119653701147208824==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="1Xm7spceZWs="; charset=UTF-8

--1Xm7spceZWs=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2366?usp=3Demail

to review the following change=2E
=


Change subject: Remove the no-op VALGRIND_MAKE_READABLE() macro
=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

Remove the no-op VALGR=
IND_MAKE_READABLE() macro

It has expanded to nothing in both the USE_VALGR=
IND and the default
branch since commit 7c51fe16 ("Fixed a bug in plugin=2E=
c that caused
openvpn_plugin_client_destructor_v1 to not be called =2E=2E=
=2E")=2E Drop it,
its callers and the memdbg=2Eh comment describing it=2E

=
Change-Id: I6af9b27b5fd47aaf4a099823118bd4d1be9dfd12
Signed-off-by: Razvan =
Cojocaru <razvanc@mailbox=2Eorg>
---
M src/openvpn/memdbg=2Eh
M src/openvpn=
/ssl=2Ec
M src/openvpn/ssl_openssl=2Ec
3 files changed, 0 insertions(+), 16=
 deletions(-)



  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs=
/changes/66/2366/1

diff --git a/src/openvpn/memdbg=2Eh b/src/openvpn/memdb=
g=2Eh
index 62c75ec=2E=2E0f2c5ec 100644
--- a/src/openvpn/memdbg=2Eh
+++ b/=
src/openvpn/memdbg=2Eh
@@ -28,12 +28,6 @@
  *
  * Valgrind is a great tool =
for debugging memory issues=2E
  *
- * Grep for VALGRIND_MAKE_READABLE in t=
he OpenVPN source=2E
- * Because valgrind thinks that some of the data pass=
ed from
- * OpenSSL back to OpenVPN is tainted due to being sourced
- * fro=
m uninitialized data, we need to untaint it before use --
- * otherwise we =
will get a lot of useless warnings=2E
- *
  *   valgrind --tool=3Dmemcheck =
--error-limit=3Dno --gen-suppressions=3Dyes =2E/openvpn =2E=2E=2E
  */
 
@@=
 -41,8 +35,6 @@
 #include <valgrind/memcheck=2Eh>
 #endif
 
-#define VALGRI=
ND_MAKE_READABLE(addr, len)
-
 /*
  * Force buffers to be zeroed after allo=
cation=2E
  * For debugging only=2E
diff --git a/src/openvpn/ssl=2Ec b/src/=
openvpn/ssl=2Ec
index 7793c0a=2E=2Eacdc7e5 100644
--- a/src/openvpn/ssl=2Ec=

+++ b/src/openvpn/ssl=2Ec
@@ -1323,10 +1323,6 @@
 {
     struct gc_arena g=
c =3D gc_new();
 
-    VALGRIND_MAKE_READABLE((void *)k->pre_master, sizeof=
(k->pre_master));
-    VALGRIND_MAKE_READABLE((void *)k->random1, sizeof(k-=
>random1));
-    VALGRIND_MAKE_READABLE((void *)k->random2, sizeof(k->rando=
m2));
-
     dmsg(D_SHOW_KEY_SOURCE, "%s pre_master: %s", prefix,
         =
 format_hex(k->pre_master, sizeof(k->pre_master), 0, &gc));
     dmsg(D_SHO=
W_KEY_SOURCE, "%s random1: %s", prefix,
@@ -1379,7 +1375,6 @@
     buf_clea=
r(&seed);
     free_buf(&seed);
 
-    VALGRIND_MAKE_READABLE((void *)outpu=
t, output_len);
     return ret;
 }
 
diff --git a/src/openvpn/ssl_openssl=
=2Ec b/src/openvpn/ssl_openssl=2Ec
index 03e0279=2E=2E88644c4 100644
--- a/=
src/openvpn/ssl_openssl=2Ec
+++ b/src/openvpn/ssl_openssl=2Ec
@@ -2158,8 +2=
158,6 @@
      */
     int i =3D BIO_read(bio, BPTR(buf), (int)BCAP(buf));
=
 
-    VALGRIND_MAKE_READABLE((void *)&i, sizeof(i));
-
 #ifdef BIO_DEBUG
 =
    bio_debug_data("read", bio, BPTR(buf), i, desc);
 #endif
@@ -2184,7 +21=
82,6 @@
         dmsg(D_HANDSHAKE_VERBOSE, "BIO read %s %d bytes", desc, i)=
;
         buf->len =3D i;
         ret =3D 1;
-        VALGRIND_MAKE_READA=
BLE((void *)BPTR(buf), BLEN(buf));
     }
     return ret;
 }

-- 
To view,=
 visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2366?usp=3Demail
To unsub=
scribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2E=
net/settings?usp=3Demail

Gerrit-MessageType: newchange
Gerrit-Project: ope=
nvpn
Gerrit-Branch: master
Gerrit-Change-Id: I6af9b27b5fd47aaf4a099823118bd=
4d1be9dfd12
Gerrit-Change-Number: 2366
Gerrit-PatchSet: 1
Gerrit-Owner: R=
=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: Arne Schwabe <=
arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=
=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=
=2Eorg>

--1Xm7spceZWs=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>R=C4=83zvan Cojocaru would li=
ke Arne Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2366?usp=3Demail">View Change</=
a></p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; whit=
e-space: pre-wrap;">Remove the no-op VALGRIND_MAKE_READABLE() macro<br><br>=
It has expanded to nothing in both the USE_VALGRIND and the default<br>bran=
ch since commit 7c51fe16 (&quot;Fixed a bug in plugin=2Ec that caused<br>op=
envpn_plugin_client_destructor_v1 to not be called =2E=2E=2E&quot;)=2E Drop=
 it,<br>its callers and the memdbg=2Eh comment describing it=2E<br><br>Chan=
ge-Id: I6af9b27b5fd47aaf4a099823118bd4d1be9dfd12<br>Signed-off-by: Razvan C=
ojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>---<br>M src/openvpn/memdbg=2Eh<br=
>M src/openvpn/ssl=2Ec<br>M src/openvpn/ssl_openssl=2Ec<br>3 files changed,=
 0 insertions(+), 16 deletions(-)<br><br></pre><pre class=3D"blocks" style=
=3D"font-family: monospace,monospace; white-space: pre-wrap;">git pull ssh:=
//gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/66/2366/1</pre><pre sty=
le=3D"font-family: monospace,monospace; white-space: pre-wrap;"><span>diff =
--git a/src/openvpn/memdbg=2Eh b/src/openvpn/memdbg=2Eh</span><br><span>ind=
ex 62c75ec=2E=2E0f2c5ec 100644</span><br><span>--- a/src/openvpn/memdbg=2Eh=
</span><br><span>+++ b/src/openvpn/memdbg=2Eh</span><br><span>@@ -28,12 +28=
,6 @@</span><br><span>  *</span><br><span>  * Valgrind is a great tool for =
debugging memory issues=2E</span><br><span>  *</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">- * Grep for VALGRIND_MAKE_READABLE in the OpenVPN =
source=2E</span><br><span style=3D"color: hsl(0, 100%, 40%);">- * Because v=
algrind thinks that some of the data passed from</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">- * OpenSSL back to OpenVPN is tainted due to bei=
ng sourced</span><br><span style=3D"color: hsl(0, 100%, 40%);">- * from uni=
nitialized data, we need to untaint it before use --</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">- * otherwise we will get a lot of useless w=
arnings=2E</span><br><span style=3D"color: hsl(0, 100%, 40%);">- *</span><b=
r><span>  *   valgrind --tool=3Dmemcheck --error-limit=3Dno --gen-suppressi=
ons=3Dyes =2E/openvpn =2E=2E=2E</span><br><span>  */</span><br><span> </spa=
n><br><span>@@ -41,8 +35,6 @@</span><br><span> #include &lt;valgrind/memche=
ck=2Eh&gt;</span><br><span> #endif</span><br><span> </span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-#define VALGRIND_MAKE_READABLE(addr, len)</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span> /*</s=
pan><br><span>  * Force buffers to be zeroed after allocation=2E</span><br>=
<span>  * For debugging only=2E</span><br><span>diff --git a/src/openvpn/ss=
l=2Ec b/src/openvpn/ssl=2Ec</span><br><span>index 7793c0a=2E=2Eacdc7e5 1006=
44</span><br><span>--- a/src/openvpn/ssl=2Ec</span><br><span>+++ b/src/open=
vpn/ssl=2Ec</span><br><span>@@ -1323,10 +1323,6 @@</span><br><span> {</span=
><br><span>     struct gc_arena gc =3D gc_new();</span><br><span> </span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-    VALGRIND_MAKE_READABLE((vo=
id *)k-&gt;pre_master, sizeof(k-&gt;pre_master));</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-    VALGRIND_MAKE_READABLE((void *)k-&gt;random=
1, sizeof(k-&gt;random1));</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-    VALGRIND_MAKE_READABLE((void *)k-&gt;random2, sizeof(k-&gt;random2=
));</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span> =
    dmsg(D_SHOW_KEY_SOURCE, &quot;%s pre_master: %s&quot;, prefix,</span><b=
r><span>          format_hex(k-&gt;pre_master, sizeof(k-&gt;pre_master), 0,=
 &amp;gc));</span><br><span>     dmsg(D_SHOW_KEY_SOURCE, &quot;%s random1: =
%s&quot;, prefix,</span><br><span>@@ -1379,7 +1375,6 @@</span><br><span>   =
  buf_clear(&amp;seed);</span><br><span>     free_buf(&amp;seed);</span><br=
><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-    VALGRIND_=
MAKE_READABLE((void *)output, output_len);</span><br><span>     return ret;=
</span><br><span> }</span><br><span> </span><br><span>diff --git a/src/open=
vpn/ssl_openssl=2Ec b/src/openvpn/ssl_openssl=2Ec</span><br><span>index 03e=
0279=2E=2E88644c4 100644</span><br><span>--- a/src/openvpn/ssl_openssl=2Ec<=
/span><br><span>+++ b/src/openvpn/ssl_openssl=2Ec</span><br><span>@@ -2158,=
8 +2158,6 @@</span><br><span>      */</span><br><span>     int i =3D BIO_re=
ad(bio, BPTR(buf), (int)BCAP(buf));</span><br><span> </span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    VALGRIND_MAKE_READABLE((void *)&amp;i, =
sizeof(i));</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br=
><span> #ifdef BIO_DEBUG</span><br><span>     bio_debug_data(&quot;read&quo=
t;, bio, BPTR(buf), i, desc);</span><br><span> #endif</span><br><span>@@ -2=
184,7 +2182,6 @@</span><br><span>         dmsg(D_HANDSHAKE_VERBOSE, &quot;B=
IO read %s %d bytes&quot;, desc, i);</span><br><span>         buf-&gt;len =
=3D i;</span><br><span>         ret =3D 1;</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-        VALGRIND_MAKE_READABLE((void *)BPTR(buf), BLEN=
(buf));</span><br><span>     }</span><br><span>     return ret;</span><br><=
span> }</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/2366?usp=3Demail">change 2366</a>=2E To unsubscribe, o=
r for help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=
=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"=
http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemty=
pe=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/2366?usp=3Demail"/><meta itemprop=3D"n=
ame" content=3D"View Change"/></div></div>

<div style=3D"display:none"> Ge=
rrit-MessageType: newchange </div>
<div style=3D"display:none"> Gerrit-Proj=
ect: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </di=
v>
<div style=3D"display:none"> Gerrit-Change-Id: I6af9b27b5fd47aaf4a099823=
118bd4d1be9dfd12 </div>
<div style=3D"display:none"> Gerrit-Change-Number: =
2366 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div sty=
le=3D"display:none"> Gerrit-Owner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwab=
e &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Ge=
rrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </di=
v>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-ope=
nvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--1Xm7spceZWs=--


--===============3119653701147208824==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3119653701147208824==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3119653701147208824==--

