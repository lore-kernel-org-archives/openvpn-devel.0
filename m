Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54175606A31A
	for <openvpn-devel@archiver.kernel.org>; Sat, 26 Dec 2026 22:34:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=nJz9QUk2;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=cRaQlgAZ;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=J1Y1Srf0;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=FSWIlCXH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=/oHFiIDdoOMmlIEXhRoRzTUt9x6qkU735NwlEinqZSA=; b=nJz9QUk2AFQLZ4YKutu0b1FDjc
	qwG7lD3MccA8JbB4NQN3LDDosxeftVVTj+nlgPPpdkk5MMa8m2ex1zp7YvsLMeNN2wn09jssIkCnz
	7m8PllgnNZxyUCstx+M44/1PmwhfSgZL+MlRa50aBO094QlYtIPi9RdtpWWQ1qN4iyW8=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xhaKr-00000000164-2xkg;
	Sat, 26 Dec 2026 22:33:57 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xhaKq-0000000015v-0ZbJ
 for openvpn-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 22:33:56 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:Date:From
 :Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=fKylnKuwCo2mSAlbF2Hab8IuV0MTqKYtwRDglmmVNDA=; b=cRaQlgAZy0z7GIb9QV/FnsgF5T
 U6XYE/siOk3oe4YvXtnKVnDoVZMqpbHCJo8sGQx/dsVRdMVpp3nhoemZVnR0i37Y5+3iWUki7sTxT
 Vn3XBkGgb9URLG1cUiy0sT+8xtKklo48Aef+3dRDxp8uOETXTc5r3tx+xgjSnyvLK3dA=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:Date:From:Sender:To:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=fKylnKuwCo2mSAlbF2Hab8IuV0MTqKYtwRDglmmVNDA=; b=J1Y1Srf0zUR5CYIpnLOysg2TW3
 IjCEPodlKoZQylU76IG3W5jZhJQCkkb3skV5yuBA7Qm8gmsfLE+klCUACkNsYkTf/0the2kJ7Pb6z
 61rBJgGZzdTDqH5vbZFO9mpHeBZz1yn8DeKfkf5Fr6OouID4lPCDbrVLL3nMDCwIUtco=;
Received: from mail-wm1-f44.google.com ([209.85.128.44])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xhaKo-000000002kT-3Wko for openvpn-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 22:33:56 +0000
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4bd84544573so29212875e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Sat, 26 Dec 2026 14:33:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798324428; x=1798929228; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :date:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=fKylnKuwCo2mSAlbF2Hab8IuV0MTqKYtwRDglmmVNDA=;
 b=FSWIlCXHcr4C7nRUNHlTIrRQ1Egn2d831yxvX+3B+tYqATokIyKeZMJYmnlLwyfNL7
 Sd23NsBJ8BJ7UTbRfqnN0OR/XQ3q0KBK3hhkRZI6YeFWw/pyqXUnIkUBuHE3HOiyHVBD
 NUJmGlUCIq14nEe1VSru9Wd6MewwuQN41ZzpAY6jlu5wbY3tSUil+fbxMzXZLgD+983R
 OMbzNHtdJyvUL+Jm1Je8jwyxSm6A2ezGO69bbKS1bPDINI5O1mLYQdYILG8r3jz2cbKd
 lHczN9c1E16z2n13AbE2xc8/3HdMaQVho2jDsh65qcO42ZtQfxWSSL2U0ssDS3hIwjG7
 +s1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798324428; x=1798929228;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fKylnKuwCo2mSAlbF2Hab8IuV0MTqKYtwRDglmmVNDA=;
 b=wXJ9Zt+CLn906aC4EEdD57mRboKPSyY5nZA2d13YgqsTJNMtim9OtvDW5/vpPnhUx8
 kgytLmoKttNuTEAiGj6lyH05Fu3jtWJY3hJ11+j6S8du0owVBtxXENJzXBLKMeCQR6sb
 5rjN+HIh5Vg7Itrf1DxRiGmBZoBPQxatn0bQwdhDCLiVlwv9OIZXCI9e4eiRt80TW+pY
 Dqw8Xo77eSPW4Q+2JS4vkucl72janbcv+3Tt47maVmNhkscvXa4O3SkSHpHTvVN7Wi4O
 SnCA/CujsggtDV/rGwXhaXPW/i4KcDNAj8PrbW7EMiQWoPxrw8QUQP76k9rjU6KujUND
 WJWw==
X-Gm-Message-State: AB4q+uHAvGk48n0GbmonL6xCO/VVIBTx8X62tdA7tsRA7lp/z+xJr6h/
 ZvNS1kpG/yqQZkUC4f17z3zdlPt1+rTTekqXSSf52KKjSFsLVMq1mVMfU09pBWw+kTwn7lsbQC5
 u3k7aujI459aYnyixxyG3urU5/y+hh5S+RPCtKEPZ69KOB0WmJbs6Zk2WVPsUkI7m81XuspaP0G
 PdjdsImg==
X-Gm-Gg: AZFdTZeB2QRQRJgda8XC0ffXUi+rhRS4359DE6GKcCGNOGcHi9Z4zFiS1pQ7jMwO+dw
 6ERwJsr1n+DIE1sLJejBdL676sGNpA3GYka8tPwEfz9Yx72lFDdm29NyCLesyVch05gaINVBHyZ
 YuZE2eiWZjzEVVDn9AATiFak3Q4EQS2LZExF+S6IY5nUjSypXIer9D9ltDzU/83ozBHxqyCEkOW
 stnD23XuVeVeOu1gIfspRt5A4UHpPur8jGm3y/fgV3hYdfZQmeZG86j3kzYgeWggonpyY6mQ2pM
 urYFBo4LuD8I/zXyc8BNJlGtMqBzVIqTULkp/RPUiTnorYrfYXTCCUEh81vKbouCB/8PVUToDme
 ZD2bpWTI7M51ZrzNUdbDRoTcGQj3K15LpAP17+8zkNE9Fz2W3HuIruvwWwjU52MA547FWiDUYIm
 vAKXVhZ3DlYh3T3phsRwdASxKg4X5OgxbIN6sBQTgytd4HMGeZGIPItyvAASuSK2wUg42j6va3f
 0JC58rnUTy/0A2xbeItQG2lTktGczYgj54O3WWW2R3hVcFEsBl3cuIfVzFxpsdmau5JZAXbIfHs
 /MBW7JH2oFo8sO6K3c6cpvadvPar+cGgv98xtxoBDxpmLYysibxtJvpnpZMT5Q0qf5HWxNfYhG0
 SarvDwLyxpDc1m4XL2fbRKFRP8cKKUoNQSXC547ddy4zlInyaQIJb+vytGaHO5z1h5WG+YoM5mt
 4/+yX46jVHgG850ASJCr8bbPL66RwMHVkuYYI12w==
X-Received: by 2002:a05:600c:8b74:b0:4bd:c7e8:ae1f with SMTP id
 5b1f17b1804b1-4bdcf89132emr240577725e9.6.1798324428051; 
 Sat, 26 Dec 2026 14:33:48 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdc3a3fc58sm397172325e9.13.2026.12.26.14.33.47
 for <openvpn-devel@lists.sourceforge.net>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 14:33:47 -0800 (PST)
X-Google-Original-From: "Arne Schwabe (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sat, 26 Dec 2026 22:33:47 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I1c2e2a9cfe13ae7b32d1ed27a5faad00e60345fd
X-Gerrit-Change-Number: 2497
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2497?usp=email>
X-Gerrit-Commit: e6961f0c51fb24d53fea33f3df079f2bc07099ba
References: <gerrit.1798324426000.I1c2e2a9cfe13ae7b32d1ed27a5faad00e60345fd@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4MzI0NDI2MDAwLkkxYzJlMmE5Y2ZlMTNhZTdiMzJkMWVkMjdhNWZhYWQwMGU2MDM0NWZkQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <0d50cfb5e3151a865063ebff15a61839335153d1-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xhaKo-000000002kT-3Wko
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
Content-Type: multipart/mixed; boundary="===============5754796677356301461=="
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MISSING_HEADERS,
	SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5754796677356301461==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="5JmHoS8lMsg="; charset=UTF-8

--5JmHoS8lMsg=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Arne Schwabe has uploaded this change for review=2E ( https://gerrit=2Eopen=
vpn=2Enet/c/openvpn/+/2497?usp=3Demail )


Change subject: ACC: ensure that=
 base64 encoded ACC do not contain special characeters
=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

ACC: ensure that base64 encoded=
 ACC do not contain special characeters

Since we pass the base64 payload d=
irectly to the management interface,
we should not pass anything that might=
 end up break the management
interface parsing, such as newlines=2E That co=
uld lead to an attacker
faking output from OpenVPN=2E

Remove CC_XDIGIT and=
 replace it with CC_BASE64=2E Adding CC_BASE64 as
an additional class would=
 be the highest bit of an integer and would
force replacing int/unsigned wi=
th either consequent unsigned int or
a larger integer type like uint64_t=2E=


Also move the debug logging that an acc message is received to
D_PUSH_DEB=
UG=2E

Reported-By: @tikipiya
Change-Id: I1c2e2a9cfe13ae7b32d1ed27a5faad00e=
60345fd
Signed-off-by: Arne Schwabe <arne@rfc2549=2Eorg>
---
M src/openvpn/=
acc=2Ec
M src/openvpn/buffer=2Ec
M src/openvpn/buffer=2Eh
M tests/unit_test=
s/openvpn/test_acc=2Ec
4 files changed, 39 insertions(+), 6 deletions(-)


=

  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/97/2497=
/1

diff --git a/src/openvpn/acc=2Ec b/src/openvpn/acc=2Ec
index dae614a=2E=
=2E25a7793 100644
--- a/src/openvpn/acc=2Ec
+++ b/src/openvpn/acc=2Ec
@@ -4=
9,7 +49,8 @@
     const char *payload_msg =3D NULL;
 
     /* For simplicit=
y, we always encode payload to be base64 encoded
-     * if not already in =
base64 format */
+     * if not already in base64 format=2E This also encod=
es all problematic
+     * characters, so on the management interface it is=
 only base64 characters */
     if (flags & ACC_MESSAGE_FLAGS_ASCII)
     {=

         char *b64out =3D NULL;
@@ -82,7 +83,7 @@
     }
     gc_free(&gc)=
;
 #endif /* ifdef ENABLE_MANAGEMENT */
-    msg(D_PUSH, "Received custom a=
pp control message (protocol '%s'%s)",
+    msg(D_PUSH_DEBUG, "Received cus=
tom app control message (protocol '%s'%s)",
         protocol, fragment ? "=
, fragment" : "");
 }
 
@@ -222,6 +223,18 @@
         goto err;
     }
 
+ =
   if (*buf_cblast(&buf) !=3D 0)
+    {
+        err_reason =3D "message no=
t NUL terminated";
+        goto err;
+    }
+
+    if (flags & ACC_MESSAGE=
_FLAGS_BASE64
+        && !string_check_buf(&buf, CC_BASE64 | CC_NULL, 0))
=
+    {
+        err_reason =3D "invalid characters in base64 encoded payloa=
d";
+        goto err;
+    }
 
     log_acc_message(c, &buf, payload_len, =
protocol, flags);
     gc_free(&gc);
diff --git a/src/openvpn/buffer=2Ec b/=
src/openvpn/buffer=2Ec
index 402c5ae=2E=2E2059f2a 100644
--- a/src/openvpn/=
buffer=2Ec
+++ b/src/openvpn/buffer=2Ec
@@ -893,11 +893,10 @@
     {
      =
   return true;
     }
-    if ((flags & CC_XDIGIT) && isxdigit(c))
+    if=
 ((flags & CC_BASE64) && (isalnum(c) || c =3D=3D '+' || c =3D=3D '/' || c =
=3D=3D '=3D'))
     {
         return true;
     }
-
     if ((flags & CC_B=
LANK) && (c =3D=3D ' ' || c =3D=3D '\t'))
     {
         return true;
diff=
 --git a/src/openvpn/buffer=2Eh b/src/openvpn/buffer=2Eh
index 4664f0e=2E=
=2Edbd3ead 100644
--- a/src/openvpn/buffer=2Eh
+++ b/src/openvpn/buffer=2Eh=

@@ -1694,7 +1694,7 @@
 #define CC_PRINT  (1 << 7)         /**< printable (=
>=3D 32, !=3D 127) */
 #define CC_PUNCT  (1 << 8)         /**< punctuation =
\c ispunct() */
 #define CC_SPACE  (1 << 9)         /**< whitespace \c issp=
ace() */
-#define CC_XDIGIT (1 << 10)        /**< hex digit \c isxdigit() *=
/
+#define CC_BASE64 (1 << 10)        /**< plus (+), slash(/), equal (=3D) =
 */
 
 #define CC_BLANK   (1 << 11)       /**< space or tab */
 #define CC_=
NEWLINE (1 << 12)       /**< newline */
diff --git a/tests/unit_tests/openv=
pn/test_acc=2Ec b/tests/unit_tests/openvpn/test_acc=2Ec
index bc103b4=2E=2E=
7c1c356 100644
--- a/tests/unit_tests/openvpn/test_acc=2Ec
+++ b/tests/unit=
_tests/openvpn/test_acc=2Ec
@@ -82,7 +82,7 @@
     skip();
 #else
     /* e=
nsure that the messages get to mock_msg */
-    x_debug_level =3D 3;
+    x=
_debug_level =3D 7;
     management =3D (void *)0x12345678;
     struct gc_=
arena gc =3D gc_new();
 
@@ -165,6 +165,27 @@
     assert_string_equal(mock=
_msg_buf, error);
     assert_string_equal(mock_managment_buf, "");
 
+    =
/* last character not NUL */
+    const char msg_nonull[] =3D "ACC,power,12=
,6F,aGVsbG8gdw=3D=3D=3D";
+    buf_set_read(&msg_buf, (void *)msg_nonull, s=
izeof(msg_nonull) - 1);
+    receive_acc_message(&c, &msg_buf);
+
+    erro=
r =3D "WARNING: Received malformed custom app control channel message "
+  =
          "(message not NUL terminated): 4143432c 706f7765 722c3132 2c36462=
c "
+            "61475673 62473867 64773d3d 3d";
+    assert_string_equal(=
mock_msg_buf, error);
+    assert_string_equal(mock_managment_buf, "");
+
+=
    /* Invalid characters present */
+    const char invalid_chars_msg[] =
=3D "ACC,flower,36,6,HELLO\nCLIENT:ENV,username=3Dadmin\nEND\n";
+    buf_s=
et_read(&msg_buf, (void *)invalid_chars_msg, sizeof(invalid_chars_msg));
+ =
   receive_acc_message(&c, &msg_buf);
+    error =3D "WARNING: Received mal=
formed custom app control channel message "
+            "(invalid characte=
rs in base64 encoded payload): 4143432c 666c6f77 "
+            "65722c33 3=
62c362c 48454c4c 4f0a434c 49454e54 3a454e5[more=2E=2E=2E]";
+    assert_str=
ing_equal(mock_msg_buf, error);
+    assert_string_equal(mock_managment_buf=
, "");
+
     x_debug_level =3D 0;
     management =3D NULL;
     gc_free(&=
gc);

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2497?us=
p=3Demail
To unsubscribe, or for help writing mail filters, visit https://g=
errit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newchange
G=
errit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I1c2e2a9cfe1=
3ae7b32d1ed27a5faad00e60345fd
Gerrit-Change-Number: 2497
Gerrit-PatchSet: 1=

Gerrit-Owner: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn=
-devel <openvpn-devel@lists=2Esourceforge=2Enet>

--5JmHoS8lMsg=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Arne Schwabe has =
uploaded this change for <strong>review</strong>=2E</p><p><a href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/2497?usp=3Demail">View Change</a></p><=
pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-space=
: pre-wrap;">ACC: ensure that base64 encoded ACC do not contain special cha=
raceters<br><br>Since we pass the base64 payload directly to the management=
 interface,<br>we should not pass anything that might end up break the mana=
gement<br>interface parsing, such as newlines=2E That could lead to an atta=
cker<br>faking output from OpenVPN=2E<br><br>Remove CC_XDIGIT and replace i=
t with CC_BASE64=2E Adding CC_BASE64 as<br>an additional class would be the=
 highest bit of an integer and would<br>force replacing int/unsigned with e=
ither consequent unsigned int or<br>a larger integer type like uint64_t=2E<=
br><br>Also move the debug logging that an acc message is received to<br>D_=
PUSH_DEBUG=2E<br><br>Reported-By: @tikipiya<br>Change-Id: I1c2e2a9cfe13ae7b=
32d1ed27a5faad00e60345fd<br>Signed-off-by: Arne Schwabe &lt;arne@rfc2549=2E=
org&gt;<br>---<br>M src/openvpn/acc=2Ec<br>M src/openvpn/buffer=2Ec<br>M sr=
c/openvpn/buffer=2Eh<br>M tests/unit_tests/openvpn/test_acc=2Ec<br>4 files =
changed, 39 insertions(+), 6 deletions(-)<br><br></pre><pre class=3D"blocks=
" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">git pu=
ll ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/97/2497/1</pre><=
pre style=3D"font-family: monospace,monospace; white-space: pre-wrap;"><spa=
n>diff --git a/src/openvpn/acc=2Ec b/src/openvpn/acc=2Ec</span><br><span>in=
dex dae614a=2E=2E25a7793 100644</span><br><span>--- a/src/openvpn/acc=2Ec</=
span><br><span>+++ b/src/openvpn/acc=2Ec</span><br><span>@@ -49,7 +49,8 @@<=
/span><br><span>     const char *payload_msg =3D NULL;</span><br><span> </s=
pan><br><span>     /* For simplicity, we always encode payload to be base64=
 encoded</span><br><span style=3D"color: hsl(0, 100%, 40%);">-     * if not=
 already in base64 format */</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+     * if not already in base64 format=2E This also encodes all pr=
oblematic</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * cha=
racters, so on the management interface it is only base64 characters */</sp=
an><br><span>     if (flags &amp; ACC_MESSAGE_FLAGS_ASCII)</span><br><span>=
     {</span><br><span>         char *b64out =3D NULL;</span><br><span>@@ -=
82,7 +83,7 @@</span><br><span>     }</span><br><span>     gc_free(&amp;gc);=
</span><br><span> #endif /* ifdef ENABLE_MANAGEMENT */</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-    msg(D_PUSH, &quot;Received custom app =
control message (protocol &#39;%s&#39;%s)&quot;,</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    msg(D_PUSH_DEBUG, &quot;Received custom ap=
p control message (protocol &#39;%s&#39;%s)&quot;,</span><br><span>        =
 protocol, fragment ? &quot;, fragment&quot; : &quot;&quot;);</span><br><sp=
an> }</span><br><span> </span><br><span>@@ -222,6 +223,18 @@</span><br><spa=
n>         goto err;</span><br><span>     }</span><br><span> </span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    if (*buf_cblast(&amp;buf) !=
=3D 0)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        err_reason =3D &quo=
t;message not NUL terminated&quot;;</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+        goto err;</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (flags &amp;=
 ACC_MESSAGE_FLAGS_BASE64</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        &amp;&amp; !string_check_buf(&amp;buf, CC_BASE64 | CC_NULL, 0=
))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+        err_reason =3D &quot;in=
valid characters in base64 encoded payload&quot;;</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        goto err;</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    }</span><br><span> </span><br><span>     lo=
g_acc_message(c, &amp;buf, payload_len, protocol, flags);</span><br><span> =
    gc_free(&amp;gc);</span><br><span>diff --git a/src/openvpn/buffer=2Ec b=
/src/openvpn/buffer=2Ec</span><br><span>index 402c5ae=2E=2E2059f2a 100644</=
span><br><span>--- a/src/openvpn/buffer=2Ec</span><br><span>+++ b/src/openv=
pn/buffer=2Ec</span><br><span>@@ -893,11 +893,10 @@</span><br><span>     {<=
/span><br><span>         return true;</span><br><span>     }</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-    if ((flags &amp; CC_XDIGIT) &amp=
;&amp; isxdigit(c))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    if ((flags &amp; CC_BASE64) &amp;&amp; (isalnum(c) || c =3D=3D &#39;+&#=
39; || c =3D=3D &#39;/&#39; || c =3D=3D &#39;=3D&#39;))</span><br><span>   =
  {</span><br><span>         return true;</span><br><span>     }</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span>     if ((flags=
 &amp; CC_BLANK) &amp;&amp; (c =3D=3D &#39; &#39; || c =3D=3D &#39;\t&#39;)=
)</span><br><span>     {</span><br><span>         return true;</span><br><s=
pan>diff --git a/src/openvpn/buffer=2Eh b/src/openvpn/buffer=2Eh</span><br>=
<span>index 4664f0e=2E=2Edbd3ead 100644</span><br><span>--- a/src/openvpn/b=
uffer=2Eh</span><br><span>+++ b/src/openvpn/buffer=2Eh</span><br><span>@@ -=
1694,7 +1694,7 @@</span><br><span> #define CC_PRINT  (1 &lt;&lt; 7)        =
 /**&lt; printable (&gt;=3D 32, !=3D 127) */</span><br><span> #define CC_PU=
NCT  (1 &lt;&lt; 8)         /**&lt; punctuation \c ispunct() */</span><br><=
span> #define CC_SPACE  (1 &lt;&lt; 9)         /**&lt; whitespace \c isspac=
e() */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#define CC_XDIG=
IT (1 &lt;&lt; 10)        /**&lt; hex digit \c isxdigit() */</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+#define CC_BASE64 (1 &lt;&lt; 10) =
       /**&lt; plus (+), slash(/), equal (=3D)  */</span><br><span> </span>=
<br><span> #define CC_BLANK   (1 &lt;&lt; 11)       /**&lt; space or tab */=
</span><br><span> #define CC_NEWLINE (1 &lt;&lt; 12)       /**&lt; newline =
*/</span><br><span>diff --git a/tests/unit_tests/openvpn/test_acc=2Ec b/tes=
ts/unit_tests/openvpn/test_acc=2Ec</span><br><span>index bc103b4=2E=2E7c1c3=
56 100644</span><br><span>--- a/tests/unit_tests/openvpn/test_acc=2Ec</span=
><br><span>+++ b/tests/unit_tests/openvpn/test_acc=2Ec</span><br><span>@@ -=
82,7 +82,7 @@</span><br><span>     skip();</span><br><span> #else</span><br=
><span>     /* ensure that the messages get to mock_msg */</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-    x_debug_level =3D 3;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    x_debug_level =3D 7;</span><b=
r><span>     management =3D (void *)0x12345678;</span><br><span>     struct=
 gc_arena gc =3D gc_new();</span><br><span> </span><br><span>@@ -165,6 +165=
,27 @@</span><br><span>     assert_string_equal(mock_msg_buf, error);</span=
><br><span>     assert_string_equal(mock_managment_buf, &quot;&quot;);</spa=
n><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /*=
 last character not NUL */</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    const char msg_nonull[] =3D &quot;ACC,power,12,6F,aGVsbG8gdw=3D=
=3D=3D&quot;;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    bu=
f_set_read(&amp;msg_buf, (void *)msg_nonull, sizeof(msg_nonull) - 1);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    receive_acc_message(&=
amp;c, &amp;msg_buf);</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    error =3D &qu=
ot;WARNING: Received malformed custom app control channel message &quot;</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+            &quot;(mes=
sage not NUL terminated): 4143432c 706f7765 722c3132 2c36462c &quot;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+            &quot;61475673=
 62473867 64773d3d 3d&quot;;</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    assert_string_equal(mock_msg_buf, error);</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    assert_string_equal(mock_managment_b=
uf, &quot;&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* Invalid chara=
cters present */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 const char invalid_chars_msg[] =3D &quot;ACC,flower,36,6,HELLO\nCLIENT:ENV=
,username=3Dadmin\nEND\n&quot;;</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    buf_set_read(&amp;msg_buf, (void *)invalid_chars_msg, sizeo=
f(invalid_chars_msg));</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    receive_acc_message(&amp;c, &amp;msg_buf);</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    error =3D &quot;WARNING: Received malform=
ed custom app control channel message &quot;</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+            &quot;(invalid characters in base64 en=
coded payload): 4143432c 666c6f77 &quot;</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+            &quot;65722c33 362c362c 48454c4c 4f0a434c =
49454e54 3a454e5[more=2E=2E=2E]&quot;;</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    assert_string_equal(mock_msg_buf, error);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    assert_string_equal(mock_m=
anagment_buf, &quot;&quot;);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+</span><br><span>     x_debug_level =3D 0;</span><br><span>     ma=
nagement =3D NULL;</span><br><span>     gc_free(&amp;gc);</span><br></pre><=
p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2497=
?usp=3Demail">change 2497</a>=2E To unsubscribe, or for help writing mail f=
ilters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demai=
l">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailM=
essage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/=
ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c=
/openvpn/+/2497?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Chang=
e"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: newchang=
e </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div s=
tyle=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:n=
one"> Gerrit-Change-Id: I1c2e2a9cfe13ae7b32d1ed27a5faad00e60345fd </div>
<d=
iv style=3D"display:none"> Gerrit-Change-Number: 2497 </div>
<div style=3D"=
display:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerri=
t-Owner: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourc=
eforge=2Enet&gt; </div>

</body></html>
--5JmHoS8lMsg=--


--===============5754796677356301461==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5754796677356301461==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5754796677356301461==--

