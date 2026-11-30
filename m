Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7236606A327
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 20:51:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Q7rZZ4k5;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=MoISierf;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=KWSYNFmO;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=aRMfVPNf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=P0+qBrEzs0fL7SnyAdizLX+7aacvdeQAALMyjriDT+E=; b=Q7rZZ4k5NXvSntE8iFNtjOhV2U
	ZxnDCopzE+AXk/eB0Sz0gXn/HNyv4Qosa9giT2TuT8ZZFPHtvK45/bYm8a2aO56fxIJFoFqwNiDye
	nLUipexHQRGTRwnEzIHjWoNctknO7aS41c8jg1XVkyV+QM6SpWCuyIyrPB9rKH7yzrG8=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xY8LU-000000004jP-2pIY;
	Mon, 30 Nov 2026 20:51:32 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xY8LS-000000004jI-28n3
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 20:51:31 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=AMRzmQpE2ZQwzLRhw3XO7D+UucNN2I6XLAN6Xm1RsII=; b=MoISierf0rbZSwRuEyRpVW+WLR
 PkBVFyimviaDClTza9X4ZpI/5rh4+vnqr+C+b2wXbkVHXp+Qr7qF20Rdhp0/gN8eU3sMNHwcHc6YF
 rDyCdoZi7O0xj19Em+tAMv2f85V6i7NAFqaB5cynWSFWACCvK3DcCM0IHoKFLeNzA3Gs=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=AMRzmQpE2ZQwzLRhw3XO7D+UucNN2I6XLAN6Xm1RsII=; b=KWSYNFmOLHHjgbZPNQPbnj5Q48
 nSfkDgPwvgsZpwlcO1RXsbOd6oaEkGWlLVUAqtQCpJK2ICz5vknqIS8rNVW4YM8CSTFJsKxyQxTnb
 vm3GOgmjOZTWyPm0ZNfXW/PKx8GsZCtkKx1loAm4xMj/Gfx3xPiiPsTgFFhuSmV/MZ94=;
Received: from mail-wm1-f43.google.com ([209.85.128.43])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xY8LP-000000007vH-0doV for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 20:51:30 +0000
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4a2000d5fb1so64888685e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 12:51:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796071880; x=1796676680; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=AMRzmQpE2ZQwzLRhw3XO7D+UucNN2I6XLAN6Xm1RsII=;
 b=aRMfVPNfmHt7Gt+IDh5d9cUEhzr0eYwgHyeGidaI4NLgaID2YvtRiwNDkHhDfiIpVM
 OXMwVokFI2HlBeBRRwydk/ekP2iBAg71s0dvsCOGdYUVOTFmbFdjMo5fTZcaP7eMj/u6
 CJBF7mT4GEQaKMHf8YfPjeNMPq8R05vyGrwgsXWsdQ897+lh3vtQyiDJMa8SAqdKLVqP
 B+pIswmnFftzTcAN2zqLexYZiF7Xu/YztnT5QWW9deg1eOKev/WHRgJX6ij46uU15wpj
 iC5w0ZGJlxRqOnJvnflIxeNeCRpY+7wZocrSM20hZPgL8yzcFZeQ5feFoVTRij5FdEbS
 Kofg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796071880; x=1796676680;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=AMRzmQpE2ZQwzLRhw3XO7D+UucNN2I6XLAN6Xm1RsII=;
 b=Zl8C6rAl/83VovrX1YgyOSshT+B4DIGlfnEMnNPISJroSPQ6Y81c0m0bM/TFJN9x9h
 jBCPEGVu1xosQERdkPkHHZwDPJjVD2LOv2/S6eZpXcJoyQ4p6xYH7LjcLEZNuGXuFGYv
 3HaFNzdULDO89QXNdThBNTOvSR2pAsCJooMM06TX/80fUOKK5AItWeLon8933jCmj61C
 YAW3vjS4jSP+nUcZDCSmBBFv0C/qtUrvr9dkKHtT+zAMuk/D5Cep6GJs22JKOVtodQgy
 2xosy8b6S5mCfB3NqVqLGLGPyGXq0GIDNkKJwpyScHXAqSWR0mt8iMn1yH4q6df0pfxd
 gsqA==
X-Gm-Message-State: APuU4Z8sAksTH30jRPBDv1/W8j9HfYEi8tD6ezic7ZvrkFHhNZsyZlWS
 mjW0/dOlZ7TbT3blTa2JEocZok708lhKInQ59oXI5dV+MMC56KiPtVVGVEe8Wo+rjpQy8tYYyS6
 mmxyIbV3zz3ESc+6o85L9nCoB2hgYdVCTAsWY08142zKMaoQ3GS52nGVe6Wl3wViRHiwd
X-Gm-Gg: AZFdTZcpFXsp+m9q8N32Y9Fk2vohMDl9FgpbSnp3ojsjhjPWVS1YgR++kaWYHOR/pxN
 +WcRL/e7/xTfKcJSE38ooYiqu68rppav+fQzgvW+zJ0xIRYOHh69tMvTKgpNJnuf3WZC9sILW/9
 2YO7+62blm9kruiDQNDOV4Wy3gOuJjbVup/wsIHawLtEb9Vxxus3xT8DxLUxYMoEQ7EzqvDxlhz
 jcxgQrnG3a4HPdqJsQyWVy2AvjNgRXQlV4Xyf+tJwXtmiMr1GYV8G9pmcu6cJxwUBBbrrX93ELe
 qsy7LbhKYBrHPi6FBk2B3DzcBSAANdnqqLe+Q5N3SwHfOJ/Fs5e6ZjwUb+DE/jLbI86+RDM6uS1
 UaWbP+eeKvlSSWhDNX+MCyDKQjC/e9a1TzA+7Y4Ah/qLE4+r7yjwKReL6ui4TZb11TMFxh1I0fb
 YpoVPzo4TBE43fo4OtM/CF2hTWKA35/dXfA7pYGH/d6ey2/7A3jsi+MXO62M2FxJiXoAJiQGwdB
 WO7Jt7olxLTjh5Y7MPowX/nCVbsI4GJjULLV71aB33ZW/D3vw8UEG9j/9pXP0XivTUc1hD1ANZm
 VSA13eCO7wcyE4oHb7mi+hq2sFKrO/NVjiYS0uPHPcTfJEvBSHkiib3gyNkrgepvI/izSepTT09
 Orvr+g4hvQKRhoM62Y6vXH+e6ZL1c8NGb3vHrxr1dP106wTgID8JedVUfIKVZ50oMC6brKHM0Zm
 PxAO6prZh/Oi7vWNKUtKWTRWtBHBW3gE8jpKYK
X-Received: by 2002:a05:600c:a55:b0:4a1:992f:d0e7 with SMTP id
 5b1f17b1804b1-4bb889234a7mr663813005e9.16.1796071880179; 
 Mon, 30 Nov 2026 12:51:20 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb853a9687sm1070522545e9.10.2026.11.30.12.51.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 12:51:19 -0800 (PST)
X-Google-Original-From: "Heiko Hund (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 20:51:17 +0000
To: Deri Haerudi <abcderyscreenprinting@gmail.com>,
 =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 5
X-Gerrit-Change-Id: I5847d602a024044d9109f521de7885d55d28a968
X-Gerrit-Change-Number: 2349
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2349?usp=email>
X-Gerrit-Commit: eeb675653dc3431caec49410d27ca3ac6b253d41
In-Reply-To: <gerrit.1795675637000.I5847d602a024044d9109f521de7885d55d28a968@gerrit.openvpn.net>
References: <gerrit.1795675637000.I5847d602a024044d9109f521de7885d55d28a968@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk1Njc1NjM3MDAwLkk1ODQ3ZDYwMmEwMjQwNDRkOTEwOWY1MjFkZTc4ODVkNTVkMjhhOTY4QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <0c4e85c8cb302166232e3e0ffeef98bda62b574a-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xY8LP-000000007vH-0doV
Subject: [Openvpn-devel] [M] Change in openvpn[master]: dns: restrict dns
 var names and values in the updown runner
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Heiko Hund \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: heiko@ist.eigentlich.net, arne-openvpn@rfc2549.org,
 razvanc@mailbox.org, openvpn-devel@lists.sourceforge.net,
 abcderyscreenprinting@gmail.com
Cc: "Heiko Hund \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============7615580474931461741=="
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7615580474931461741==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="IB5yjPSWnD8="; charset=UTF-8

--IB5yjPSWnD8=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Deri Haerudi, Heiko Hun=
d, R=C4=83zvan Cojocaru=2E

Hello Arne Schwabe, Deri Haerudi, R=C4=83zvan C=
ojocaru, 

I'd like you to reexamine a change=2E Please visit

    https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2349?usp=3Demail

to look at the new pat=
ch set (#5)=2E

The following approvals got outdated and were removed:
Code=
-Review+1 by Deri Haerudi, Code-Review-1 by R=C4=83zvan Cojocaru


Change s=
ubject: dns: restrict dns var names and values in the updown runner
=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

dns: restrict dns v=
ar names and values in the updown runner

The updown runner hands the vars =
it gets from the unprivileged process
to a root script=2E Only accept what =
openvpn itself would send, so that a
compromised process cannot affect the =
script beyond its DNS settings=2E

Change-Id: I5847d602a024044d9109f521de78=
85d55d28a968
Signed-off-by: Heiko Hund <heiko@ist=2Eeigentlich=2Enet>
---
M=
 src/openvpn/dns=2Ec
1 file changed, 161 insertions(+), 3 deletions(-)


  =
git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/49/2349/5
=

diff --git a/src/openvpn/dns=2Ec b/src/openvpn/dns=2Ec
index 1bd6c85=2E=2E=
97e5946 100644
--- a/src/openvpn/dns=2Ec
+++ b/src/openvpn/dns=2Ec
@@ -591,=
10 +591,167 @@
 #define DNS_VARS_MAX_SIZE (64 * 1024)
 
 /**
+ * Check if a=
 dns var name equals a given name
+ *
+ * @param  name     variable name, n=
ot NUL terminated
+ * @param  size     size of the name in bytes
+ * @param=
  expected NUL terminated name to compare with
+ *
+ * @return bool to indi=
cate if the names are equal
+ */
+static bool
+dns_var_name_is(const char *=
name, size_t size, const char *expected)
+{
+    return size =3D=3D strlen(=
expected) && memcmp(name, expected, size) =3D=3D 0;
+}
+
+/**
+ * Check if =
a dns var name is allowed
+ *
+ * Besides dev and script_type, only names s=
tarting with dns_ and made of
+ * lowercase letters, digits and underscores=
 are allowed=2E dns_vars_file is
+ * rejected, since older dns-updown scrip=
ts source the file it names=2E
+ *
+ * @param  name     variable name, not =
NUL terminated
+ * @param  size     size of the name in bytes
+ *
+ * @retu=
rn bool to indicate if the name is valid
+ */
+static bool
+dns_var_name_va=
lid(const char *name, size_t size)
+{
+    const char prefix[] =3D "dns_";
=
+
+    if (dns_var_name_is(name, size, "dev") || dns_var_name_is(name, size=
, "script_type"))
+    {
+        return true;
+    }
+
+    if (dns_var_na=
me_is(name, size, "dns_vars_file"))
+    {
+        return false;
+    }
+
=
+    if (size < sizeof(prefix) || strncmp(name, prefix, sizeof(prefix) - 1)=
 !=3D 0)
+    {
+        return false;
+    }
+
+    for (size_t i =3D 0; i=
 < size; ++i)
+    {
+        const char c =3D name[i];
+        if (!((c >=
=3D 'a' && c <=3D 'z') || (c >=3D '0' && c <=3D '9') || c =3D=3D '_'))
+   =
     {
+            return false;
+        }
+    }
+
+    return true;
+}
=
+
+/**
+ * Check if a dns var value contains only allowed characters
+ *
+ =
* Values are domain names, IP addresses, port numbers or keywords, so
+ * d=
omain name characters and colons are allowed=2E A value must not start
+ * =
with a dash, so that it cannot be taken for an option=2E
+ *
+ * @param  va=
lue    variable value, not NUL terminated
+ * @param  size     size of the =
value in bytes
+ *
+ * @return bool to indicate if the value is valid
+ */
=
+static bool
+dns_var_value_valid(const char *value, size_t size)
+{
+    i=
f (size > 0 && value[0] =3D=3D '-')
+    {
+        return false;
+    }
+
=
+    for (size_t i =3D 0; i < size; ++i)
+    {
+        const unsigned cha=
r c =3D (unsigned char)value[i];
+        if (!is_allowed_domain_ascii(c) &=
& c !=3D ':')
+        {
+            return false;
+        }
+    }
+
+  =
  return true;
+}
+
+/**
+ * Check if a dev value contains only allowed cha=
racters
+ *
+ * Besides letters, digits and non-ASCII bytes, interface name=
s may contain
+ * a few punctuation characters without special meaning to t=
he shell=2E A
+ * slash is only allowed on Haiku, where interface names loo=
k like tun/0,
+ * since it would turn the name into a path elsewhere=2E A n=
ame must not start
+ * with a dash, so that it cannot be taken for an optio=
n=2E
+ *
+ * @param  value    interface name, not NUL terminated
+ * @param=
  size     size of the name in bytes
+ *
+ * @return bool to indicate if th=
e value is valid
+ */
+static bool
+dns_var_dev_valid(const char *value, si=
ze_t size)
+{
+#if defined(TARGET_HAIKU)
+    const char extra[] =3D "=2E_-=
+@%,=3D/";
+#else
+    const char extra[] =3D "=2E_-+@%,=3D";
+#endif
+
+  =
  if (size =3D=3D 0 || size >=3D IFNAMSIZ || value[0] =3D=3D '-')
+    {
+ =
       return false;
+    }
+
+    for (size_t i =3D 0; i < size; ++i)
+   =
 {
+        const unsigned char c =3D (unsigned char)value[i];
+        if =
(!is_alnum_or_non_ascii(c) && !memchr(extra, c, sizeof(extra) - 1))
+      =
  {
+            return false;
+        }
+    }
+
+    return true;
+}
+
+=
/**
+ * Check if a dns var has an allowed name and value
+ *
+ * @param  na=
me         variable name, not NUL terminated
+ * @param  name_size    size =
of the name in bytes
+ * @param  value        variable value, not NUL termi=
nated
+ * @param  value_size   size of the value in bytes
+ *
+ * @return b=
ool to indicate if the var is valid
+ */
+static bool
+dns_var_valid(const =
char *name, size_t name_size, const char *value, size_t value_size)
+{
+   =
 if (!dns_var_name_valid(name, name_size))
+    {
+        return false;
+ =
   }
+
+    if (dns_var_name_is(name, name_size, "dev"))
+    {
+        re=
turn dns_var_dev_valid(value, value_size);
+    }
+
+    return dns_var_val=
ue_valid(value, value_size);
+}
+
+/**
  * Add dns vars received by the upd=
own runner to an env set
  *
- * Every var must be a name=3Dvalue pair=2E I=
f anything is invalid, the vars
- * are rejected as a whole=2E
+ * Every va=
r must be a name=3Dvalue pair with a valid name and value=2E If
+ * anythin=
g is invalid, the vars are rejected as a whole=2E
  *
  * @param  vars     =
NUL terminated name=3Dvalue strings, modified in place
  * @param  size    =
 size of @p vars in bytes
@@ -617,7 +774,8 @@
         const size_t var_siz=
e =3D strlen(var);
         char *next =3D var + var_size + 1;
         cha=
r *eq =3D memchr(var, '=3D', var_size);
-        if (!eq)
+        if (!eq
=
+            || !dns_var_valid(var, (size_t)(eq - var), eq + 1, var_size - =
(size_t)(eq - var) - 1))
         {
             return false;
         }

=
-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2349?usp=3Dem=
ail
To unsubscribe, or for help writing mail filters, visit https://gerrit=
=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newpatchset
Gerr=
it-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I5847d602a02404=
4d9109f521de7885d55d28a968
Gerrit-Change-Number: 2349
Gerrit-PatchSet: 5
Ge=
rrit-Owner: Heiko Hund <heiko@ist=2Eeigentlich=2Enet>
Gerrit-Reviewer: Arne=
 Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Deri Haerudi <abcder=
yscreenprinting@gmail=2Ecom>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc=
@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=
=2Enet>
Gerrit-Attention: Deri Haerudi <abcderyscreenprinting@gmail=2Ecom>
=
Gerrit-Attention: Heiko Hund <heiko@ist=2Eeigentlich=2Enet>
Gerrit-Attentio=
n: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Attention: Arne Schw=
abe <arne-openvpn@rfc2549=2Eorg>

--IB5yjPSWnD8=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Deri Haerudi, Heiko Hund, R=C4=83zvan C=
ojocaru=2E </p>
<p>Heiko Hund <strong>uploaded patch set #5</strong> to thi=
s change=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/234=
9?usp=3Demail">View Change</a></p><p>The following approvals got outdated a=
nd were removed:
Code-Review+1 by Deri Haerudi, Code-Review-1 by R=C4=83zva=
n Cojocaru</p><pre class=3D"blocks" style=3D"font-family: monospace,monospa=
ce; white-space: pre-wrap;">dns: restrict dns var names and values in the u=
pdown runner<br><br>The updown runner hands the vars it gets from the unpri=
vileged process<br>to a root script=2E Only accept what openvpn itself woul=
d send, so that a<br>compromised process cannot affect the script beyond it=
s DNS settings=2E<br><br>Change-Id: I5847d602a024044d9109f521de7885d55d28a9=
68<br>Signed-off-by: Heiko Hund &lt;heiko@ist=2Eeigentlich=2Enet&gt;<br>---=
<br>M src/openvpn/dns=2Ec<br>1 file changed, 161 insertions(+), 3 deletions=
(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: monospace,mono=
space; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/=
openvpn refs/changes/49/2349/5</pre><pre style=3D"font-family: monospace,mo=
nospace; white-space: pre-wrap;"><span>diff --git a/src/openvpn/dns=2Ec b/s=
rc/openvpn/dns=2Ec</span><br><span>index 1bd6c85=2E=2E97e5946 100644</span>=
<br><span>--- a/src/openvpn/dns=2Ec</span><br><span>+++ b/src/openvpn/dns=
=2Ec</span><br><span>@@ -591,10 +591,167 @@</span><br><span> #define DNS_VA=
RS_MAX_SIZE (64 * 1024)</span><br><span> </span><br><span> /**</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+ * Check if a dns var name equal=
s a given name</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @param  name     va=
riable name, not NUL terminated</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+ * @param  size     size of the name in bytes</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+ * @param  expected NUL terminated na=
me to compare with</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
*</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @return bool to=
 indicate if the names are equal</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+ */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+sta=
tic bool</span><br><span style=3D"color: hsl(120, 100%, 40%);">+dns_var_nam=
e_is(const char *name, size_t size, const char *expected)</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    return size =3D=3D strlen(expected) &amp;&amp; memc=
mp(name, expected, size) =3D=3D 0;</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+/**</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+ * Check if a dns var name is allowed<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+ * Besides dev and script_type, only =
names starting with dns_ and made of</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+ * lowercase letters, digits and underscores are allowed=
=2E dns_vars_file is</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+ * rejected, since older dns-updown scripts source the file it names=2E</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+ * @param  name     variable name, not =
NUL terminated</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @p=
aram  size     size of the name in bytes</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+ * @return bool to indicate if the name is valid</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+static bool</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+dns_var_name_valid(const char *name, size_t size)</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    const char prefix[] =3D &quot;dns_&quot;;</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    if (dns_var_name_is(name, size, &quot;dev&=
quot;) || dns_var_name_is(name, size, &quot;script_type&quot;))</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        return true;</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  if (dns_var_name_is(name, size, &quot;dns_vars_file&quot;))</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+        return false;</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 if (size &lt; sizeof(prefix) || strncmp(name, prefix, sizeof(prefix) - 1) =
!=3D 0)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+        return false;</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    for (size_t i =3D 0; i &lt; size; ++i)</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        const char c =3D name[i];</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+        if (!((c &gt;=3D &#39;a&#3=
9; &amp;&amp; c &lt;=3D &#39;z&#39;) || (c &gt;=3D &#39;0&#39; &amp;&amp; c=
 &lt;=3D &#39;9&#39;) || c =3D=3D &#39;_&#39;))</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+            return false;</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return true;</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+/**</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
 * Check if a dns var value contains only allowed characters</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+ * Values are domain names, IP addresses, port numb=
ers or keywords, so</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
 * domain name characters and colons are allowed=2E A value must not start<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * with a dash, so t=
hat it cannot be taken for an option=2E</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+ * @param  value    variable value, not NUL terminated</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+ * @param  size     size of the value=
 in bytes</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+ * @return bool to indicate=
 if the value is valid</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+ */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static bool</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+dns_var_value_valid(c=
onst char *value, size_t size)</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if =
(size &gt; 0 &amp;&amp; value[0] =3D=3D &#39;-&#39;)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        return false;</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    for (si=
ze_t i =3D 0; i &lt; size; ++i)</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      const unsigned char c =3D (unsigned char)value[i];</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        if (!is_allowed_domain_ascii(c=
) &amp;&amp; c !=3D &#39;:&#39;)</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+            return false;</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    return true;</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+/**</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * Check if a d=
ev value contains only allowed characters</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+ * Besides letters, digits and non-ASCII bytes, interface names may co=
ntain</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * a few punct=
uation characters without special meaning to the shell=2E A</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+ * slash is only allowed on Haiku, =
where interface names look like tun/0,</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+ * since it would turn the name into a path elsewhere=2E=
 A name must not start</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+ * with a dash, so that it cannot be taken for an option=2E</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+ * @param  value    interface name, not NUL termi=
nated</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @param  siz=
e     size of the name in bytes</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @r=
eturn bool to indicate if the value is valid</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+ */</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+static bool</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+dns_var_dev_valid(const char *value, size_t size)</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+#if defined(TARGET_HAIKU)</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    const char extra[] =3D &quot;=2E_-+@%,=3D/&quot;;</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+#else</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    const char extra[] =3D &quot;=2E=
_-+@%,=3D&quot;;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#en=
dif</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    if (size =3D=3D 0 || size &gt;=
=3D IFNAMSIZ || value[0] =3D=3D &#39;-&#39;)</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+        return false;</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    for (size_t i =
=3D 0; i &lt; size; ++i)</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        c=
onst unsigned char c =3D (unsigned char)value[i];</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        if (!is_alnum_or_non_ascii(c) &amp;&a=
mp; !memchr(extra, c, sizeof(extra) - 1))</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+            return false;</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    return true;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+/**</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * Che=
ck if a dns var has an allowed name and value</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+ * @param  name         variable name, not NUL terminated</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+ * @param  name_size    size=
 of the name in bytes</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+ * @param  value        variable value, not NUL terminated</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+ * @param  value_size   size of th=
e value in bytes</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @return bool to i=
ndicate if the var is valid</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+ */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static b=
ool</span><br><span style=3D"color: hsl(120, 100%, 40%);">+dns_var_valid(co=
nst char *name, size_t name_size, const char *value, size_t value_size)</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    if (!dns_var_name_valid(name, name_si=
ze))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+        return false;</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    if (dns_var_name_is(name, name_size, &quot;dev&quot;))</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        return dns_var_dev_valid(va=
lue, value_size);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    return dns_var_value_valid(valu=
e, value_size);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+/**</span><br><span>  * Add dns vars rece=
ived by the updown runner to an env set</span><br><span>  *</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">- * Every var must be a name=3Dvalue p=
air=2E If anything is invalid, the vars</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">- * are rejected as a whole=2E</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+ * Every var must be a name=3Dvalue pair with a=
 valid name and value=2E If</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+ * anything is invalid, the vars are rejected as a whole=2E</span><=
br><span>  *</span><br><span>  * @param  vars     NUL terminated name=3Dval=
ue strings, modified in place</span><br><span>  * @param  size     size of =
@p vars in bytes</span><br><span>@@ -617,7 +774,8 @@</span><br><span>      =
   const size_t var_size =3D strlen(var);</span><br><span>         char *ne=
xt =3D var + var_size + 1;</span><br><span>         char *eq =3D memchr(var=
, &#39;=3D&#39;, var_size);</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-        if (!eq)</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        if (!eq</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
           || !dns_var_valid(var, (size_t)(eq - var), eq + 1, var_size - (s=
ize_t)(eq - var) - 1))</span><br><span>         {</span><br><span>         =
    return false;</span><br><span>         }</span><br></pre><p>To view, vi=
sit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2349?usp=3Demail"=
>change 2349</a>=2E To unsubscribe, or for help writing mail filters, visit=
 <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</=
a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div =
itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><=
link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/23=
49?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></d=
iv>

<div style=3D"display:none"> Gerrit-MessageType: newpatchset </div>
<d=
iv style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"dis=
play:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerri=
t-Change-Id: I5847d602a024044d9109f521de7885d55d28a968 </div>
<div style=3D=
"display:none"> Gerrit-Change-Number: 2349 </div>
<div style=3D"display:non=
e"> Gerrit-PatchSet: 5 </div>
<div style=3D"display:none"> Gerrit-Owner: He=
iko Hund &lt;heiko@ist=2Eeigentlich=2Enet&gt; </div>
<div style=3D"display:=
none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </d=
iv>
<div style=3D"display:none"> Gerrit-Reviewer: Deri Haerudi &lt;abcderys=
creenprinting@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Re=
viewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div styl=
e=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esour=
ceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Der=
i Haerudi &lt;abcderyscreenprinting@gmail=2Ecom&gt; </div>
<div style=3D"di=
splay:none"> Gerrit-Attention: Heiko Hund &lt;heiko@ist=2Eeigentlich=2Enet&=
gt; </div>
<div style=3D"display:none"> Gerrit-Attention: R=C4=83zvan Cojoc=
aru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerri=
t-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body=
></html>
--IB5yjPSWnD8=--


--===============7615580474931461741==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7615580474931461741==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7615580474931461741==--

