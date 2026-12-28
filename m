Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE2AE606A31F
	for <openvpn-devel@archiver.kernel.org>; Mon, 28 Dec 2026 21:40:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=AxfDW8Eo;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=a0tp56/l;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=LuGI9DzK;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=HCYRIrjH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=t1xC9Cq8QwgwgJrU8dfyoqx8c8z5JaiPUS10uiaChbY=; b=AxfDW8EoWjaZmLVisBUqI+QhBt
	h2/HFyx2b/61O1UoH6pITKXeCZiR6/kNvM1ALeyeexWKREEWXzyp119zT4piZSittAwx71rJFSRJ1
	d2dSIzh3DexCvRGW/cTXIbQTaS0Gw6J6UvYch8MqU+nwYWA6eSFn3/7rDc5LS8oIShWg=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xiISV-000000001cA-2b02;
	Mon, 28 Dec 2026 21:40:47 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xiISU-000000001c2-1Fyt
 for openvpn-devel@lists.sourceforge.net;
 Mon, 28 Dec 2026 21:40:46 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=GtfJAiEKm5hfkNFUW73JAZQs7PQq9bpQhUZMUG2hdSA=; b=a0tp56/l7P0/q/rFlW/4lnqypE
 bYKUpztwMb5tN7RoHk9j1mj2XieqCpv8DmE1xTaNKYFq47vTAxMxj9niWKpYixQBiIW1LKCNIp/MD
 Vbptv/7M1Kz4hNmCajU5SOY/zif66BjFbQEGlDXOCy7cDrUUBImJOOBhcj5zuKIFHssk=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=GtfJAiEKm5hfkNFUW73JAZQs7PQq9bpQhUZMUG2hdSA=; b=LuGI9DzKUbJxF7nL4tBw9dF148
 RESiNUYxZvAunZ0aehaV1461kjH5JZZbXkqZuuKzhNBEeSOyvZi82Kda08GyzTykczMsTfuE4t2f6
 42vACQ9heZE2ekioiW6qXEdk3qds5gy5dM7arSLQepFTk/PPQfR33U3QVJDnPzksSC/A=;
Received: from mail-wr1-f48.google.com ([209.85.221.48])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xiISS-000000005Qp-3HaC for openvpn-devel@lists.sourceforge.net;
 Mon, 28 Dec 2026 21:40:46 +0000
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-4f13c94e364so2551110f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 28 Dec 2026 13:40:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798494038; x=1799098838; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=GtfJAiEKm5hfkNFUW73JAZQs7PQq9bpQhUZMUG2hdSA=;
 b=HCYRIrjHg+GVDu4n+v2R4hrGozIfK4I/YTneC3K+Md8HLHaV8ChMsmSZEfzn8pHSaP
 TWCAKttHB5gVx2ElofF/105ZPdUN8GYXPAPmy9lyzk2Y1NHcm5OjxyWyfNS4cEzOS8QL
 nmVwPuNuAvrurmp5D+dS8UpkJLM7gFL+chSKCOYHqTeA7PmnB0Q7GPgo9gSNXqyc//qG
 SYIaeTOAA7y9krTR5s9XWEyKew0VM4WxaP9d9pBCzgcS7Zb5Oxgp9EE25V4pmdIYX5df
 TU1HEah++fkBnT/IigGjjrB08V1lBG9Q+POmvM9i8Ty59ZqgHWvrL18TRmY7h7VgQlUc
 sUcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798494038; x=1799098838;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=GtfJAiEKm5hfkNFUW73JAZQs7PQq9bpQhUZMUG2hdSA=;
 b=0xZMZNWrre9699MzHF2aAmbQkUixDj8w13rzBeEHhOi4ODO/v1gqFtCefLCNBmZa9d
 rsQjwpGYeE1EeWSaelSJiBnRc4hpkwKHRrKIFQyNJzkRtmGTSf6cO52agK2Cv6tQ9FUQ
 5E/kAVdWRE8P/jC7imlUbQBZOrOC3K12Xa2GmalCmeyg5Dx2c7Pe0adItXcn4rc6rVSC
 PWuSLXgIUvY8L6NWvj2UjyL1OLRlqXeeeeAG4pEL7K1MqMo3m4/MllfisjqujYebysmH
 sp5oHzPZYR08QE20dMIv6lO/ZXTDvjQ6rnzSCwH7/RTs/D/hjcO8y2SphJlTqPvqo/NV
 PpEg==
X-Forwarded-Encrypted: i=1;
 AL+hErHLR1wFSUl4Oq4NdyVhUouNJ2Rd/kCjqiPsLVx5gBUdMvmTZWcAfbmYv0UHYSwNGdHBSTDha5c+zntpJq/o@lists.sourceforge.net
X-Gm-Message-State: AB4q+uEfHIcRtGXB+5MqBko4OLxrL4tdADkNuyk1pNbIe9UjbUePPPvw
 rN1V1+QEd0tg/BrFQlMzJItp9csq78/Fa1V6FK6Jo9LJ5v7w/uz6Y9GLfhdnped3/7FTewy/m3b
 vSEdYPnYltdI+4sm5MKGfYErezuVNIyOLg/b+1m/YxUuPmvwxRBhZItpLufiKBD90AbYth6RaY5
 ukBWPKDw==
X-Gm-Gg: AZFdTZc6iBmQi2Yj8Vta3bPJwn8xjwmZtbzJoAwQYsErQqsUTh1Fq/3iPh1PR8s5Som
 qitGN4zsYQcxNt5GJQD2XQZ01deR5K02svPdSFzxI2ZEFKoK/mw5b/crRQt/GC5HPGVePwdGkMz
 Sn/6ML3a8AuPF25AS2Akp75ElRaVYAtDtzUCEEc80HgEXfyfglbxLlh6I6vcrtZ3B71XGahAzUj
 AwLvnRTXD9M4BPyqaS/06zsY6B633LMjD/2+x02WE/KYJKAJcAM24fJf8sf+U0rRJeGrqfUx5qO
 vBCaSQ8rSRFBd/IlEdlmlkisn8lKh0TBZU1jUnN8aVok+Kjd2CY7Q42dz41v9bKgl0BYlT8ADrX
 7WW8b2GvP4u6WPHPa5Bpy59QhIa6+1JFxE662esIImkdju27CgVugN/FEdObPZsma3vlh2EP0Xc
 YV6N1+Dco/VmnG1TacdbEYm0TwddpHJaqKokn5TOLwqXPcuqq72V+0fzA+ArDgPJRLeSiPvSR0d
 fVnJJEghrQ/G96BAYhIhznCEvHAlFueaeOomlJl4dQe/NDJ3KCJK1kISZHWsfmzdUeezUiOPSLD
 jwsEKRkyok0vs4/4AH52lbnOT+qzVQNkI3hVB3bu3Yn9iKYknFrRssgXMHne/RVIIk9xldnNgjj
 yXUi/kUSoXcW7EgXSDvRc55pA3rRtrj0M60hEXWm0BNwR706p7m36DnfgBJbVy+m4RJQ1v6xEyY
 AbrCL3U13ZnxjsBljkROVb5DX056j1KTi3TY0d31Y=
X-Received: by 2002:a5d:5f4d:0:b0:4ec:1f58:3286 with SMTP id
 ffacd0b85a97d-4effbcc109bmr35193891f8f.24.1798494037240; 
 Mon, 28 Dec 2026 13:40:37 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef1efc1999sm65675237f8f.53.2026.12.28.13.40.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 13:40:36 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 28 Dec 2026 21:40:36 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: I1c2e2a9cfe13ae7b32d1ed27a5faad00e60345fd
X-Gerrit-Change-Number: 2497
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2497?usp=email>
X-Gerrit-Commit: 81f4da9809156648c2951cf1425b4501410f480c
In-Reply-To: <gerrit.1798324426000.I1c2e2a9cfe13ae7b32d1ed27a5faad00e60345fd@gerrit.openvpn.net>
References: <gerrit.1798324426000.I1c2e2a9cfe13ae7b32d1ed27a5faad00e60345fd@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4MzI0NDI2MDAwLkkxYzJlMmE5Y2ZlMTNhZTdiMzJkMWVkMjdhNWZhYWQwMGU2MDM0NWZkQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <10d733df754f98812383f670b8f6bec8834ca647-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xiISS-000000005Qp-3HaC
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
Content-Type: multipart/mixed; boundary="===============0154200414403021727=="
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0154200414403021727==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="535zuWcO8v0="; charset=UTF-8

--535zuWcO8v0=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2497?usp=3Demail )

Change subject: ACC: ensure that base64 enc=
oded ACC do not contain special characters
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




diff --git a/src/openvpn/acc=2Ec b/src/openvpn/acc=2Ec
index=
 dae614a=2E=2E25a7793 100644
--- a/src/openvpn/acc=2Ec
+++ b/src/openvpn/ac=
c=2Ec
@@ -49,7 +49,8 @@
     const char *payload_msg =3D NULL;
 
     /* Fo=
r simplicity, we always encode payload to be base64 encoded
-     * if not =
already in base64 format */
+     * if not already in base64 format=2E This=
 also encodes all problematic
+     * characters, so on the management inte=
rface it is only base64 characters */
     if (flags & ACC_MESSAGE_FLAGS_AS=
CII)
     {
         char *b64out =3D NULL;
@@ -82,7 +83,7 @@
     }
     g=
c_free(&gc);
 #endif /* ifdef ENABLE_MANAGEMENT */
-    msg(D_PUSH, "Receiv=
ed custom app control message (protocol '%s'%s)",
+    msg(D_PUSH_DEBUG, "R=
eceived custom app control message (protocol '%s'%s)",
         protocol, f=
ragment ? ", fragment" : "");
 }
 
@@ -222,6 +223,18 @@
         goto err;
=
     }
 
+    if (*buf_cblast(&buf) !=3D 0)
+    {
+        err_reason =3D =
"message not NUL terminated";
+        goto err;
+    }
+
+    if (flags & =
ACC_MESSAGE_FLAGS_BASE64
+        && !string_check_buf(&buf, CC_BASE64 | CC=
_NULL, 0))
+    {
+        err_reason =3D "invalid characters in base64 enc=
oded payload";
+        goto err;
+    }
 
     log_acc_message(c, &buf, pa=
yload_len, protocol, flags);
     gc_free(&gc);
diff --git a/src/openvpn/bu=
ffer=2Ec b/src/openvpn/buffer=2Ec
index 402c5ae=2E=2E2059f2a 100644
--- a/s=
rc/openvpn/buffer=2Ec
+++ b/src/openvpn/buffer=2Ec
@@ -893,11 +893,10 @@
  =
   {
         return true;
     }
-    if ((flags & CC_XDIGIT) && isxdigit(=
c))
+    if ((flags & CC_BASE64) && (isalnum(c) || c =3D=3D '+' || c =3D=3D=
 '/' || c =3D=3D '=3D'))
     {
         return true;
     }
-
     if ((fl=
ags & CC_BLANK) && (c =3D=3D ' ' || c =3D=3D '\t'))
     {
         return =
true;
diff --git a/src/openvpn/buffer=2Eh b/src/openvpn/buffer=2Eh
index 46=
64f0e=2E=2Ecf64661 100644
--- a/src/openvpn/buffer=2Eh
+++ b/src/openvpn/bu=
ffer=2Eh
@@ -1694,7 +1694,7 @@
 #define CC_PRINT  (1 << 7)         /**< pri=
ntable (>=3D 32, !=3D 127) */
 #define CC_PUNCT  (1 << 8)         /**< punc=
tuation \c ispunct() */
 #define CC_SPACE  (1 << 9)         /**< whitespace=
 \c isspace() */
-#define CC_XDIGIT (1 << 10)        /**< hex digit \c isxd=
igit() */
+#define CC_BASE64 (1 << 10)        /**< Base64: isalnum(), plus =
(+), slash(/), equal (=3D)  */
 
 #define CC_BLANK   (1 << 11)       /**< s=
pace or tab */
 #define CC_NEWLINE (1 << 12)       /**< newline */
diff --g=
it a/tests/unit_tests/openvpn/test_acc=2Ec b/tests/unit_tests/openvpn/test_=
acc=2Ec
index bc103b4=2E=2E7c1c356 100644
--- a/tests/unit_tests/openvpn/te=
st_acc=2Ec
+++ b/tests/unit_tests/openvpn/test_acc=2Ec
@@ -82,7 +82,7 @@
  =
   skip();
 #else
     /* ensure that the messages get to mock_msg */
-    =
x_debug_level =3D 3;
+    x_debug_level =3D 7;
     management =3D (void *)=
0x12345678;
     struct gc_arena gc =3D gc_new();
 
@@ -165,6 +165,27 @@
  =
   assert_string_equal(mock_msg_buf, error);
     assert_string_equal(mock_=
managment_buf, "");
 
+    /* last character not NUL */
+    const char msg=
_nonull[] =3D "ACC,power,12,6F,aGVsbG8gdw=3D=3D=3D";
+    buf_set_read(&msg=
_buf, (void *)msg_nonull, sizeof(msg_nonull) - 1);
+    receive_acc_message=
(&c, &msg_buf);
+
+    error =3D "WARNING: Received malformed custom app co=
ntrol channel message "
+            "(message not NUL terminated): 4143432=
c 706f7765 722c3132 2c36462c "
+            "61475673 62473867 64773d3d 3d"=
;
+    assert_string_equal(mock_msg_buf, error);
+    assert_string_equal(m=
ock_managment_buf, "");
+
+    /* Invalid characters present */
+    const =
char invalid_chars_msg[] =3D "ACC,flower,36,6,HELLO\nCLIENT:ENV,username=3D=
admin\nEND\n";
+    buf_set_read(&msg_buf, (void *)invalid_chars_msg, sizeo=
f(invalid_chars_msg));
+    receive_acc_message(&c, &msg_buf);
+    error =
=3D "WARNING: Received malformed custom app control channel message "
+    =
        "(invalid characters in base64 encoded payload): 4143432c 666c6f77 =
"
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
rit-MessageType: merged
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerri=
t-Change-Id: I1c2e2a9cfe13ae7b32d1ed27a5faad00e60345fd
Gerrit-Change-Number=
: 2497
Gerrit-PatchSet: 3
Gerrit-Owner: Arne Schwabe <arne-openvpn@rfc2549=
=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerri=
t-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>

--535zuWcO8v0=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2497?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">ACC: ensure that base64 encoded AC=
C do not contain special characters<br><br>Since we pass the base64 payload=
 directly to the management interface,<br>we should not pass anything that =
might end up breaking the management<br>interface parsing, such as newlines=
=2E That could lead to an attacker<br>faking output from OpenVPN=2E<br><br>=
Remove CC_XDIGIT and replace it with CC_BASE64=2E Adding CC_BASE64 as<br>an=
 additional class would be the highest bit of an integer and would<br>force=
 replacing int/unsigned with either consequent unsigned int or<br>a larger =
integer type like uint64_t=2E<br><br>Also move the debug logging that an ac=
c message is received to<br>D_PUSH_DEBUG=2E<br><br>Reported-By: @tikipiya<b=
r>Change-Id: I1c2e2a9cfe13ae7b32d1ed27a5faad00e60345fd<br>Signed-off-by: Ar=
ne Schwabe &lt;arne@rfc2549=2Eorg&gt;<br>Acked-by: Razvan Cojocaru &lt;razv=
anc@mailbox=2Eorg&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/2497<br>Message-Id: &lt;20261228163532=2E20998-1-gert@greenie=2Emuc=2E=
de&gt;<br>URL: https://lore=2Ekernel=2Eorg/openvpn-devel/20261228163532=2E2=
0998-1-gert@greenie=2Emuc=2Ede<br>Signed-off-by: Gert Doering &lt;gert@gree=
nie=2Emuc=2Ede&gt;<br>---<br>M src/openvpn/acc=2Ec<br>M src/openvpn/buffer=
=2Ec<br>M src/openvpn/buffer=2Eh<br>M tests/unit_tests/openvpn/test_acc=2Ec=
<br>4 files changed, 39 insertions(+), 6 deletions(-)<br><br></pre>
<pre st=
yle=3D"font-family: monospace,monospace; white-space: pre-wrap;"><span>diff=
 --git a/src/openvpn/acc=2Ec b/src/openvpn/acc=2Ec</span><br><span>index da=
e614a=2E=2E25a7793 100644</span><br><span>--- a/src/openvpn/acc=2Ec</span><=
br><span>+++ b/src/openvpn/acc=2Ec</span><br><span>@@ -49,7 +49,8 @@</span>=
<br><span>     const char *payload_msg =3D NULL;</span><br><span> </span><b=
r><span>     /* For simplicity, we always encode payload to be base64 encod=
ed</span><br><span style=3D"color: hsl(0, 100%, 40%);">-     * if not alrea=
dy in base64 format */</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+     * if not already in base64 format=2E This also encodes all problema=
tic</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * character=
s, so on the management interface it is only base64 characters */</span><br=
><span>     if (flags &amp; ACC_MESSAGE_FLAGS_ASCII)</span><br><span>     {=
</span><br><span>         char *b64out =3D NULL;</span><br><span>@@ -82,7 +=
83,7 @@</span><br><span>     }</span><br><span>     gc_free(&amp;gc);</span=
><br><span> #endif /* ifdef ENABLE_MANAGEMENT */</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-    msg(D_PUSH, &quot;Received custom app contro=
l message (protocol &#39;%s&#39;%s)&quot;,</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    msg(D_PUSH_DEBUG, &quot;Received custom app cont=
rol message (protocol &#39;%s&#39;%s)&quot;,</span><br><span>         proto=
col, fragment ? &quot;, fragment&quot; : &quot;&quot;);</span><br><span> }<=
/span><br><span> </span><br><span>@@ -222,6 +223,18 @@</span><br><span>    =
     goto err;</span><br><span>     }</span><br><span> </span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    if (*buf_cblast(&amp;buf) !=3D 0)</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        err_reason =3D &quot;messag=
e not NUL terminated&quot;;</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+        goto err;</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    if (flags &amp; ACC_MES=
SAGE_FLAGS_BASE64</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      &amp;&amp; !string_check_buf(&amp;buf, CC_BASE64 | CC_NULL, 0))</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        err_reason =3D &quot;invalid ch=
aracters in base64 encoded payload&quot;;</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+        goto err;</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    }</span><br><span> </span><br><span>     log_acc_me=
ssage(c, &amp;buf, payload_len, protocol, flags);</span><br><span>     gc_f=
ree(&amp;gc);</span><br><span>diff --git a/src/openvpn/buffer=2Ec b/src/ope=
nvpn/buffer=2Ec</span><br><span>index 402c5ae=2E=2E2059f2a 100644</span><br=
><span>--- a/src/openvpn/buffer=2Ec</span><br><span>+++ b/src/openvpn/buffe=
r=2Ec</span><br><span>@@ -893,11 +893,10 @@</span><br><span>     {</span><b=
r><span>         return true;</span><br><span>     }</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    if ((flags &amp; CC_XDIGIT) &amp;&amp; =
isxdigit(c))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if =
((flags &amp; CC_BASE64) &amp;&amp; (isalnum(c) || c =3D=3D &#39;+&#39; || =
c =3D=3D &#39;/&#39; || c =3D=3D &#39;=3D&#39;))</span><br><span>     {</sp=
an><br><span>         return true;</span><br><span>     }</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-</span><br><span>     if ((flags &amp; =
CC_BLANK) &amp;&amp; (c =3D=3D &#39; &#39; || c =3D=3D &#39;\t&#39;))</span=
><br><span>     {</span><br><span>         return true;</span><br><span>dif=
f --git a/src/openvpn/buffer=2Eh b/src/openvpn/buffer=2Eh</span><br><span>i=
ndex 4664f0e=2E=2Ecf64661 100644</span><br><span>--- a/src/openvpn/buffer=
=2Eh</span><br><span>+++ b/src/openvpn/buffer=2Eh</span><br><span>@@ -1694,=
7 +1694,7 @@</span><br><span> #define CC_PRINT  (1 &lt;&lt; 7)         /**&=
lt; printable (&gt;=3D 32, !=3D 127) */</span><br><span> #define CC_PUNCT  =
(1 &lt;&lt; 8)         /**&lt; punctuation \c ispunct() */</span><br><span>=
 #define CC_SPACE  (1 &lt;&lt; 9)         /**&lt; whitespace \c isspace() *=
/</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#define CC_XDIGIT (1=
 &lt;&lt; 10)        /**&lt; hex digit \c isxdigit() */</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+#define CC_BASE64 (1 &lt;&lt; 10)      =
  /**&lt; Base64: isalnum(), plus (+), slash(/), equal (=3D)  */</span><br>=
<span> </span><br><span> #define CC_BLANK   (1 &lt;&lt; 11)       /**&lt; s=
pace or tab */</span><br><span> #define CC_NEWLINE (1 &lt;&lt; 12)       /*=
*&lt; newline */</span><br><span>diff --git a/tests/unit_tests/openvpn/test=
_acc=2Ec b/tests/unit_tests/openvpn/test_acc=2Ec</span><br><span>index bc10=
3b4=2E=2E7c1c356 100644</span><br><span>--- a/tests/unit_tests/openvpn/test=
_acc=2Ec</span><br><span>+++ b/tests/unit_tests/openvpn/test_acc=2Ec</span>=
<br><span>@@ -82,7 +82,7 @@</span><br><span>     skip();</span><br><span> #=
else</span><br><span>     /* ensure that the messages get to mock_msg */</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-    x_debug_level =3D 3;=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    x_debug_level =
=3D 7;</span><br><span>     management =3D (void *)0x12345678;</span><br><s=
pan>     struct gc_arena gc =3D gc_new();</span><br><span> </span><br><span=
>@@ -165,6 +165,27 @@</span><br><span>     assert_string_equal(mock_msg_buf=
, error);</span><br><span>     assert_string_equal(mock_managment_buf, &quo=
t;&quot;);</span><br><span> </span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    /* last character not NUL */</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    const char msg_nonull[] =3D &quot;ACC,power,12,6F=
,aGVsbG8gdw=3D=3D=3D&quot;;</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    buf_set_read(&amp;msg_buf, (void *)msg_nonull, sizeof(msg_nonul=
l) - 1);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    receive=
_acc_message(&amp;c, &amp;msg_buf);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 error =3D &quot;WARNING: Received malformed custom app control channel mes=
sage &quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
    &quot;(message not NUL terminated): 4143432c 706f7765 722c3132 2c36462c=
 &quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            =
&quot;61475673 62473867 64773d3d 3d&quot;;</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    assert_string_equal(mock_msg_buf, error);</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_string_equal(mo=
ck_managment_buf, &quot;&quot;);</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /*=
 Invalid characters present */</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    const char invalid_chars_msg[] =3D &quot;ACC,flower,36,6,HEL=
LO\nCLIENT:ENV,username=3Dadmin\nEND\n&quot;;</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    buf_set_read(&amp;msg_buf, (void *)invalid_ch=
ars_msg, sizeof(invalid_chars_msg));</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    receive_acc_message(&amp;c, &amp;msg_buf);</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    error =3D &quot;WARNING: Re=
ceived malformed custom app control channel message &quot;</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+            &quot;(invalid character=
s in base64 encoded payload): 4143432c 666c6f77 &quot;</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+            &quot;65722c33 362c362c 4845=
4c4c 4f0a434c 49454e54 3a454e5[more=2E=2E=2E]&quot;;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_string_equal(mock_msg_buf, err=
or);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_stri=
ng_equal(mock_managment_buf, &quot;&quot;);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+</span><br><span>     x_debug_level =3D 0;</span><b=
r><span>     management =3D NULL;</span><br><span>     gc_free(&amp;gc);</s=
pan><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c=
/openvpn/+/2497?usp=3Demail">change 2497</a>=2E To unsubscribe, or for help=
 writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/sett=
ings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://sche=
ma=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http:=
//schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2E=
openvpn=2Enet/c/openvpn/+/2497?usp=3Demail"/><meta itemprop=3D"name" conten=
t=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Messag=
eType: merged </div>
<div style=3D"display:none"> Gerrit-Project: openvpn <=
/div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=
=3D"display:none"> Gerrit-Change-Id: I1c2e2a9cfe13ae7b32d1ed27a5faad00e6034=
5fd </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2497 </div>
<=
div style=3D"display:none"> Gerrit-PatchSet: 3 </div>
<div style=3D"display=
:none"> Gerrit-Owner: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div=
>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;ra=
zvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: open=
vpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>

</body></=
html>
--535zuWcO8v0=--


--===============0154200414403021727==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0154200414403021727==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0154200414403021727==--

