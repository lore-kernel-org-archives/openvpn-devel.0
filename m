Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCC55606A31F
	for <openvpn-devel@archiver.kernel.org>; Mon, 28 Dec 2026 21:40:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=nFrpD+o4;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=LydKZj37;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=C/6/OcgT;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=gVQ7FJam
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8FjbFyLrFsc3UtgmmcQ9KLxuvz+AowtjnvS2Dp2suxs=; b=nFrpD+o4A1qdpuzPHcNjg0QwZT
	1rafE/qTzcZy3NYZHUONSuSjzIKtR+PQk86gegMWyZ+A247AFQxNKNRgd7ragfVN58g86GujUVfHB
	HMo9sHgR9zXda9o+bfZvqFnamrWOESNKUlkRFM96OobKKPoGJ2hOjYe1kQpjz3HG+G9M=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xiIST-0000000029e-2Tam;
	Mon, 28 Dec 2026 21:40:45 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xiISS-0000000029R-2G3C
 for openvpn-devel@lists.sourceforge.net;
 Mon, 28 Dec 2026 21:40:44 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=YTyJdol+6tmiO+LJA7IFHpppi9RsvHtPhfl7Ed+y1qY=; b=LydKZj37jmVWi4AXW8RXXj//SV
 i5naCUPTynWQRCJzuTNxUaHizSZS7mnSPUs1Bl/bCjvPwBbjYjJmI3GRgXAmqHQnYhNoUpEqYlHab
 ElzAknSGTaV4AFhs2a5juHWE2c3/f6fQNoS39EEKfI9t3rNGSTWDlE9rfa3iFxBuTmAk=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=YTyJdol+6tmiO+LJA7IFHpppi9RsvHtPhfl7Ed+y1qY=; b=C/6/OcgTZF1Oj07bwJAwrYFt//
 Xl0d1ic3jelOGVHG2TpncIp5kI1qwLRpVE5IMpeZ/3OFsxe0wQA2SJ+ikVxn9eDNPQPL9JE8Ywo4i
 tTLdctIRznwhWmgjfghcM9UxTfBr+dtYyecDBRJfuJUj4W0p1oWzgO/L+Unw49hCewvw=;
Received: from mail-wm1-f52.google.com ([209.85.128.52])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xiISR-000000005Qn-0re4 for openvpn-devel@lists.sourceforge.net;
 Mon, 28 Dec 2026 21:40:44 +0000
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bf379eea15so7539235e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 28 Dec 2026 13:40:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798494037; x=1799098837; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=YTyJdol+6tmiO+LJA7IFHpppi9RsvHtPhfl7Ed+y1qY=;
 b=gVQ7FJamwjeujOD3H/ucYmPdwbp8OhbEuXNUi4az6Y7fH3wKL7pq/l7NQCh4fD3mtx
 omxm3ZRPCLG71J8uuK0J0v2FfdQhuoMhi6hLRpJsbPNpCEkR/agaqYzIEwTvK+ZbNZQh
 WsHHoKyAwc5B7QfVLH4LJ1LcxIHXSQH/lN+p0C8LvllqDVn08Xbjhw6vNo5beASoKS4o
 3TFhN4q80p4Sd/nrpHLLQOpjYSJYpoMU+6PpN7HQnB1LIY778vypsdCWTlCfgQVfaPL4
 0fIxj+meO7U84eGC9Kc5oDRrvk5yyD3LhZdGteJ42eR+PmD4hKFBG3pCrARfzKLaVjsF
 T/vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798494037; x=1799098837;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=YTyJdol+6tmiO+LJA7IFHpppi9RsvHtPhfl7Ed+y1qY=;
 b=wP6IgZkDqSIK1iQkPc4mDUvy13SyLRkfLzdPcTmVkuRxqNucM3+ffShUOJwv7bUoxK
 XJMs5fak+z9dXR2jUOUcEKcFzv4LssuwRHQU6sA9EmCevlVYv94omB3T9fBxZQai2E3l
 UiwGzh1Fhh3MFDUE42zJC63BamaGD45uOxtP//pYhoHlAoSngVY2mR8gjkYRnXsKpUd7
 J24UkiCC3VXs4ZuUC28hQKWPBHFmEBodnyBK0IPgN58TEHW4lqC8rSZgF1LAx4kNmhQd
 sITa0BFMBpcYPlVQ20GS3ESAHFS/0OZGDmnEcX5+fyypQs8DtqPLDzVjTBwE8kO0QRsN
 muIw==
X-Gm-Message-State: AB4q+uF8f2tIw64+N/xhJJ5Xd/Rdc8t/oilJB38j2wCQHCX1a8J+NBMn
 J7/UclUJUrrKLtjvtPLtCY3aGp9A6T9geG1ohmT3fULEvkjPUSKzROm+OIF9/T3ynSmn6w3rwC5
 /76+IaHO6LGt9w/bkcXgBqCI9ocalMrnFOA21Gw9nawAhiS0LgWPrzxrIyiOTBbVMrZdZhE201M
 +uigGeTg==
X-Gm-Gg: AZFdTZehc6/4jShpK8iQCSMClMVww9NnlExZtXBu0pNc/rDnylOQ3mH8Qha9a0zrIbE
 l4yCMmpNs1HJ35Li4IqW4DRL9Vy/nAcPNgi27wpTBfSjzy1CKE2I3bLVUVgbWNlcFGmIFcZKEZx
 lL/mwttr1h4RaFSsVv9j7yu54xF0XmhA5zPDBX9Dlq0ilbW2KvGeeeVo5S1LQZfz+8tWu4FpTrx
 Bb2dDJTSfDSsRE1WxiDpbl1qBgX5qvSRQAvRQrRcQYDsfmtq0bNPQhUijOguaJhdt1FdCZ8W7Zc
 1cstxeR6sFtwD7AS9BLIMLjMu0rRpgilDHSrBX3AthqZT8oap/ZSYxXPRkBeRjqeBXShuR/fmTj
 beTV56PNUWXdF94IvWmwYtIIDltrfnNFiL3WodN7UdgsiATxMiePsJeFN4rUkHLFyjSzh8pok3F
 NEgbaThLJVRAu4GyUZLoducr2JGqyVGY1he2IBG+hzcAQElO/L8Wfqoz2BpI3I2M3MKW2MhxuuH
 Lq/r4sccw88V6/vZKwvXfizB4zCaVawUq65RPYStbL/Fv8f3ZUpm//iK13MJnYMzw6Ofdkd6TBM
 EZEoOa9IWPx0uX35T707FZgg9NXRfLWfc/BJrN/mEAfI4tuuFxsVOuWZ2SUc/34m/D68kId/PFD
 lsU6X5no/zamnY5HZfLpg2ecIVOFL1IVtlPthV9gYlz40fNy/mi1Az9q34b4UTE5tdFnMilxWuh
 e+3YFZOpCj7H6Vfvp2WAjHGJuURShteT60G/NZwuY=
X-Received: by 2002:a05:600c:698e:b0:4bd:c0ee:2045 with SMTP id
 5b1f17b1804b1-4bdcf8c7015mr376460055e9.34.1798494036497; 
 Mon, 28 Dec 2026 13:40:36 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb7f9889fsm576736025e9.1.2026.12.28.13.40.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 13:40:36 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 28 Dec 2026 21:40:35 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>,
 =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: I1c2e2a9cfe13ae7b32d1ed27a5faad00e60345fd
X-Gerrit-Change-Number: 2497
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2497?usp=email>
X-Gerrit-Commit: 81f4da9809156648c2951cf1425b4501410f480c
In-Reply-To: <gerrit.1798324426000.I1c2e2a9cfe13ae7b32d1ed27a5faad00e60345fd@gerrit.openvpn.net>
References: <gerrit.1798324426000.I1c2e2a9cfe13ae7b32d1ed27a5faad00e60345fd@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4MzI0NDI2MDAwLkkxYzJlMmE5Y2ZlMTNhZTdiMzJkMWVkMjdhNWZhYWQwMGU2MDM0NWZkQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <10d733df754f98812383f670b8f6bec8834ca647-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xiISR-000000005Qn-0re4
Subject: [Openvpn-devel] [S] Change in openvpn[master]: ACC: ensure that
 base64 encoded ACC do not contain special characters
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
Content-Type: multipart/mixed; boundary="===============8426026322391256794=="
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8426026322391256794==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="ifVws5Jmq+4="; charset=UTF-8

--ifVws5Jmq+4=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#3) to the change originally cre=
ated by Arne Schwabe=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2497?u=
sp=3Demail )

The following approvals got outdated and were removed:
Code-R=
eview+2 by R=C4=83zvan Cojocaru


Change subject: ACC: ensure that base64 e=
ncoded ACC do not contain special characters
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

ACC: ensure that base64 encoded ACC do not =
contain special characters

Since we pass the base64 payload directly to th=
e management interface,
we should not pass anything that might end up break=
ing the management
interface parsing, such as newlines=2E That could lead t=
o an attacker
faking output from OpenVPN=2E

Remove CC_XDIGIT and replace i=
t with CC_BASE64=2E Adding CC_BASE64 as
an additional class would be the hi=
ghest bit of an integer and would
force replacing int/unsigned with either =
consequent unsigned int or
a larger integer type like uint64_t=2E

Also mov=
e the debug logging that an acc message is received to
D_PUSH_DEBUG=2E

Rep=
orted-By: @tikipiya
Change-Id: I1c2e2a9cfe13ae7b32d1ed27a5faad00e60345fd
Si=
gned-off-by: Arne Schwabe <arne@rfc2549=2Eorg>
Acked-by: Razvan Cojocaru <r=
azvanc@mailbox=2Eorg>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2497
Message-Id: <20261228163532=2E20998-1-gert@greenie=2Emuc=2Ede>
URL: =
https://lore=2Ekernel=2Eorg/openvpn-devel/20261228163532=2E20998-1-gert@gre=
enie=2Emuc=2Ede
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M=
 src/openvpn/acc=2Ec
M src/openvpn/buffer=2Ec
M src/openvpn/buffer=2Eh
M te=
sts/unit_tests/openvpn/test_acc=2Ec
4 files changed, 39 insertions(+), 6 de=
letions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/cha=
nges/97/2497/3

diff --git a/src/openvpn/acc=2Ec b/src/openvpn/acc=2Ec
inde=
x dae614a=2E=2E25a7793 100644
--- a/src/openvpn/acc=2Ec
+++ b/src/openvpn/a=
cc=2Ec
@@ -49,7 +49,8 @@
     const char *payload_msg =3D NULL;
 
     /* F=
or simplicity, we always encode payload to be base64 encoded
-     * if not=
 already in base64 format */
+     * if not already in base64 format=2E Thi=
s also encodes all problematic
+     * characters, so on the management int=
erface it is only base64 characters */
     if (flags & ACC_MESSAGE_FLAGS_A=
SCII)
     {
         char *b64out =3D NULL;
@@ -82,7 +83,7 @@
     }
     =
gc_free(&gc);
 #endif /* ifdef ENABLE_MANAGEMENT */
-    msg(D_PUSH, "Recei=
ved custom app control message (protocol '%s'%s)",
+    msg(D_PUSH_DEBUG, "=
Received custom app control message (protocol '%s'%s)",
         protocol, =
fragment ? ", fragment" : "");
 }
 
@@ -222,6 +223,18 @@
         goto err;=

     }
 
+    if (*buf_cblast(&buf) !=3D 0)
+    {
+        err_reason =3D=
 "message not NUL terminated";
+        goto err;
+    }
+
+    if (flags &=
 ACC_MESSAGE_FLAGS_BASE64
+        && !string_check_buf(&buf, CC_BASE64 | C=
C_NULL, 0))
+    {
+        err_reason =3D "invalid characters in base64 en=
coded payload";
+        goto err;
+    }
 
     log_acc_message(c, &buf, p=
ayload_len, protocol, flags);
     gc_free(&gc);
diff --git a/src/openvpn/b=
uffer=2Ec b/src/openvpn/buffer=2Ec
index 402c5ae=2E=2E2059f2a 100644
--- a/=
src/openvpn/buffer=2Ec
+++ b/src/openvpn/buffer=2Ec
@@ -893,11 +893,10 @@
 =
    {
         return true;
     }
-    if ((flags & CC_XDIGIT) && isxdigit=
(c))
+    if ((flags & CC_BASE64) && (isalnum(c) || c =3D=3D '+' || c =3D=
=3D '/' || c =3D=3D '=3D'))
     {
         return true;
     }
-
     if (=
(flags & CC_BLANK) && (c =3D=3D ' ' || c =3D=3D '\t'))
     {
         retu=
rn true;
diff --git a/src/openvpn/buffer=2Eh b/src/openvpn/buffer=2Eh
index=
 4664f0e=2E=2Ecf64661 100644
--- a/src/openvpn/buffer=2Eh
+++ b/src/openvpn=
/buffer=2Eh
@@ -1694,7 +1694,7 @@
 #define CC_PRINT  (1 << 7)         /**< =
printable (>=3D 32, !=3D 127) */
 #define CC_PUNCT  (1 << 8)         /**< p=
unctuation \c ispunct() */
 #define CC_SPACE  (1 << 9)         /**< whitesp=
ace \c isspace() */
-#define CC_XDIGIT (1 << 10)        /**< hex digit \c i=
sxdigit() */
+#define CC_BASE64 (1 << 10)        /**< Base64: isalnum(), pl=
us (+), slash(/), equal (=3D)  */
 
 #define CC_BLANK   (1 << 11)       /**=
< space or tab */
 #define CC_NEWLINE (1 << 12)       /**< newline */
diff =
--git a/tests/unit_tests/openvpn/test_acc=2Ec b/tests/unit_tests/openvpn/te=
st_acc=2Ec
index bc103b4=2E=2E7c1c356 100644
--- a/tests/unit_tests/openvpn=
/test_acc=2Ec
+++ b/tests/unit_tests/openvpn/test_acc=2Ec
@@ -82,7 +82,7 @@=

     skip();
 #else
     /* ensure that the messages get to mock_msg */
- =
   x_debug_level =3D 3;
+    x_debug_level =3D 7;
     management =3D (void=
 *)0x12345678;
     struct gc_arena gc =3D gc_new();
 
@@ -165,6 +165,27 @@=

     assert_string_equal(mock_msg_buf, error);
     assert_string_equal(mo=
ck_managment_buf, "");
 
+    /* last character not NUL */
+    const char =
msg_nonull[] =3D "ACC,power,12,6F,aGVsbG8gdw=3D=3D=3D";
+    buf_set_read(&=
msg_buf, (void *)msg_nonull, sizeof(msg_nonull) - 1);
+    receive_acc_mess=
age(&c, &msg_buf);
+
+    error =3D "WARNING: Received malformed custom app=
 control channel message "
+            "(message not NUL terminated): 4143=
432c 706f7765 722c3132 2c36462c "
+            "61475673 62473867 64773d3d =
3d";
+    assert_string_equal(mock_msg_buf, error);
+    assert_string_equa=
l(mock_managment_buf, "");
+
+    /* Invalid characters present */
+    con=
st char invalid_chars_msg[] =3D "ACC,flower,36,6,HELLO\nCLIENT:ENV,username=
=3Dadmin\nEND\n";
+    buf_set_read(&msg_buf, (void *)invalid_chars_msg, si=
zeof(invalid_chars_msg));
+    receive_acc_message(&c, &msg_buf);
+    erro=
r =3D "WARNING: Received malformed custom app control channel message "
+  =
          "(invalid characters in base64 encoded payload): 4143432c 666c6f7=
7 "
+            "65722c33 362c362c 48454c4c 4f0a434c 49454e54 3a454e5[more=
=2E=2E=2E]";
+    assert_string_equal(mock_msg_buf, error);
+    assert_str=
ing_equal(mock_managment_buf, "");
+
     x_debug_level =3D 0;
     managem=
ent =3D NULL;
     gc_free(&gc);

-- 
To view, visit https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/2497?usp=3Demail
To unsubscribe, or for help writing m=
ail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Ger=
rit-MessageType: newpatchset
Gerrit-Project: openvpn
Gerrit-Branch: master
=
Gerrit-Change-Id: I1c2e2a9cfe13ae7b32d1ed27a5faad00e60345fd
Gerrit-Change-N=
umber: 2497
Gerrit-PatchSet: 3
Gerrit-Owner: Arne Schwabe <arne-openvpn@rfc=
2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
G=
errit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>

--ifVws5Jmq+4=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #3</strong> to the change originally created by Arne=
 Schwabe=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/249=
7?usp=3Demail">View Change</a></p><p>The following approvals got outdated a=
nd were removed:
Code-Review+2 by R=C4=83zvan Cojocaru</p><pre class=3D"blo=
cks" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">ACC=
: ensure that base64 encoded ACC do not contain special characters<br><br>S=
ince we pass the base64 payload directly to the management interface,<br>we=
 should not pass anything that might end up breaking the management<br>inte=
rface parsing, such as newlines=2E That could lead to an attacker<br>faking=
 output from OpenVPN=2E<br><br>Remove CC_XDIGIT and replace it with CC_BASE=
64=2E Adding CC_BASE64 as<br>an additional class would be the highest bit o=
f an integer and would<br>force replacing int/unsigned with either conseque=
nt unsigned int or<br>a larger integer type like uint64_t=2E<br><br>Also mo=
ve the debug logging that an acc message is received to<br>D_PUSH_DEBUG=2E<=
br><br>Reported-By: @tikipiya<br>Change-Id: I1c2e2a9cfe13ae7b32d1ed27a5faad=
00e60345fd<br>Signed-off-by: Arne Schwabe &lt;arne@rfc2549=2Eorg&gt;<br>Ack=
ed-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>Gerrit URL: https:/=
/gerrit=2Eopenvpn=2Enet/c/openvpn/+/2497<br>Message-Id: &lt;20261228163532=
=2E20998-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://lore=2Ekernel=2Eorg/=
openvpn-devel/20261228163532=2E20998-1-gert@greenie=2Emuc=2Ede<br>Signed-of=
f-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M src/openvpn/=
acc=2Ec<br>M src/openvpn/buffer=2Ec<br>M src/openvpn/buffer=2Eh<br>M tests/=
unit_tests/openvpn/test_acc=2Ec<br>4 files changed, 39 insertions(+), 6 del=
etions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: monospac=
e,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:=
29418/openvpn refs/changes/97/2497/3</pre><pre style=3D"font-family: monosp=
ace,monospace; white-space: pre-wrap;"><span>diff --git a/src/openvpn/acc=
=2Ec b/src/openvpn/acc=2Ec</span><br><span>index dae614a=2E=2E25a7793 10064=
4</span><br><span>--- a/src/openvpn/acc=2Ec</span><br><span>+++ b/src/openv=
pn/acc=2Ec</span><br><span>@@ -49,7 +49,8 @@</span><br><span>     const cha=
r *payload_msg =3D NULL;</span><br><span> </span><br><span>     /* For simp=
licity, we always encode payload to be base64 encoded</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-     * if not already in base64 format */</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * if not already=
 in base64 format=2E This also encodes all problematic</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+     * characters, so on the management =
interface it is only base64 characters */</span><br><span>     if (flags &a=
mp; ACC_MESSAGE_FLAGS_ASCII)</span><br><span>     {</span><br><span>       =
  char *b64out =3D NULL;</span><br><span>@@ -82,7 +83,7 @@</span><br><span>=
     }</span><br><span>     gc_free(&amp;gc);</span><br><span> #endif /* if=
def ENABLE_MANAGEMENT */</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-    msg(D_PUSH, &quot;Received custom app control message (protocol &#39=
;%s&#39;%s)&quot;,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   msg(D_PUSH_DEBUG, &quot;Received custom app control message (protocol &#=
39;%s&#39;%s)&quot;,</span><br><span>         protocol, fragment ? &quot;, =
fragment&quot; : &quot;&quot;);</span><br><span> }</span><br><span> </span>=
<br><span>@@ -222,6 +223,18 @@</span><br><span>         goto err;</span><br=
><span>     }</span><br><span> </span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    if (*buf_cblast(&amp;buf) !=3D 0)</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+        err_reason =3D &quot;message not NUL terminated&quo=
t;;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        goto err=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    if (flags &amp; ACC_MESSAGE_FLAGS_BASE64</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+        &amp;&amp; !string=
_check_buf(&amp;buf, CC_BASE64 | CC_NULL, 0))</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        err_reason =3D &quot;invalid characters in base64 encod=
ed payload&quot;;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      goto err;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
}</span><br><span> </span><br><span>     log_acc_message(c, &amp;buf, paylo=
ad_len, protocol, flags);</span><br><span>     gc_free(&amp;gc);</span><br>=
<span>diff --git a/src/openvpn/buffer=2Ec b/src/openvpn/buffer=2Ec</span><b=
r><span>index 402c5ae=2E=2E2059f2a 100644</span><br><span>--- a/src/openvpn=
/buffer=2Ec</span><br><span>+++ b/src/openvpn/buffer=2Ec</span><br><span>@@=
 -893,11 +893,10 @@</span><br><span>     {</span><br><span>         return =
true;</span><br><span>     }</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-    if ((flags &amp; CC_XDIGIT) &amp;&amp; isxdigit(c))</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    if ((flags &amp; CC_BASE64) =
&amp;&amp; (isalnum(c) || c =3D=3D &#39;+&#39; || c =3D=3D &#39;/&#39; || c=
 =3D=3D &#39;=3D&#39;))</span><br><span>     {</span><br><span>         ret=
urn true;</span><br><span>     }</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-</span><br><span>     if ((flags &amp; CC_BLANK) &amp;&amp; (c =
=3D=3D &#39; &#39; || c =3D=3D &#39;\t&#39;))</span><br><span>     {</span>=
<br><span>         return true;</span><br><span>diff --git a/src/openvpn/bu=
ffer=2Eh b/src/openvpn/buffer=2Eh</span><br><span>index 4664f0e=2E=2Ecf6466=
1 100644</span><br><span>--- a/src/openvpn/buffer=2Eh</span><br><span>+++ b=
/src/openvpn/buffer=2Eh</span><br><span>@@ -1694,7 +1694,7 @@</span><br><sp=
an> #define CC_PRINT  (1 &lt;&lt; 7)         /**&lt; printable (&gt;=3D 32,=
 !=3D 127) */</span><br><span> #define CC_PUNCT  (1 &lt;&lt; 8)         /**=
&lt; punctuation \c ispunct() */</span><br><span> #define CC_SPACE  (1 &lt;=
&lt; 9)         /**&lt; whitespace \c isspace() */</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-#define CC_XDIGIT (1 &lt;&lt; 10)        /**&l=
t; hex digit \c isxdigit() */</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+#define CC_BASE64 (1 &lt;&lt; 10)        /**&lt; Base64: isalnum(=
), plus (+), slash(/), equal (=3D)  */</span><br><span> </span><br><span> #=
define CC_BLANK   (1 &lt;&lt; 11)       /**&lt; space or tab */</span><br><=
span> #define CC_NEWLINE (1 &lt;&lt; 12)       /**&lt; newline */</span><br=
><span>diff --git a/tests/unit_tests/openvpn/test_acc=2Ec b/tests/unit_test=
s/openvpn/test_acc=2Ec</span><br><span>index bc103b4=2E=2E7c1c356 100644</s=
pan><br><span>--- a/tests/unit_tests/openvpn/test_acc=2Ec</span><br><span>+=
++ b/tests/unit_tests/openvpn/test_acc=2Ec</span><br><span>@@ -82,7 +82,7 @=
@</span><br><span>     skip();</span><br><span> #else</span><br><span>     =
/* ensure that the messages get to mock_msg */</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-    x_debug_level =3D 3;</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    x_debug_level =3D 7;</span><br><span>    =
 management =3D (void *)0x12345678;</span><br><span>     struct gc_arena gc=
 =3D gc_new();</span><br><span> </span><br><span>@@ -165,6 +165,27 @@</span=
><br><span>     assert_string_equal(mock_msg_buf, error);</span><br><span> =
    assert_string_equal(mock_managment_buf, &quot;&quot;);</span><br><span>=
 </span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* last charac=
ter not NUL */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    c=
onst char msg_nonull[] =3D &quot;ACC,power,12,6F,aGVsbG8gdw=3D=3D=3D&quot;;=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    buf_set_read(&a=
mp;msg_buf, (void *)msg_nonull, sizeof(msg_nonull) - 1);</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    receive_acc_message(&amp;c, &amp;m=
sg_buf);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    error =3D &quot;WARNING: R=
eceived malformed custom app control channel message &quot;</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+            &quot;(message not NUL =
terminated): 4143432c 706f7765 722c3132 2c36462c &quot;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+            &quot;61475673 62473867 647=
73d3d 3d&quot;;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
assert_string_equal(mock_msg_buf, error);</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    assert_string_equal(mock_managment_buf, &quot;&qu=
ot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    /* Invalid characters present=
 */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const char i=
nvalid_chars_msg[] =3D &quot;ACC,flower,36,6,HELLO\nCLIENT:ENV,username=3Da=
dmin\nEND\n&quot;;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   buf_set_read(&amp;msg_buf, (void *)invalid_chars_msg, sizeof(invalid_cha=
rs_msg));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    receiv=
e_acc_message(&amp;c, &amp;msg_buf);</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    error =3D &quot;WARNING: Received malformed custom app=
 control channel message &quot;</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+            &quot;(invalid characters in base64 encoded payload=
): 4143432c 666c6f77 &quot;</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+            &quot;65722c33 362c362c 48454c4c 4f0a434c 49454e54 3a45=
4e5[more=2E=2E=2E]&quot;;</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    assert_string_equal(mock_msg_buf, error);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_string_equal(mock_managment_bu=
f, &quot;&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</=
span><br><span>     x_debug_level =3D 0;</span><br><span>     management =
=3D NULL;</span><br><span>     gc_free(&amp;gc);</span><br></pre><p>To view=
, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2497?usp=3Dem=
ail">change 2497</a>=2E To unsubscribe, or for help writing mail filters, v=
isit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settin=
gs</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><=
div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewActio=
n"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2497?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div=
></div>

<div style=3D"display:none"> Gerrit-MessageType: newpatchset </div=
>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D=
"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> G=
errit-Change-Id: I1c2e2a9cfe13ae7b32d1ed27a5faad00e60345fd </div>
<div styl=
e=3D"display:none"> Gerrit-Change-Number: 2497 </div>
<div style=3D"display=
:none"> Gerrit-PatchSet: 3 </div>
<div style=3D"display:none"> Gerrit-Owner=
: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&=
gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvp=
n-devel@lists=2Esourceforge=2Enet&gt; </div>

</body></html>
--ifVws5Jmq+4=--


--===============8426026322391256794==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8426026322391256794==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8426026322391256794==--

