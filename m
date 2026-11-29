Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 480C5606A325
	for <openvpn-devel@archiver.kernel.org>; Sun, 29 Nov 2026 21:47:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=h2hKXeNB;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=HQIhX0jO;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=MJDrzo6A;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=cZ5BkZvS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rO94hT0f1mURv6+kIkmpxjTw8unz7E+HsrUZYxYB6s4=; b=h2hKXeNBbFvON51W+Hyf6HI6dh
	ie6Ni1BgN8yYQ7qvmGwmKbxRvDsPdV7s0ntWgecYgHdCnFs/iCjf/HVmVSkJ6rKAn8H38mOdxqULb
	4uHQK0gl8kvoQ//0fPf9o3DMIlLQmAsOL6CDDzy09Y9nM25m9s4zcQQYR/B4dFGYIHS0=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xXmkR-000000003LI-46cN;
	Sun, 29 Nov 2026 21:47:51 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xXmkQ-000000003LC-2qnh
 for openvpn-devel@lists.sourceforge.net;
 Sun, 29 Nov 2026 21:47:50 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=tu4EQgHm2CSodMGSuDNY5KrrunLtLReYZr8QsRSsJdU=; b=HQIhX0jO/hdiRfOMYvmC8UcvqT
 zRtH73sYYjT63BFWHZ0jSwgvIhQW1CPL5tUMYuRnB7ST7Wq9MXOuaanWeGVsp7ZLGIQSFQVDxD7ap
 BBwT8pPJlYcEmM/tP1A0GbYGkD2wfzu0Snqh1OnzcLXppl2PpdLRToJJeBZDGcl23w60=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=tu4EQgHm2CSodMGSuDNY5KrrunLtLReYZr8QsRSsJdU=; b=MJDrzo6AapZBxENMXgrpWMdDUS
 RbO++4a655ahIhmfMe8cC32796ffmb/i+MrPgPwvXleBtobZpoJvUEFysl8TaMC0caUq/yxhElmUd
 mC2+1qYx7Vt3aoc1EwMaUy4wzZdvMkm5UIa/PLAP3RcRW56coD85J++p9xpaOckIRDzY=;
Received: from mail-wm1-f54.google.com ([209.85.128.54])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xXmkP-000000000pQ-1Dcn for openvpn-devel@lists.sourceforge.net;
 Sun, 29 Nov 2026 21:47:50 +0000
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4ac95761c85so75604235e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 29 Nov 2026 13:47:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1795988863; x=1796593663; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=tu4EQgHm2CSodMGSuDNY5KrrunLtLReYZr8QsRSsJdU=;
 b=cZ5BkZvS3IefrrA2+iUw8aLNQbCxQ4h6guVALBUikNEr19Pzx9X6hBQWxbnjoVgKDm
 zNcP2YdXFQUNO04maZp717nIotyUoCCjLCBIDvdpAgo74lKY70+QSbYzhiPTvLdKexRp
 fTTHt1d7wnetgXDdszWes2/621cwOX7ZvpSqjt8jLxeclbNTiPUCTLDdCfA755RC2JCT
 cLUbZJh5VYC9D1Th6MrkI4P4d4Xg9Ktc5kKnX2rUFrPBS9t7A9wqGMYM/WtxHAjMj+LF
 ctJ4a45gQ43pzqi/6+WYpW5fnCqXTAkvJDSnXZKr4tbnemNrFd6uToS8+KdmR+Q6huSt
 GVlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795988863; x=1796593663;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=tu4EQgHm2CSodMGSuDNY5KrrunLtLReYZr8QsRSsJdU=;
 b=hrUFY7u2Ed756/O3TRt0xXwShbcw06V2q2tCRHLKMaKBrFZhI/e+BUj/h7yNBy9DLb
 KoxdVYWXmUVDBNzoCX4H7tWaqG1dMhpG6iqQ0At4kxJDhEj01ViCZyfocuYRapFEdakK
 V8sJMO28YtRGcySvS+usRgnDFZHW0dv4BELABoAVOCwMrb4ejqzNa3hfZ1Wq5Z9gyYdL
 Ro6kFFowVnwUKP/gj5DGxskj3ukiBizaHFjx2s/VSQL1Urj5Ki7SoPQ9R6Hs15jYrf/s
 E+ZoTG7tw+aNq6+tAbURsho1I+ZU9/f56hE3IWwUp3E8jktPkj3JcCbLOxTIF0GfTOoj
 LQng==
X-Forwarded-Encrypted: i=1;
 AL+hErFReWxxIPuqeiSZR12qJiNssIRS55ylvmyqwXk+Ogfi9xJbfeY8lP+BQzyLACu9xOgEOOExkxX1lI5KDXBc@lists.sourceforge.net
X-Gm-Message-State: APuU4Z9KMlAsV5zG+Q6V+FeVpW05g3T/Ej6sLr42LeUdngOMJfk5/NfU
 utXuJ0SSARGlpkccAtBvrzrOsMekw73fIMme6sVlnCzZrDycr5mOBSQdvZ6XuWb0U9iYnVtKzpS
 SCP1w7RvVF4pbtsp6awwEzCeCRlYZg2DhmxahUgOQ3w73B6B6FHkQiCNyD3gQ3Fv+ym0KsbzfrL
 w/IqWNWg==
X-Gm-Gg: AZFdTZcAgoZiqW1JsXYdR2WqN+wKOlvQ6oPqHwN+07CeUJVhF33B8oYE9r9lh4ofYP1
 B8nGO4xJlD8b158zMqdWIzi1OuFRZKRJwbopNJq2tQrCJEU8RLwK1W05893647qdlX/WBXfjFb9
 8I34gAFx0pAs5gNY3WtaDa38uyDj+W5gFhehfQb0lQ2HiBwjFP1EyDWZX6IuOzk34ndsY3ROz3/
 UUFwbi45sLsUnCl71Pam105vWFGdh57/kEVb/NzsAP8XBN6h7DDoBsOB4JnP8GfFvSZfPyO6+cc
 tz/1VIYXVnZxr1ZMn5LFmNzQG3TyRgOg45GHOLmgnf+HWyHtMBDDMhXvUBeAzHK0HMmpCKCuhFy
 k+Ufj/BRZ91tDvXCgW25+jV+gni+Ryv+6yhEXYLQlLt4xiQBZC48XrYPpyWJR7YYGwX/5po8KJJ
 45QdosRGWT+L3C1vGeSwkxLFAFEeLlX/3PQDUF7hTljqRuGrLNi8RHnTrbHyebySA+CoMLNZ4eb
 pvrGPnjHmA+3yNFg44OP9Jitx/SCUztEbeAyQdq/DlsDpFLgYl61L14EFpy+44xKRvDgKjQkSGY
 YoHixTWr9sR+XNuydC5JwDUBbsa8Dux8wpj7Ay2jbhysWQnFpyg/KMkdgujZ2eqv3xt+Up2qJ4s
 EGxGtoQxInjE9mPOF94TO8rGhxmMC+R8Vly2A0nUsqkJevwVE13yTu00d9KsfW4LtyLKumbhwYo
 hZ8WCWcqAPIwCZfGIRXDjljcfTuN122e0AFIAC
X-Received: by 2002:a05:600c:4f10:b0:4a1:88de:9e8b with SMTP id
 5b1f17b1804b1-4bb88807909mr702369965e9.5.1795988862607; 
 Sun, 29 Nov 2026 13:47:42 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb853a9687sm980304085e9.10.2026.11.29.13.47.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 13:47:42 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 29 Nov 2026 21:47:42 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: I6af9b27b5fd47aaf4a099823118bd4d1be9dfd12
X-Gerrit-Change-Number: 2366
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2366?usp=email>
X-Gerrit-Commit: bdec6144f9aebb745d02951a156d034b981b8c37
In-Reply-To: <gerrit.1795961159000.I6af9b27b5fd47aaf4a099823118bd4d1be9dfd12@gerrit.openvpn.net>
References: <gerrit.1795961159000.I6af9b27b5fd47aaf4a099823118bd4d1be9dfd12@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk1OTYxMTU5MDAwLkk2YWY5YjI3YjVmZDQ3YWFmNGEwOTk4MjMxMThiZDRkMWJlOWRmZDEyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <93918da193f1fb9bf9b2af30847c0e8948705ade-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xXmkP-000000000pQ-1Dcn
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
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============5245799429557961359=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5245799429557961359==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="qX0QZxrTwuk="; charset=UTF-8

--qX0QZxrTwuk=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2366?usp=3Demail )

Change subject: Remove the no-op VALGRIND_M=
AKE_READABLE() macro
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E

Remove the no-op VALGRIND_MAKE_READABLE() macro

Valgrind 3=2E3=2E0=
 removed the VALGRIND_MAKE_READABLE() client request [1]=2E
memdbg=2Eh has =
defined it as an empty macro in both the USE_VALGRIND and
the default branc=
h since commit 7c51fe16 ("Fixed a bug in plugin=2Ec that
caused openvpn_plu=
gin_client_destructor_v1 to not be called =2E=2E=2E"), so
the calls emit no=
 code=2E Drop it, its callers and the memdbg=2Eh comment
describing it=2E

=
[1] https://valgrind=2Eorg/docs/manual/dist=2Enews=2Eolder=2Ehtml

Change-I=
d: I6af9b27b5fd47aaf4a099823118bd4d1be9dfd12
Signed-off-by: Razvan Cojocaru=
 <razvanc@mailbox=2Eorg>
Acked-by: Gert Doering <gert@greenie=2Emuc=2Ede>
G=
errit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2366
Message-Id: <202=
61129164306=2E12327-1-gert@greenie=2Emuc=2Ede>
URL: https://www=2Email-arch=
ive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42152=2Ehtml
Signed-of=
f-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M src/openvpn/memdbg=2Eh
M=
 src/openvpn/ssl=2Ec
M src/openvpn/ssl_openssl=2Ec
3 files changed, 0 inser=
tions(+), 16 deletions(-)




diff --git a/src/openvpn/memdbg=2Eh b/src/ope=
nvpn/memdbg=2Eh
index 62c75ec=2E=2E0f2c5ec 100644
--- a/src/openvpn/memdbg=
=2Eh
+++ b/src/openvpn/memdbg=2Eh
@@ -28,12 +28,6 @@
  *
  * Valgrind is a =
great tool for debugging memory issues=2E
  *
- * Grep for VALGRIND_MAKE_RE=
ADABLE in the OpenVPN source=2E
- * Because valgrind thinks that some of th=
e data passed from
- * OpenSSL back to OpenVPN is tainted due to being sour=
ced
- * from uninitialized data, we need to untaint it before use --
- * ot=
herwise we will get a lot of useless warnings=2E
- *
  *   valgrind --tool=
=3Dmemcheck --error-limit=3Dno --gen-suppressions=3Dyes =2E/openvpn =2E=2E=
=2E
  */
 
@@ -41,8 +35,6 @@
 #include <valgrind/memcheck=2Eh>
 #endif
 
-#=
define VALGRIND_MAKE_READABLE(addr, len)
-
 /*
  * Force buffers to be zero=
ed after allocation=2E
  * For debugging only=2E
diff --git a/src/openvpn/s=
sl=2Ec b/src/openvpn/ssl=2Ec
index 7793c0a=2E=2Eacdc7e5 100644
--- a/src/op=
envpn/ssl=2Ec
+++ b/src/openvpn/ssl=2Ec
@@ -1323,10 +1323,6 @@
 {
     stru=
ct gc_arena gc =3D gc_new();
 
-    VALGRIND_MAKE_READABLE((void *)k->pre_m=
aster, sizeof(k->pre_master));
-    VALGRIND_MAKE_READABLE((void *)k->rando=
m1, sizeof(k->random1));
-    VALGRIND_MAKE_READABLE((void *)k->random2, si=
zeof(k->random2));
-
     dmsg(D_SHOW_KEY_SOURCE, "%s pre_master: %s", pref=
ix,
          format_hex(k->pre_master, sizeof(k->pre_master), 0, &gc));
  =
   dmsg(D_SHOW_KEY_SOURCE, "%s random1: %s", prefix,
@@ -1379,7 +1375,6 @@
=
     buf_clear(&seed);
     free_buf(&seed);
 
-    VALGRIND_MAKE_READABLE(=
(void *)output, output_len);
     return ret;
 }
 
diff --git a/src/openvpn=
/ssl_openssl=2Ec b/src/openvpn/ssl_openssl=2Ec
index 03e0279=2E=2E88644c4 1=
00644
--- a/src/openvpn/ssl_openssl=2Ec
+++ b/src/openvpn/ssl_openssl=2Ec
@=
@ -2158,8 +2158,6 @@
      */
     int i =3D BIO_read(bio, BPTR(buf), (int)=
BCAP(buf));
 
-    VALGRIND_MAKE_READABLE((void *)&i, sizeof(i));
-
 #ifdef=
 BIO_DEBUG
     bio_debug_data("read", bio, BPTR(buf), i, desc);
 #endif
@@=
 -2184,7 +2182,6 @@
         dmsg(D_HANDSHAKE_VERBOSE, "BIO read %s %d byte=
s", desc, i);
         buf->len =3D i;
         ret =3D 1;
-        VALGRIN=
D_MAKE_READABLE((void *)BPTR(buf), BLEN(buf));
     }
     return ret;
 }

=
-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2366?usp=3Dem=
ail
To unsubscribe, or for help writing mail filters, visit https://gerrit=
=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: merged
Gerrit-Pr=
oject: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I6af9b27b5fd47aaf4a0=
99823118bd4d1be9dfd12
Gerrit-Change-Number: 2366
Gerrit-PatchSet: 3
Gerrit-=
Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: Arne S=
chwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering <gert@gre=
enie=2Emuc=2Ede>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforg=
e=2Enet>

--qX0QZxrTwuk=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2366?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">Remove the no-op VALGRIND_MAKE_REA=
DABLE() macro<br><br>Valgrind 3=2E3=2E0 removed the VALGRIND_MAKE_READABLE(=
) client request [1]=2E<br>memdbg=2Eh has defined it as an empty macro in b=
oth the USE_VALGRIND and<br>the default branch since commit 7c51fe16 (&quot=
;Fixed a bug in plugin=2Ec that<br>caused openvpn_plugin_client_destructor_=
v1 to not be called =2E=2E=2E&quot;), so<br>the calls emit no code=2E Drop =
it, its callers and the memdbg=2Eh comment<br>describing it=2E<br><br>[1] h=
ttps://valgrind=2Eorg/docs/manual/dist=2Enews=2Eolder=2Ehtml<br><br>Change-=
Id: I6af9b27b5fd47aaf4a099823118bd4d1be9dfd12<br>Signed-off-by: Razvan Cojo=
caru &lt;razvanc@mailbox=2Eorg&gt;<br>Acked-by: Gert Doering &lt;gert@green=
ie=2Emuc=2Ede&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+=
/2366<br>Message-Id: &lt;20261129164306=2E12327-1-gert@greenie=2Emuc=2Ede&g=
t;<br>URL: https://www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourcefor=
ge=2Enet/msg42152=2Ehtml<br>Signed-off-by: Gert Doering &lt;gert@greenie=2E=
muc=2Ede&gt;<br>---<br>M src/openvpn/memdbg=2Eh<br>M src/openvpn/ssl=2Ec<br=
>M src/openvpn/ssl_openssl=2Ec<br>3 files changed, 0 insertions(+), 16 dele=
tions(-)<br><br></pre>
<pre style=3D"font-family: monospace,monospace; whit=
e-space: pre-wrap;"><span>diff --git a/src/openvpn/memdbg=2Eh b/src/openvpn=
/memdbg=2Eh</span><br><span>index 62c75ec=2E=2E0f2c5ec 100644</span><br><sp=
an>--- a/src/openvpn/memdbg=2Eh</span><br><span>+++ b/src/openvpn/memdbg=2E=
h</span><br><span>@@ -28,12 +28,6 @@</span><br><span>  *</span><br><span>  =
* Valgrind is a great tool for debugging memory issues=2E</span><br><span> =
 *</span><br><span style=3D"color: hsl(0, 100%, 40%);">- * Grep for VALGRIN=
D_MAKE_READABLE in the OpenVPN source=2E</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">- * Because valgrind thinks that some of the data passed =
from</span><br><span style=3D"color: hsl(0, 100%, 40%);">- * OpenSSL back t=
o OpenVPN is tainted due to being sourced</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">- * from uninitialized data, we need to untaint it befor=
e use --</span><br><span style=3D"color: hsl(0, 100%, 40%);">- * otherwise =
we will get a lot of useless warnings=2E</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">- *</span><br><span>  *   valgrind --tool=3Dmemcheck --er=
ror-limit=3Dno --gen-suppressions=3Dyes =2E/openvpn =2E=2E=2E</span><br><sp=
an>  */</span><br><span> </span><br><span>@@ -41,8 +35,6 @@</span><br><span=
> #include &lt;valgrind/memcheck=2Eh&gt;</span><br><span> #endif</span><br>=
<span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-#define VALGRI=
ND_MAKE_READABLE(addr, len)</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-</span><br><span> /*</span><br><span>  * Force buffers to be zeroed a=
fter allocation=2E</span><br><span>  * For debugging only=2E</span><br><spa=
n>diff --git a/src/openvpn/ssl=2Ec b/src/openvpn/ssl=2Ec</span><br><span>in=
dex 7793c0a=2E=2Eacdc7e5 100644</span><br><span>--- a/src/openvpn/ssl=2Ec</=
span><br><span>+++ b/src/openvpn/ssl=2Ec</span><br><span>@@ -1323,10 +1323,=
6 @@</span><br><span> {</span><br><span>     struct gc_arena gc =3D gc_new(=
);</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
   VALGRIND_MAKE_READABLE((void *)k-&gt;pre_master, sizeof(k-&gt;pre_master=
));</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    VALGRIND_MAKE_=
READABLE((void *)k-&gt;random1, sizeof(k-&gt;random1));</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-    VALGRIND_MAKE_READABLE((void *)k-&gt;=
random2, sizeof(k-&gt;random2));</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-</span><br><span>     dmsg(D_SHOW_KEY_SOURCE, &quot;%s pre_maste=
r: %s&quot;, prefix,</span><br><span>          format_hex(k-&gt;pre_master,=
 sizeof(k-&gt;pre_master), 0, &amp;gc));</span><br><span>     dmsg(D_SHOW_K=
EY_SOURCE, &quot;%s random1: %s&quot;, prefix,</span><br><span>@@ -1379,7 +=
1375,6 @@</span><br><span>     buf_clear(&amp;seed);</span><br><span>     f=
ree_buf(&amp;seed);</span><br><span> </span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-    VALGRIND_MAKE_READABLE((void *)output, output_len);</sp=
an><br><span>     return ret;</span><br><span> }</span><br><span> </span><b=
r><span>diff --git a/src/openvpn/ssl_openssl=2Ec b/src/openvpn/ssl_openssl=
=2Ec</span><br><span>index 03e0279=2E=2E88644c4 100644</span><br><span>--- =
a/src/openvpn/ssl_openssl=2Ec</span><br><span>+++ b/src/openvpn/ssl_openssl=
=2Ec</span><br><span>@@ -2158,8 +2158,6 @@</span><br><span>      */</span><=
br><span>     int i =3D BIO_read(bio, BPTR(buf), (int)BCAP(buf));</span><br=
><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-    VALGRIND_=
MAKE_READABLE((void *)&amp;i, sizeof(i));</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-</span><br><span> #ifdef BIO_DEBUG</span><br><span>    =
 bio_debug_data(&quot;read&quot;, bio, BPTR(buf), i, desc);</span><br><span=
> #endif</span><br><span>@@ -2184,7 +2182,6 @@</span><br><span>         dms=
g(D_HANDSHAKE_VERBOSE, &quot;BIO read %s %d bytes&quot;, desc, i);</span><b=
r><span>         buf-&gt;len =3D i;</span><br><span>         ret =3D 1;</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-        VALGRIND_MAKE_REA=
DABLE((void *)BPTR(buf), BLEN(buf));</span><br><span>     }</span><br><span=
>     return ret;</span><br><span> }</span><br></pre><p>To view, visit <a h=
ref=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2366?usp=3Demail">change =
2366</a>=2E To unsubscribe, or for help writing mail filters, visit <a href=
=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p=
><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscop=
e itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link ite=
mprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2366?usp=
=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<=
div style=3D"display:none"> Gerrit-MessageType: merged </div>
<div style=3D=
"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none">=
 Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id=
: I6af9b27b5fd47aaf4a099823118bd4d1be9dfd12 </div>
<div style=3D"display:no=
ne"> Gerrit-Change-Number: 2366 </div>
<div style=3D"display:none"> Gerrit-=
PatchSet: 3 </div>
<div style=3D"display:none"> Gerrit-Owner: R=C4=83zvan C=
ojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> G=
errit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div=
 style=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt;gert@greenie=2Em=
uc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &l=
t;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>

</body></html>
--qX0QZxrTwuk=--


--===============5245799429557961359==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5245799429557961359==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5245799429557961359==--

