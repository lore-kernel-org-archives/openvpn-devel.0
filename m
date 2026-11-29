Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 432DC606A31C
	for <openvpn-devel@archiver.kernel.org>; Sun, 29 Nov 2026 21:47:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ChqujTxA;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=AiHEPHLw;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=YZrVSldy;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Xpv+ccUV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bj0LZRBWhQSOsCoj1A4FOfNASCWcWbD6e0a9YeNFlrw=; b=ChqujTxAAuqx1ENSw862+T5Fr3
	rf7Y8SRamQhEzHASeD+prQXjsAhtSdNO6xn8OTA/picgcPZKxtfIjJDqp5qEWDp4NusW/sGGv7UIO
	Y1NkrQzNwInOTcXbBIxZPzk3DqL2aR+VexyqoJonYZnbT6IgTQ+Il7F81QTaYlH7/sHM=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xXmkR-000000007oJ-43ww;
	Sun, 29 Nov 2026 21:47:51 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xXmkQ-000000007o2-1BrV
 for openvpn-devel@lists.sourceforge.net;
 Sun, 29 Nov 2026 21:47:50 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=FwzrxYeMKTYl9br78GyFP81hGdiFBq8TJxZ+vvgOA+I=; b=AiHEPHLwAZS0lJc6YasShwA0dA
 JqjhyK7bATQZLf1xA4kRriDpykGlRrNWuDRJMpoexVIU9zRU3/XxkdD4V5+hPT1ZAfj4nOLOQYGoC
 NbBJ5JfoqKrmBvIiYaPgq7tSlhSud8qGUd9HgVYsEWC0YdyufMcMoVIC0MOsO1ZD+k7I=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=FwzrxYeMKTYl9br78GyFP81hGdiFBq8TJxZ+vvgOA+I=; b=YZrVSldy+m9DE5AglR17h4T/tW
 NcXHKeHhTzDtyKtz1TNGp8hJVukxpD45xYes3/ZSPznwNpWG5s4Zf4gQGh4ISDSB65jTPuYBCmAV9
 0i41iDqBVkQ8P0I92IH4RCjz7LoJUawXX9bFTzGWQrMdWCd/qVz4P+jBtWili2M3X/Dc=;
Received: from mail-wr1-f49.google.com ([209.85.221.49])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xXmkO-000000001rS-3GuU for openvpn-devel@lists.sourceforge.net;
 Sun, 29 Nov 2026 21:47:50 +0000
Received: by mail-wr1-f49.google.com with SMTP id
 ffacd0b85a97d-49412eb1474so6474667f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 29 Nov 2026 13:47:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1795988862; x=1796593662; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=FwzrxYeMKTYl9br78GyFP81hGdiFBq8TJxZ+vvgOA+I=;
 b=Xpv+ccUVZU1Fs8mNzjo1eSmL466WI09OPwIjrZKUJRQPgrMzU0V07QxmyDea7r7gPE
 pmnA02LHzc5hy8x4vpKuiYPbpB3mAaUMGNaQiDSNIc2IYwSHxkxeAOOygo6Ml9dkL+us
 S8E+miSu6ijh12Bf8U8R0HCi0ykxIbnvHmWet4yV84wTw7/i882S84dHSK6lbJC+RcKG
 qfpc07LAtwoNd/oTUDwS5p9wwhlT5jw956EzDNff/wK1I4DkpQCJTmAqIr8QIi505pR3
 BZb8jTVQUQ9VeugmaiD7F4Mv/xAfc9+xfAI9KnZPtOUcRV0r+7WvaMWghuaGMmLVM0s3
 pQfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795988862; x=1796593662;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=FwzrxYeMKTYl9br78GyFP81hGdiFBq8TJxZ+vvgOA+I=;
 b=1Lqzc2hjoYQsJQQ5zNIkcY8MIW146gb+8cV43LR5FP7Dd6aJ3KmCZ5ioTRpDia5lvH
 +6yM/UfncvS4ZWNF0oQ4In/u7BaJsWmEuO/s9KfguuYSt9SxdKaNLYQ46sGT7sc6ndsB
 kzs1g8/LziQ4w91yHwRPnpjpo056j4Bt7QpJarxdH80x7Esa0E7jjXxDdsvy9PLa+sGj
 7CQXWEiS7jYoXVmo/bC8gQ/THneIRurIbV/s/ygaZi2BYtQbdy44H3HXclkIXMfdPVm8
 Zitvzoko1US8AFK+dnmFisg4rrScoGYeROJq2Xl5TIs0c9i+UiuHfAMZXFR8lJ1mZvWX
 KRPw==
X-Gm-Message-State: APuU4Z8gbuP/4NMLZsYttwl0MZgq+G6x1PWEvGt2QDXT4mPVF/9JhUxI
 vlvUzWztixOJu9/FgxX2WGTNaun8/lS8+5Y+gd4vZhJlhswkeu2TmfEO/9VAKHoi7yv/Z8kcBDC
 62CJfGLlWqPM4J5j4UUHozCW7h3LIA4TehXGKNE0Mp6/kn0K007dpRJosV2bY9pMBlGz4
X-Gm-Gg: AZFdTZfyT4h3vUyFV3zpyB7Owim1LNXNApoKMaoCA5IHqkb6m7a140C4FNy47+M4T4D
 E6hRI1Xog3AWNFi5NRUNY7MRSy+4/bxUvMsa2X1cE+CLrKUTYDHxbVa0QBthG4hRDFepKhm+X4V
 zvBD7r/npFfPNJ5bII6GK4S8TF/L4H6qZBFXtQqVdelVh3hFItbjCoiFDgbV317B0BYUxno5FSM
 i+ufD58YT/ikqXN61abfPjYI+lqYMPBlLbFWg2zx7yG7Fn+K7sPc7JgkEeR3XdoCUQjFulr9HWk
 zSkjQh5u/+NUYhoE8h7PSXGBV0ZKoGbdMRKcfQOLQE41J3US7FPwUqJrSfQNYi6TQYeATXPKfAQ
 GopzqKqeAegJwcEtZyT/YZteSbsu//1haURpe2E7mK5cEhiHuZTZJNTP1/uwn/1ZgO3HekctJNr
 AMcWigtroIESTK6k1nawplU4gO/eNhoF+wG1xnNTUeqZJo1GqSqiqEXga/RCody512qOBXgKgM7
 4tLf3GcvK1ursWPlSiHmBVK8cHj3VhnXyg7PuXzAFxOjOxnN60VI/w2Yzlud60fWZN5rkksBBke
 HVNff+nSiCCCLcjzRhS3QC9NFxzX/WVsNOw3w+PgVrrUoWwOpYfYZgMiB2a8Nhcn7bCrw6e2c1B
 2xKk8OfQ/MnLimZUJei9zajUWTHlXjtt7cr/qa1RSgwynjQfmrBpIvhFzSI2Xp4kmIIxenk2ECu
 tcrbltyP0wGoV59kk=
X-Received: by 2002:a05:600c:468b:b0:4ab:cc03:7f60 with SMTP id
 5b1f17b1804b1-4bb8881b511mr647643395e9.18.1795988861871; 
 Sun, 29 Nov 2026 13:47:41 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb906d6a13sm521220645e9.3.2026.11.29.13.47.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 13:47:41 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 29 Nov 2026 21:47:40 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: I6af9b27b5fd47aaf4a099823118bd4d1be9dfd12
X-Gerrit-Change-Number: 2366
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2366?usp=email>
X-Gerrit-Commit: bdec6144f9aebb745d02951a156d034b981b8c37
In-Reply-To: <gerrit.1795961159000.I6af9b27b5fd47aaf4a099823118bd4d1be9dfd12@gerrit.openvpn.net>
References: <gerrit.1795961159000.I6af9b27b5fd47aaf4a099823118bd4d1be9dfd12@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk1OTYxMTU5MDAwLkk2YWY5YjI3YjVmZDQ3YWFmNGEwOTk4MjMxMThiZDRkMWJlOWRmZDEyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <93918da193f1fb9bf9b2af30847c0e8948705ade-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xXmkO-000000001rS-3GuU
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
From: "Gert Doering \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============6402841845388369742=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6402841845388369742==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="GQFbGG4OegQ="; charset=UTF-8

--GQFbGG4OegQ=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#3) to the change originally cre=
ated by R=C4=83zvan Cojocaru=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2366?usp=3Demail )

The following approvals got outdated and were removed=
:
Code-Review+2 by Gert Doering


Change subject: Remove the no-op VALGRIND=
_MAKE_READABLE() macro
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E

Remove the no-op VALGRIND_MAKE_READABLE() macro

Valgrind 3=2E3=
=2E0 removed the VALGRIND_MAKE_READABLE() client request [1]=2E
memdbg=2Eh =
has defined it as an empty macro in both the USE_VALGRIND and
the default b=
ranch since commit 7c51fe16 ("Fixed a bug in plugin=2Ec that
caused openvpn=
_plugin_client_destructor_v1 to not be called =2E=2E=2E"), so
the calls emi=
t no code=2E Drop it, its callers and the memdbg=2Eh comment
describing it=
=2E

[1] https://valgrind=2Eorg/docs/manual/dist=2Enews=2Eolder=2Ehtml

Cha=
nge-Id: I6af9b27b5fd47aaf4a099823118bd4d1be9dfd12
Signed-off-by: Razvan Coj=
ocaru <razvanc@mailbox=2Eorg>
Acked-by: Gert Doering <gert@greenie=2Emuc=2E=
de>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2366
Message-Id:=
 <20261129164306=2E12327-1-gert@greenie=2Emuc=2Ede>
URL: https://www=2Email=
-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42152=2Ehtml
Sign=
ed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M src/openvpn/memdbg=
=2Eh
M src/openvpn/ssl=2Ec
M src/openvpn/ssl_openssl=2Ec
3 files changed, 0=
 insertions(+), 16 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:2=
9418/openvpn refs/changes/66/2366/3

diff --git a/src/openvpn/memdbg=2Eh b/=
src/openvpn/memdbg=2Eh
index 62c75ec=2E=2E0f2c5ec 100644
--- a/src/openvpn/=
memdbg=2Eh
+++ b/src/openvpn/memdbg=2Eh
@@ -28,12 +28,6 @@
  *
  * Valgrind=
 is a great tool for debugging memory issues=2E
  *
- * Grep for VALGRIND_M=
AKE_READABLE in the OpenVPN source=2E
- * Because valgrind thinks that some=
 of the data passed from
- * OpenSSL back to OpenVPN is tainted due to bein=
g sourced
- * from uninitialized data, we need to untaint it before use --
=
- * otherwise we will get a lot of useless warnings=2E
- *
  *   valgrind -=
-tool=3Dmemcheck --error-limit=3Dno --gen-suppressions=3Dyes =2E/openvpn =
=2E=2E=2E
  */
 
@@ -41,8 +35,6 @@
 #include <valgrind/memcheck=2Eh>
 #endi=
f
 
-#define VALGRIND_MAKE_READABLE(addr, len)
-
 /*
  * Force buffers to b=
e zeroed after allocation=2E
  * For debugging only=2E
diff --git a/src/ope=
nvpn/ssl=2Ec b/src/openvpn/ssl=2Ec
index 7793c0a=2E=2Eacdc7e5 100644
--- a/=
src/openvpn/ssl=2Ec
+++ b/src/openvpn/ssl=2Ec
@@ -1323,10 +1323,6 @@
 {
   =
  struct gc_arena gc =3D gc_new();
 
-    VALGRIND_MAKE_READABLE((void *)k-=
>pre_master, sizeof(k->pre_master));
-    VALGRIND_MAKE_READABLE((void *)k-=
>random1, sizeof(k->random1));
-    VALGRIND_MAKE_READABLE((void *)k->rando=
m2, sizeof(k->random2));
-
     dmsg(D_SHOW_KEY_SOURCE, "%s pre_master: %s"=
, prefix,
          format_hex(k->pre_master, sizeof(k->pre_master), 0, &gc=
));
     dmsg(D_SHOW_KEY_SOURCE, "%s random1: %s", prefix,
@@ -1379,7 +1375=
,6 @@
     buf_clear(&seed);
     free_buf(&seed);
 
-    VALGRIND_MAKE_REA=
DABLE((void *)output, output_len);
     return ret;
 }
 
diff --git a/src/o=
penvpn/ssl_openssl=2Ec b/src/openvpn/ssl_openssl=2Ec
index 03e0279=2E=2E886=
44c4 100644
--- a/src/openvpn/ssl_openssl=2Ec
+++ b/src/openvpn/ssl_openssl=
=2Ec
@@ -2158,8 +2158,6 @@
      */
     int i =3D BIO_read(bio, BPTR(buf),=
 (int)BCAP(buf));
 
-    VALGRIND_MAKE_READABLE((void *)&i, sizeof(i));
-
 =
#ifdef BIO_DEBUG
     bio_debug_data("read", bio, BPTR(buf), i, desc);
 #en=
dif
@@ -2184,7 +2182,6 @@
         dmsg(D_HANDSHAKE_VERBOSE, "BIO read %s %=
d bytes", desc, i);
         buf->len =3D i;
         ret =3D 1;
-        V=
ALGRIND_MAKE_READABLE((void *)BPTR(buf), BLEN(buf));
     }
     return ret=
;
 }

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2366?us=
p=3Demail
To unsubscribe, or for help writing mail filters, visit https://g=
errit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newpatchset=

Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I6af9b27b5=
fd47aaf4a099823118bd4d1be9dfd12
Gerrit-Change-Number: 2366
Gerrit-PatchSet:=
 3
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Review=
er: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering=
 <gert@greenie=2Emuc=2Ede>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2E=
sourceforge=2Enet>

--GQFbGG4OegQ=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #3</strong> to the change originally created by R=C4=
=83zvan Cojocaru=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/2366?usp=3Demail">View Change</a></p><p>The following approvals got ou=
tdated and were removed:
Code-Review+2 by Gert Doering</p><pre class=3D"blo=
cks" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">Rem=
ove the no-op VALGRIND_MAKE_READABLE() macro<br><br>Valgrind 3=2E3=2E0 remo=
ved the VALGRIND_MAKE_READABLE() client request [1]=2E<br>memdbg=2Eh has de=
fined it as an empty macro in both the USE_VALGRIND and<br>the default bran=
ch since commit 7c51fe16 (&quot;Fixed a bug in plugin=2Ec that<br>caused op=
envpn_plugin_client_destructor_v1 to not be called =2E=2E=2E&quot;), so<br>=
the calls emit no code=2E Drop it, its callers and the memdbg=2Eh comment<b=
r>describing it=2E<br><br>[1] https://valgrind=2Eorg/docs/manual/dist=2Enew=
s=2Eolder=2Ehtml<br><br>Change-Id: I6af9b27b5fd47aaf4a099823118bd4d1be9dfd1=
2<br>Signed-off-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>Acked-=
by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>Gerrit URL: https://ger=
rit=2Eopenvpn=2Enet/c/openvpn/+/2366<br>Message-Id: &lt;20261129164306=2E12=
327-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://www=2Email-archive=2Ecom/=
openvpn-devel@lists=2Esourceforge=2Enet/msg42152=2Ehtml<br>Signed-off-by: G=
ert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M src/openvpn/memdbg=
=2Eh<br>M src/openvpn/ssl=2Ec<br>M src/openvpn/ssl_openssl=2Ec<br>3 files c=
hanged, 0 insertions(+), 16 deletions(-)<br><br></pre><pre class=3D"blocks"=
 style=3D"font-family: monospace,monospace; white-space: pre-wrap;">git pul=
l ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/66/2366/3</pre><p=
re style=3D"font-family: monospace,monospace; white-space: pre-wrap;"><span=
>diff --git a/src/openvpn/memdbg=2Eh b/src/openvpn/memdbg=2Eh</span><br><sp=
an>index 62c75ec=2E=2E0f2c5ec 100644</span><br><span>--- a/src/openvpn/memd=
bg=2Eh</span><br><span>+++ b/src/openvpn/memdbg=2Eh</span><br><span>@@ -28,=
12 +28,6 @@</span><br><span>  *</span><br><span>  * Valgrind is a great too=
l for debugging memory issues=2E</span><br><span>  *</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">- * Grep for VALGRIND_MAKE_READABLE in the O=
penVPN source=2E</span><br><span style=3D"color: hsl(0, 100%, 40%);">- * Be=
cause valgrind thinks that some of the data passed from</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">- * OpenSSL back to OpenVPN is tainted due=
 to being sourced</span><br><span style=3D"color: hsl(0, 100%, 40%);">- * f=
rom uninitialized data, we need to untaint it before use --</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">- * otherwise we will get a lot of use=
less warnings=2E</span><br><span style=3D"color: hsl(0, 100%, 40%);">- *</s=
pan><br><span>  *   valgrind --tool=3Dmemcheck --error-limit=3Dno --gen-sup=
pressions=3Dyes =2E/openvpn =2E=2E=2E</span><br><span>  */</span><br><span>=
 </span><br><span>@@ -41,8 +35,6 @@</span><br><span> #include &lt;valgrind/=
memcheck=2Eh&gt;</span><br><span> #endif</span><br><span> </span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-#define VALGRIND_MAKE_READABLE(addr, l=
en)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span> =
/*</span><br><span>  * Force buffers to be zeroed after allocation=2E</span=
><br><span>  * For debugging only=2E</span><br><span>diff --git a/src/openv=
pn/ssl=2Ec b/src/openvpn/ssl=2Ec</span><br><span>index 7793c0a=2E=2Eacdc7e5=
 100644</span><br><span>--- a/src/openvpn/ssl=2Ec</span><br><span>+++ b/src=
/openvpn/ssl=2Ec</span><br><span>@@ -1323,10 +1323,6 @@</span><br><span> {<=
/span><br><span>     struct gc_arena gc =3D gc_new();</span><br><span> </sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-    VALGRIND_MAKE_READABL=
E((void *)k-&gt;pre_master, sizeof(k-&gt;pre_master));</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-    VALGRIND_MAKE_READABLE((void *)k-&gt;r=
andom1, sizeof(k-&gt;random1));</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-    VALGRIND_MAKE_READABLE((void *)k-&gt;random2, sizeof(k-&gt;ra=
ndom2));</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><s=
pan>     dmsg(D_SHOW_KEY_SOURCE, &quot;%s pre_master: %s&quot;, prefix,</sp=
an><br><span>          format_hex(k-&gt;pre_master, sizeof(k-&gt;pre_master=
), 0, &amp;gc));</span><br><span>     dmsg(D_SHOW_KEY_SOURCE, &quot;%s rand=
om1: %s&quot;, prefix,</span><br><span>@@ -1379,7 +1375,6 @@</span><br><spa=
n>     buf_clear(&amp;seed);</span><br><span>     free_buf(&amp;seed);</spa=
n><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-    VALG=
RIND_MAKE_READABLE((void *)output, output_len);</span><br><span>     return=
 ret;</span><br><span> }</span><br><span> </span><br><span>diff --git a/src=
/openvpn/ssl_openssl=2Ec b/src/openvpn/ssl_openssl=2Ec</span><br><span>inde=
x 03e0279=2E=2E88644c4 100644</span><br><span>--- a/src/openvpn/ssl_openssl=
=2Ec</span><br><span>+++ b/src/openvpn/ssl_openssl=2Ec</span><br><span>@@ -=
2158,8 +2158,6 @@</span><br><span>      */</span><br><span>     int i =3D B=
IO_read(bio, BPTR(buf), (int)BCAP(buf));</span><br><span> </span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-    VALGRIND_MAKE_READABLE((void *)&am=
p;i, sizeof(i));</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</spa=
n><br><span> #ifdef BIO_DEBUG</span><br><span>     bio_debug_data(&quot;rea=
d&quot;, bio, BPTR(buf), i, desc);</span><br><span> #endif</span><br><span>=
@@ -2184,7 +2182,6 @@</span><br><span>         dmsg(D_HANDSHAKE_VERBOSE, &q=
uot;BIO read %s %d bytes&quot;, desc, i);</span><br><span>         buf-&gt;=
len =3D i;</span><br><span>         ret =3D 1;</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-        VALGRIND_MAKE_READABLE((void *)BPTR(buf), =
BLEN(buf));</span><br><span>     }</span><br><span>     return ret;</span><=
br><span> }</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eo=
penvpn=2Enet/c/openvpn/+/2366?usp=3Demail">change 2366</a>=2E To unsubscrib=
e, or for help writing mail filters, visit <a href=3D"https://gerrit=2Eopen=
vpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=
=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" it=
emtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2366?usp=3Demail"/><meta itemprop=
=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display:none=
"> Gerrit-MessageType: newpatchset </div>
<div style=3D"display:none"> Gerr=
it-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: mast=
er </div>
<div style=3D"display:none"> Gerrit-Change-Id: I6af9b27b5fd47aaf4=
a099823118bd4d1be9dfd12 </div>
<div style=3D"display:none"> Gerrit-Change-N=
umber: 2366 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 3 </div>
<=
div style=3D"display:none"> Gerrit-Owner: R=C4=83zvan Cojocaru &lt;razvanc@=
mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne=
 Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:no=
ne"> Gerrit-Reviewer: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<=
div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@list=
s=2Esourceforge=2Enet&gt; </div>

</body></html>
--GQFbGG4OegQ=--


--===============6402841845388369742==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6402841845388369742==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6402841845388369742==--

