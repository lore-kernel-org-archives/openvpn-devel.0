Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7136D606A31A
	for <openvpn-devel@archiver.kernel.org>; Sat, 26 Dec 2026 22:51:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=OFePxNqc;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=kKpbU/7Z;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Gl315Ly8;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Q6i/Vj8Y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=I4oYlj0xkN3YB3i6V9NmN3qWLp+ldX2HnEtj4s0cmrU=; b=OFePxNqcOOZvrzPE5IVj9Skv7Z
	LBVzBmtwiXQoINnlBy5dGg0tebxAI3w2Pz48d+SahEptM7Pi7TrsTAk3pgqC+/0a7m9W3BUeydpcs
	wTWbnSYpLy/DzZNjK0T1rDhlc9vJ2oqtXSRNBsg4jPkWSPl03vR0LJoVmrQbLRDhviP4=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xhabb-000000002cX-2ERk;
	Sat, 26 Dec 2026 22:51:15 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xhabZ-000000002cP-40uK
 for openvpn-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 22:51:13 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=SLaZVGqZ6T8+0BA/eVzr3iO7nSKzanMNGZUI7oyqfC4=; b=kKpbU/7ZGHEN8bO1KqUeZIZLVs
 2c2wlNu7lTHHi6ncwVZ1ULtjVbH7eOPubDp1qRsprdQRHZBE6Q8mjU3jb8oHfEd+WwigNotaD+F+Z
 mBvW3rJErcz0iJfGyrmdFL03zS9RjDlJ3WEJ0u+jg/oi6+jMRn7PpDdJMCX7MscCu2fg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=SLaZVGqZ6T8+0BA/eVzr3iO7nSKzanMNGZUI7oyqfC4=; b=Gl315Ly8jnWeoZxEaQ1wM2CUOn
 oPc3ACtoYHTaAo+pH6o0c62f0iKk1y3USKRZ5mJL0y+Ba/AAqnFJAhTh8OgZW93nzcVQiaefwAKAL
 kr5JJjDssbRYejaT6FpZwY85hvOFXAk7KoFqWswyyIcF039jovxA+YnCXv0NKc3GfEUc=;
Received: from mail-wm1-f54.google.com ([209.85.128.54])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xhabY-0000000037v-2DaB for openvpn-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 22:51:13 +0000
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4bcb9d0f8c0so30845395e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Sat, 26 Dec 2026 14:51:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798325466; x=1798930266; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=SLaZVGqZ6T8+0BA/eVzr3iO7nSKzanMNGZUI7oyqfC4=;
 b=Q6i/Vj8YCq/fw8vm1ETfWsPdA/Yxus738YrrKZLyQcy9uw6w76NfrhbitPjz/kASrQ
 HNqF0deeZp0E6Jeyz2to+9CoOAKWVRXjBivw5PczXde3gXtLrc+hkMZPbWDlJJgnxmiS
 FfX6rsr0Feq/smdNf+hTs3Yx5jTiddfjbwIbW6DF72SKAtfVRugRiDvWIwulUUwxeByh
 tP/VJHMlPJo/k52jegbDxj4KSKD7o+5d3hlPjw7AnKi/AMPxp0kTJX/pwZql7kNwA8HY
 YWguYUNUXexBV7l9fBNx7xI8dFjp33HeyRA0cryDWcUFNYKXyoOurGN4MketR4eCyfQj
 Q5AQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798325466; x=1798930266;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=SLaZVGqZ6T8+0BA/eVzr3iO7nSKzanMNGZUI7oyqfC4=;
 b=zNT3cXwtHivtziSDb94JmRhXs192KXIdKXFS3xkpEGmKu/UUfLsLY+gUxeehzg83zp
 X1GOTiSl7K0HvumzWruWTPlNEN+NgmOsqzeCKnsPHhIlObZTSWtl+MIAyw5lmrqiylgD
 Vh35dNgMU+Re7FYa71OsgzJd26p+a2uaX073gtLjsoqd/VmrAkS9cYyh5p/eFpkWsnsu
 mbdBQ0Q9BmpbieyMCK+O54enc8nrULZx84q+T2jhN2BY5EXax9y7qcCM/gEnwaxqVP8V
 zmAsDxEp8nARcH1rGPNqFQKIAzAbiGftD4qvleWD2/3Nbg1/b+ed4axzBdCuB4eUO8d0
 SkLg==
X-Gm-Message-State: AB4q+uHOW0bQ4xW4kSZbhS/OzvpwRcDE/+aD7tIHxEHvhqMlNxXRtkPh
 ytZE5wFrk8vZ23FU+CaTJqHtx0AkO4mndn9YaIY4AgJtt3aIg0Wv+6SsaJ0fup5RGMm12ySqPwB
 1tBxAiLzarxVgUpMYyeOmYHxKJkSp2AzLcaT56GmyayAJp6chIxvhiRWhn9nXBDbEjJIx/cqYLX
 bJw5uKaQ==
X-Gm-Gg: AZFdTZf7lRoL07SX/ig4wUxZMk1QC50UN2GLTGRON9P7KDY4HAF13/aYnrMka8r8a7q
 r1Vs2hXyTgiC6yZHIgYEV6EGCV9OdREBNbbaQQA3SlZXBTFyxnOGBvqLdDRgmSHfBqMjhB+IfEs
 h6oPoB+jbwOcasxLRRRAgADfL5rASVjgCaJZ7qB4G6YlnMHDpik3nXdSh9QEUJXsO6TVCzG4tju
 u7rmakNA5MH9JDQt+7HP4O/YNMiidGC/nukdIBzqxkdfKDMWR/VtWmw5R9zy1SaEQZuBWfwGSmb
 RVMvHbQlNUi5nAQQxw9IRuWDiIVMw4QNfGYRtzVhGir7yPplIho1OEdtIppaooHuSKIvXo+h1hx
 xaKnWNPas2FP/a1lk75v8L3ei6t9U7CYhtY46i1AI/DShSKBdxhZygoJ/P4+62vqhidR5uKnIZs
 K/M+iEJRMX/C665Pz3QqC+KdEnNlWoNAVJZ22GORKv++McqrzYiwgqOrS/qKdRtVc3KS/X6pioF
 gUhXFPZBlhDZGdXwwmflUxM1e84CptupiUDhPeLZXOy05jfagqpdbWSf7797NFwkSyJ1VbuSbPO
 am2tNKe4RFl/ytYo14bBd62wcODaKSn957SBEaIlm1I3eFVA6TefbEV/jY/hPNaUGKeXhkHqcYF
 TwC/t9ekSng3SL/hvb90any33xU2dTK39F4G6tPIdxB7cxL1I+1ee1MB54swZrupkewFsF2utwE
 pKOEE+vGRPmPqEGUZTTwESYJw4SHmh2Psv734KUQ==
X-Received: by 2002:a05:600c:6995:b0:4bd:a1a5:4503 with SMTP id
 5b1f17b1804b1-4bdcf80943bmr253066905e9.0.1798325465771; 
 Sat, 26 Dec 2026 14:51:05 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdcebd9c2csm303465985e9.2.2026.12.26.14.51.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 14:51:05 -0800 (PST)
X-Google-Original-From: "Arne Schwabe (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sat, 26 Dec 2026 22:51:04 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I1c2e2a9cfe13ae7b32d1ed27a5faad00e60345fd
X-Gerrit-Change-Number: 2497
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2497?usp=email>
X-Gerrit-Commit: a2b4b21c210e0b62858d334a95d25774f55e0f06
In-Reply-To: <gerrit.1798324426000.I1c2e2a9cfe13ae7b32d1ed27a5faad00e60345fd@gerrit.openvpn.net>
References: <gerrit.1798324426000.I1c2e2a9cfe13ae7b32d1ed27a5faad00e60345fd@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4MzI0NDI2MDAwLkkxYzJlMmE5Y2ZlMTNhZTdiMzJkMWVkMjdhNWZhYWQwMGU2MDM0NWZkQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <8f0a1d225d16b17bfae94cb0df54634cf86a0f38-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xhabY-0000000037v-2DaB
Subject: [Openvpn-devel] [S] Change in openvpn[master]: ACC: ensure that
 base64 encoded ACC do not contain special characeters
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Arne Schwabe \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: arne-openvpn@rfc2549.org, openvpn-devel@lists.sourceforge.net
Cc: "Arne Schwabe \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============2978015839906342243=="
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MISSING_HEADERS,
	SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2978015839906342243==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="5qyeFnKs2Cc="; charset=UTF-8

--5qyeFnKs2Cc=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Arne Schwabe has uploaded a new patch set (#2)=2E ( https://gerrit=2Eopenvp=
n=2Enet/c/openvpn/+/2497?usp=3Demail )


Change subject: ACC: ensure that b=
ase64 encoded ACC do not contain special characeters
=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

ACC: ensure that base64 encoded AC=
C do not contain special characeters

Since we pass the base64 payload dire=
ctly to the management interface,
we should not pass anything that might en=
d up break the management
interface parsing, such as newlines=2E That could=
 lead to an attacker
faking output from OpenVPN=2E

Remove CC_XDIGIT and re=
place it with CC_BASE64=2E Adding CC_BASE64 as
an additional class would be=
 the highest bit of an integer and would
force replacing int/unsigned with =
either consequent unsigned int or
a larger integer type like uint64_t=2E

A=
lso move the debug logging that an acc message is received to
D_PUSH_DEBUG=
=2E

Reported-By: @tikipiya
Change-Id: I1c2e2a9cfe13ae7b32d1ed27a5faad00e60=
345fd
Signed-off-by: Arne Schwabe <arne@rfc2549=2Eorg>
---
M src/openvpn/ac=
c=2Ec
M src/openvpn/buffer=2Ec
M src/openvpn/buffer=2Eh
M tests/unit_tests/=
openvpn/test_acc=2Ec
4 files changed, 39 insertions(+), 6 deletions(-)


  =
git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/97/2497/2
=

diff --git a/src/openvpn/acc=2Ec b/src/openvpn/acc=2Ec
index dae614a=2E=2E=
25a7793 100644
--- a/src/openvpn/acc=2Ec
+++ b/src/openvpn/acc=2Ec
@@ -49,7=
 +49,8 @@
     const char *payload_msg =3D NULL;
 
     /* For simplicity, =
we always encode payload to be base64 encoded
-     * if not already in bas=
e64 format */
+     * if not already in base64 format=2E This also encodes =
all problematic
+     * characters, so on the management interface it is on=
ly base64 characters */
     if (flags & ACC_MESSAGE_FLAGS_ASCII)
     {
  =
       char *b64out =3D NULL;
@@ -82,7 +83,7 @@
     }
     gc_free(&gc);
 =
#endif /* ifdef ENABLE_MANAGEMENT */
-    msg(D_PUSH, "Received custom app =
control message (protocol '%s'%s)",
+    msg(D_PUSH_DEBUG, "Received custom=
 app control message (protocol '%s'%s)",
         protocol, fragment ? ", f=
ragment" : "");
 }
 
@@ -222,6 +223,18 @@
         goto err;
     }
 
+    =
if (*buf_cblast(&buf) !=3D 0)
+    {
+        err_reason =3D "message not N=
UL terminated";
+        goto err;
+    }
+
+    if (flags & ACC_MESSAGE_FL=
AGS_BASE64
+        && !string_check_buf(&buf, CC_BASE64 | CC_NULL, 0))
+  =
  {
+        err_reason =3D "invalid characters in base64 encoded payload";=

+        goto err;
+    }
 
     log_acc_message(c, &buf, payload_len, pro=
tocol, flags);
     gc_free(&gc);
diff --git a/src/openvpn/buffer=2Ec b/src=
/openvpn/buffer=2Ec
index 402c5ae=2E=2E2059f2a 100644
--- a/src/openvpn/buf=
fer=2Ec
+++ b/src/openvpn/buffer=2Ec
@@ -893,11 +893,10 @@
     {
         =
return true;
     }
-    if ((flags & CC_XDIGIT) && isxdigit(c))
+    if ((=
flags & CC_BASE64) && (isalnum(c) || c =3D=3D '+' || c =3D=3D '/' || c =3D=
=3D '=3D'))
     {
         return true;
     }
-
     if ((flags & CC_BLAN=
K) && (c =3D=3D ' ' || c =3D=3D '\t'))
     {
         return true;
diff --=
git a/src/openvpn/buffer=2Eh b/src/openvpn/buffer=2Eh
index 4664f0e=2E=2Ecf=
64661 100644
--- a/src/openvpn/buffer=2Eh
+++ b/src/openvpn/buffer=2Eh
@@ -=
1694,7 +1694,7 @@
 #define CC_PRINT  (1 << 7)         /**< printable (>=3D =
32, !=3D 127) */
 #define CC_PUNCT  (1 << 8)         /**< punctuation \c is=
punct() */
 #define CC_SPACE  (1 << 9)         /**< whitespace \c isspace()=
 */
-#define CC_XDIGIT (1 << 10)        /**< hex digit \c isxdigit() */
+#d=
efine CC_BASE64 (1 << 10)        /**< Base64: isalnum(), plus (+), slash(/)=
, equal (=3D)  */
 
 #define CC_BLANK   (1 << 11)       /**< space or tab *=
/
 #define CC_NEWLINE (1 << 12)       /**< newline */
diff --git a/tests/un=
it_tests/openvpn/test_acc=2Ec b/tests/unit_tests/openvpn/test_acc=2Ec
index=
 bc103b4=2E=2E7c1c356 100644
--- a/tests/unit_tests/openvpn/test_acc=2Ec
++=
+ b/tests/unit_tests/openvpn/test_acc=2Ec
@@ -82,7 +82,7 @@
     skip();
 #=
else
     /* ensure that the messages get to mock_msg */
-    x_debug_level=
 =3D 3;
+    x_debug_level =3D 7;
     management =3D (void *)0x12345678;
 =
    struct gc_arena gc =3D gc_new();
 
@@ -165,6 +165,27 @@
     assert_str=
ing_equal(mock_msg_buf, error);
     assert_string_equal(mock_managment_buf=
, "");
 
+    /* last character not NUL */
+    const char msg_nonull[] =3D=
 "ACC,power,12,6F,aGVsbG8gdw=3D=3D=3D";
+    buf_set_read(&msg_buf, (void *=
)msg_nonull, sizeof(msg_nonull) - 1);
+    receive_acc_message(&c, &msg_buf=
);
+
+    error =3D "WARNING: Received malformed custom app control channel=
 message "
+            "(message not NUL terminated): 4143432c 706f7765 72=
2c3132 2c36462c "
+            "61475673 62473867 64773d3d 3d";
+    assert=
_string_equal(mock_msg_buf, error);
+    assert_string_equal(mock_managment=
_buf, "");
+
+    /* Invalid characters present */
+    const char invalid_=
chars_msg[] =3D "ACC,flower,36,6,HELLO\nCLIENT:ENV,username=3Dadmin\nEND\n"=
;
+    buf_set_read(&msg_buf, (void *)invalid_chars_msg, sizeof(invalid_cha=
rs_msg));
+    receive_acc_message(&c, &msg_buf);
+    error =3D "WARNING: =
Received malformed custom app control channel message "
+            "(inva=
lid characters in base64 encoded payload): 4143432c 666c6f77 "
+           =
 "65722c33 362c362c 48454c4c 4f0a434c 49454e54 3a454e5[more=2E=2E=2E]";
+  =
  assert_string_equal(mock_msg_buf, error);
+    assert_string_equal(mock_m=
anagment_buf, "");
+
     x_debug_level =3D 0;
     management =3D NULL;
  =
   gc_free(&gc);

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/2497?usp=3Demail
To unsubscribe, or for help writing mail filters, vis=
it https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType:=
 newpatchset
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id=
: I1c2e2a9cfe13ae7b32d1ed27a5faad00e60345fd
Gerrit-Change-Number: 2497
Gerr=
it-PatchSet: 2
Gerrit-Owner: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerr=
it-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>

--5qyeFnKs2Cc=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Arne Schwabe <str=
ong>uploaded patch set #2</strong> to this change=2E</p><p><a href=3D"https=
://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2497?usp=3Demail">View Change</a></p>=
<pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-spac=
e: pre-wrap;">ACC: ensure that base64 encoded ACC do not contain special ch=
araceters<br><br>Since we pass the base64 payload directly to the managemen=
t interface,<br>we should not pass anything that might end up break the man=
agement<br>interface parsing, such as newlines=2E That could lead to an att=
acker<br>faking output from OpenVPN=2E<br><br>Remove CC_XDIGIT and replace =
it with CC_BASE64=2E Adding CC_BASE64 as<br>an additional class would be th=
e highest bit of an integer and would<br>force replacing int/unsigned with =
either consequent unsigned int or<br>a larger integer type like uint64_t=2E=
<br><br>Also move the debug logging that an acc message is received to<br>D=
_PUSH_DEBUG=2E<br><br>Reported-By: @tikipiya<br>Change-Id: I1c2e2a9cfe13ae7=
b32d1ed27a5faad00e60345fd<br>Signed-off-by: Arne Schwabe &lt;arne@rfc2549=
=2Eorg&gt;<br>---<br>M src/openvpn/acc=2Ec<br>M src/openvpn/buffer=2Ec<br>M=
 src/openvpn/buffer=2Eh<br>M tests/unit_tests/openvpn/test_acc=2Ec<br>4 fil=
es changed, 39 insertions(+), 6 deletions(-)<br><br></pre><pre class=3D"blo=
cks" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">git=
 pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/97/2497/2</pr=
e><pre style=3D"font-family: monospace,monospace; white-space: pre-wrap;"><=
span>diff --git a/src/openvpn/acc=2Ec b/src/openvpn/acc=2Ec</span><br><span=
>index dae614a=2E=2E25a7793 100644</span><br><span>--- a/src/openvpn/acc=2E=
c</span><br><span>+++ b/src/openvpn/acc=2Ec</span><br><span>@@ -49,7 +49,8 =
@@</span><br><span>     const char *payload_msg =3D NULL;</span><br><span> =
</span><br><span>     /* For simplicity, we always encode payload to be bas=
e64 encoded</span><br><span style=3D"color: hsl(0, 100%, 40%);">-     * if =
not already in base64 format */</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+     * if not already in base64 format=2E This also encodes all=
 problematic</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * =
characters, so on the management interface it is only base64 characters */<=
/span><br><span>     if (flags &amp; ACC_MESSAGE_FLAGS_ASCII)</span><br><sp=
an>     {</span><br><span>         char *b64out =3D NULL;</span><br><span>@=
@ -82,7 +83,7 @@</span><br><span>     }</span><br><span>     gc_free(&amp;g=
c);</span><br><span> #endif /* ifdef ENABLE_MANAGEMENT */</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-    msg(D_PUSH, &quot;Received custom a=
pp control message (protocol &#39;%s&#39;%s)&quot;,</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    msg(D_PUSH_DEBUG, &quot;Received cust=
om app control message (protocol &#39;%s&#39;%s)&quot;,</span><br><span>   =
      protocol, fragment ? &quot;, fragment&quot; : &quot;&quot;);</span><b=
r><span> }</span><br><span> </span><br><span>@@ -222,6 +223,18 @@</span><br=
><span>         goto err;</span><br><span>     }</span><br><span> </span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    if (*buf_cblast(&amp;buf=
) !=3D 0)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+        err_reason =3D &=
quot;message not NUL terminated&quot;;</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+        goto err;</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (flags &a=
mp; ACC_MESSAGE_FLAGS_BASE64</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+        &amp;&amp; !string_check_buf(&amp;buf, CC_BASE64 | CC_NULL=
, 0))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        err_reason =3D &quot=
;invalid characters in base64 encoded payload&quot;;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        goto err;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span> </span><br><span> =
    log_acc_message(c, &amp;buf, payload_len, protocol, flags);</span><br><=
span>     gc_free(&amp;gc);</span><br><span>diff --git a/src/openvpn/buffer=
=2Ec b/src/openvpn/buffer=2Ec</span><br><span>index 402c5ae=2E=2E2059f2a 10=
0644</span><br><span>--- a/src/openvpn/buffer=2Ec</span><br><span>+++ b/src=
/openvpn/buffer=2Ec</span><br><span>@@ -893,11 +893,10 @@</span><br><span> =
    {</span><br><span>         return true;</span><br><span>     }</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-    if ((flags &amp; CC_XDIGIT=
) &amp;&amp; isxdigit(c))</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    if ((flags &amp; CC_BASE64) &amp;&amp; (isalnum(c) || c =3D=3D &#=
39;+&#39; || c =3D=3D &#39;/&#39; || c =3D=3D &#39;=3D&#39;))</span><br><sp=
an>     {</span><br><span>         return true;</span><br><span>     }</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span>     if (=
(flags &amp; CC_BLANK) &amp;&amp; (c =3D=3D &#39; &#39; || c =3D=3D &#39;\t=
&#39;))</span><br><span>     {</span><br><span>         return true;</span>=
<br><span>diff --git a/src/openvpn/buffer=2Eh b/src/openvpn/buffer=2Eh</spa=
n><br><span>index 4664f0e=2E=2Ecf64661 100644</span><br><span>--- a/src/ope=
nvpn/buffer=2Eh</span><br><span>+++ b/src/openvpn/buffer=2Eh</span><br><spa=
n>@@ -1694,7 +1694,7 @@</span><br><span> #define CC_PRINT  (1 &lt;&lt; 7)  =
       /**&lt; printable (&gt;=3D 32, !=3D 127) */</span><br><span> #define=
 CC_PUNCT  (1 &lt;&lt; 8)         /**&lt; punctuation \c ispunct() */</span=
><br><span> #define CC_SPACE  (1 &lt;&lt; 9)         /**&lt; whitespace \c =
isspace() */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#define C=
C_XDIGIT (1 &lt;&lt; 10)        /**&lt; hex digit \c isxdigit() */</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+#define CC_BASE64 (1 &lt;&lt=
; 10)        /**&lt; Base64: isalnum(), plus (+), slash(/), equal (=3D)  */=
</span><br><span> </span><br><span> #define CC_BLANK   (1 &lt;&lt; 11)     =
  /**&lt; space or tab */</span><br><span> #define CC_NEWLINE (1 &lt;&lt; 1=
2)       /**&lt; newline */</span><br><span>diff --git a/tests/unit_tests/o=
penvpn/test_acc=2Ec b/tests/unit_tests/openvpn/test_acc=2Ec</span><br><span=
>index bc103b4=2E=2E7c1c356 100644</span><br><span>--- a/tests/unit_tests/o=
penvpn/test_acc=2Ec</span><br><span>+++ b/tests/unit_tests/openvpn/test_acc=
=2Ec</span><br><span>@@ -82,7 +82,7 @@</span><br><span>     skip();</span><=
br><span> #else</span><br><span>     /* ensure that the messages get to moc=
k_msg */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    x_debug_l=
evel =3D 3;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    x_de=
bug_level =3D 7;</span><br><span>     management =3D (void *)0x12345678;</s=
pan><br><span>     struct gc_arena gc =3D gc_new();</span><br><span> </span=
><br><span>@@ -165,6 +165,27 @@</span><br><span>     assert_string_equal(mo=
ck_msg_buf, error);</span><br><span>     assert_string_equal(mock_managment=
_buf, &quot;&quot;);</span><br><span> </span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    /* last character not NUL */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    const char msg_nonull[] =3D &quot;ACC=
,power,12,6F,aGVsbG8gdw=3D=3D=3D&quot;;</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    buf_set_read(&amp;msg_buf, (void *)msg_nonull, size=
of(msg_nonull) - 1);</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    receive_acc_message(&amp;c, &amp;msg_buf);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    error =3D &quot;WARNING: Received malformed custom app control=
 channel message &quot;</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+            &quot;(message not NUL terminated): 4143432c 706f7765 722c3=
132 2c36462c &quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
            &quot;61475673 62473867 64773d3d 3d&quot;;</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    assert_string_equal(mock_msg_buf, er=
ror);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_str=
ing_equal(mock_managment_buf, &quot;&quot;);</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    /* Invalid characters present */</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    const char invalid_chars_msg[] =3D &quot;ACC,flo=
wer,36,6,HELLO\nCLIENT:ENV,username=3Dadmin\nEND\n&quot;;</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    buf_set_read(&amp;msg_buf, (void =
*)invalid_chars_msg, sizeof(invalid_chars_msg));</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    receive_acc_message(&amp;c, &amp;msg_buf);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    error =3D &quot=
;WARNING: Received malformed custom app control channel message &quot;</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+            &quot;(inval=
id characters in base64 encoded payload): 4143432c 666c6f77 &quot;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+            &quot;65722c33 3=
62c362c 48454c4c 4f0a434c 49454e54 3a454e5[more=2E=2E=2E]&quot;;</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    assert_string_equal(mock_m=
sg_buf, error);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
assert_string_equal(mock_managment_buf, &quot;&quot;);</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+</span><br><span>     x_debug_level =3D =
0;</span><br><span>     management =3D NULL;</span><br><span>     gc_free(&=
amp;gc);</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopen=
vpn=2Enet/c/openvpn/+/2497?usp=3Demail">change 2497</a>=2E To unsubscribe, =
or for help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=
=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"=
http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemty=
pe=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/2497?usp=3Demail"/><meta itemprop=3D"n=
ame" content=3D"View Change"/></div></div>

<div style=3D"display:none"> Ge=
rrit-MessageType: newpatchset </div>
<div style=3D"display:none"> Gerrit-Pr=
oject: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </=
div>
<div style=3D"display:none"> Gerrit-Change-Id: I1c2e2a9cfe13ae7b32d1ed=
27a5faad00e60345fd </div>
<div style=3D"display:none"> Gerrit-Change-Number=
: 2497 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div s=
tyle=3D"display:none"> Gerrit-Owner: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt=
;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>

</body></html>
--5qyeFnKs2Cc=--


--===============2978015839906342243==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2978015839906342243==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2978015839906342243==--

