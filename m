Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30E6A606A32F
	for <openvpn-devel@archiver.kernel.org>; Sat, 19 Dec 2026 12:07:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=SOMZuwJN;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=U9Bn9KQr;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=hrNw7Vxq;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=M1CW4Jxp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4z5x9bWSYG8z2rfPkv3Hgs9ZV/FerejAUpJDo8bGmr4=; b=SOMZuwJNN3zEBmyIwOrrqgSf0g
	zkhPlpm9FIOLI6VSAIGfcjbx54gj5kYi9/RKoL4Y6PRvA+U0y2a+lYZAUWTFtPL8t6Mqs6Wtg7oLY
	XoFpqMTXe3Dz/LpwAjEsz5IwZ2YQymQ5G8+Bh1S+3KZyDtwMIirD6NRFxh0XBY9133UY=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xetDU-000000002I6-2P0N;
	Sat, 19 Dec 2026 12:07:12 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xetDT-000000002I0-0rEO
 for openvpn-devel@lists.sourceforge.net;
 Sat, 19 Dec 2026 12:07:11 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=9jGrxFdY6pk4tnwzwKD3IiqinBUTrdIlm06Yj4cgzO0=; b=U9Bn9KQr6tP6DR9lE++lkjYRzb
 zS15zNLLC3OURlc9XTLl2Ro1QAMX5QuxLusqivIKcqC00cusPDQTAeY/Rw5HVwLcyNw7A27OEoXiH
 QjieYmJRIe4FTV2PsW3mEOwS6zozuZm43kHyUxU2sMYL6Do7fGo6SHmXhTR9WrRbBWPo=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=9jGrxFdY6pk4tnwzwKD3IiqinBUTrdIlm06Yj4cgzO0=; b=hrNw7Vxqc0qa8emFsEIL0ZdO2o
 KzwreDuAm9mPcd7O1tDuamlqckwXk32jZQ1803BsMF98cVebQguU9XSLgPiAcFtyPa+sXaJJykoQL
 gz02x1MAVPJdL+IXa9ccoSgeJ6eKdCoTpx9zLRGBR5CW7H5SjD4ZiJvIoISgexSytXXo=;
Received: from mail-wr1-f41.google.com ([209.85.221.41])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xetDR-0000000010H-31f0 for openvpn-devel@lists.sourceforge.net;
 Sat, 19 Dec 2026 12:07:11 +0000
Received: by mail-wr1-f41.google.com with SMTP id
 ffacd0b85a97d-492690dd5daso2131496f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Sat, 19 Dec 2026 04:07:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797682023; x=1798286823; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=9jGrxFdY6pk4tnwzwKD3IiqinBUTrdIlm06Yj4cgzO0=;
 b=M1CW4JxplmIqYBuiw7PUejudZlrFqxVKjsb4+UpWitp11AW8IwQNwantDoCQGRn8hI
 ZRzydLGF7GZc2SUyOHoqfJoIdW2woBswP9nEm1/U3NzwwrqHOecDgeZvRvvBX9cf+k0O
 bAbzz1FMWoaUiQKO0+jgI+D3e7XAF/g+ssvhska+mIttNUxRUGI1mC3HZsPyPSAyhE27
 NfOOVFk2OEtDQ4Gkxdy5Hxjrw0iHUkui4HX1BJTkJ/pZSsX8EHPvXdcNh1359S8ziBWe
 S8j5KXFddypw6LJ7NVqqVXy2L+EgkpIfD3KJ0eKLexLISmpdaj+/mPh+ufWRdsRgWLci
 LxVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797682023; x=1798286823;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=9jGrxFdY6pk4tnwzwKD3IiqinBUTrdIlm06Yj4cgzO0=;
 b=EeQlcg79YxNb1ZkRIbnZjcLM+Wm7bCWd/XvGmRIAmnfvK7qsGTyNfnFbkaCJFn8IXg
 OYQli2yFYHOf2/W2pTTK9Ja3U4CQdmD7wPp6k6becgHGlBN0RItKECgLsPI2nGuHHMWh
 lt5VM437Ed4YtR4ROVYry6J383qSBfw9j4wm1fezDXbPOMORq2cpNTFThc5jO/vQhOHz
 Ikb7UctT0qDYjH9Q+ZHyIJZ4RGhF5aXxMgZnRWH0abrOAMfBdxbePCJ4SP1npGQAU7sN
 VqQSNMfyUR+dA/CcDFsa/yFDxTlYUbadX9v9Bcu33GS8du7KCOgGg5vq6f0vJMvtD0W/
 MHvA==
X-Gm-Message-State: AB4q+uE7Eq/vQO7zRJVg2+jq8u44+rtdU+AnV9+IVTNGo6ZHI4+lEzsa
 jE5+i6hv7uHpNz/tpodMst/1RjyolyqkCVrtqcpWJwlqgs1OEZuuvdzX2Si7aliYpO9T/PA6jBk
 mHwsuIowQ0F4KfR9MONng6DJXRTKbYJr6TChZlcn69z4spe2PWgoSjwEC7MCWi/pYklxF
X-Gm-Gg: AZFdTZcjtj5tP5RthBTiXr8nh79L1YyLxPJ+lBVr4NotteI8W7LX5Bz2Isb9KnsrlD/
 tJusk7a4PjgMr/J8lq03k8J0GxYc/A6KSEhxQsamo0aMuOBZMa9f6897WMxxI1XMmQgcEErrbvG
 hBFdwYwZl67DbvUNkW/7DiKzygLbx+ZWHcv8k7KMZufmdI41wVxaWZiaKANBkqkZWgXJ3gcq33K
 p80fJqoWhTvyDSJeuXfS/3dusvWUFOXPiNevgAprKAIbXyOXr0HNEvbi1GdgUQWI5BLOY3Ivvde
 sMMGu4Qit9UC8F7j2zko7nrkcGy0I6rmnZ60t/Dvsd43LCCymX0Qr0ikTkhMdVGOZyDGr8ApRcp
 vGyUUusQQPEyHftzSkHh/yZ9sUkuK65yVYueUZecQj+JfJIaRaUuxKQXnVP9syQWJ4cYfa/e2iT
 TgdRTy+egb+n1I0E7vp8890PPkiidNFyOBg2HheCoTr+gAQ18lylwMCO6BcM2+PpiTJ601SqhoD
 kuUkcJnenBMFmqTUYa9SVgLCettKtoLx8RUY6G+fb7CfAEc7k3DJB8dqRIwr0bIU1LIxcuWErXN
 KCfhQxD0t4+F4zQkZxbv/Cy1FxPp7NWhgjZC69ogofnZdAva+WdLOvZvlM7uop5nFAECgcGvb6M
 OVcTERtf3Lnv7XkTL15vc5nHIkHCm5RNbZwjKgDvumlsQzX/9a2oq8jygjP0jCj+agCpA+VJI0F
 nJyFZ8OoORbqYfRSG/+Gquai3mrQOAA+QASRkDQA==
X-Received: by 2002:a5d:5d0b:0:b0:4d7:a608:379e with SMTP id
 ffacd0b85a97d-4eee16fbb0fmr2617299f8f.25.1797682022867; 
 Sat, 19 Dec 2026 04:07:02 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee141a452sm3675848f8f.32.2026.12.19.04.07.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 04:07:02 -0800 (PST)
X-Google-Original-From: "Hansaem Wi (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sat, 19 Dec 2026 12:07:01 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I69b33fb29ea91fa010430de3ae357608fc780ac1
X-Gerrit-Change-Number: 2448
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2448?usp=email>
X-Gerrit-Commit: 65e5a79ef0ed9c6659a25b91310e75359f681360
In-Reply-To: <gerrit.1797643608000.I69b33fb29ea91fa010430de3ae357608fc780ac1@gerrit.openvpn.net>
References: <gerrit.1797643608000.I69b33fb29ea91fa010430de3ae357608fc780ac1@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3NjQzNjA4MDAwLkk2OWIzM2ZiMjllYTkxZmEwMTA0MzBkZTNhZTM1NzYwOGZjNzgwYWMxQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <11d0ec7befcab9f196fb31c0e105950d32d2a374-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xetDR-0000000010H-31f0
Subject: [Openvpn-devel] [S] Change in openvpn[master]: Keep credential,
 key and config file contents out of stdio buffers
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Hansaem Wi \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: hansaemw@gmail.com, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, gert@greenie.muc.de
Cc: "Hansaem Wi \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============4383554591675211194=="
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4383554591675211194==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="rCgG/1pDYaU="; charset=UTF-8

--rCgG/1pDYaU=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Gert Doering, Hansaem W=
i, R=C4=83zvan Cojocaru=2E

Hello Arne Schwabe, Gert Doering, R=C4=83zvan C=
ojocaru, 

I'd like you to reexamine a change=2E Please visit

    https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2448?usp=3Demail

to look at the new pat=
ch set (#2)=2E

The following approvals got outdated and were removed:
Code=
-Review+2 by R=C4=83zvan Cojocaru, Code-Review-1 by Gert Doering

The chang=
e is no longer submittable: Code-Review and checks~ChecksSubmitRule are uns=
atisfied now=2E


Change subject: Keep credential, key and config file cont=
ents out of stdio buffers
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E

Keep credential, key and config file contents out of stdio bu=
ffers

fclose() frees the stdio buffer without clearing it, so whatever was=
 read
through it stays in freed memory: the password from an --auth-user-pa=
ss
file, the private key passphrase from an --askpass file, key files read
=
with buffer_read_from_file() (tls-auth, tls-crypt, tls-crypt-v2 and
auth-to=
ken keys), and config files, which may contain inline keys and
<auth-user-p=
ass> credentials=2E

Read key files with platform_open() and read() in
buff=
er_read_from_file(), like buffer_write_file() writes them=2E The
credential=
 and config file readers parse line by line with fgets(), so
turn off stdio=
 buffering there with setvbuf(); fgets() then reads one
byte per read() cal=
l, which does not matter for small files read at
startup=2E Also clear the =
password buffer on the stack in
get_user_pass_cr()=2E

Found by scanning fr=
eed heap blocks for known secrets: without this change
a client freed a 4 K=
iB stdio buffer holding the --auth-user-pass password,
one holding the --as=
kpass passphrase, one holding the tls-crypt-v2 client
key and one holding t=
he inline key and credentials of its config, and a
server freed one holding=
 the tls-crypt-v2 server key=2E With this change,
none=2E

Assisted-by: Cla=
ude Code:claude-opus-5-5
Change-Id: I69b33fb29ea91fa010430de3ae357608fc780a=
c1
Signed-off-by: Hansaem Wi <hansaemw@gmail=2Ecom>
---
M src/openvpn/buffe=
r=2Ec
M src/openvpn/misc=2Ec
M src/openvpn/options_parse=2Ec
3 files change=
d, 27 insertions(+), 4 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2En=
et:29418/openvpn refs/changes/48/2448/2

diff --git a/src/openvpn/buffer=2E=
c b/src/openvpn/buffer=2Ec
index 126de0c=2E=2Ed232f08 100644
--- a/src/open=
vpn/buffer=2Ec
+++ b/src/openvpn/buffer=2Ec
@@ -1406,15 +1406,27 @@
       =
  return ret;
     }
 
-    FILE *fp =3D platform_fopen(filename, "r");
-  =
  if (!fp)
+    /* Used for key files: read() straight into ret instead of =
going through
+     * stdio, so that no copy of the file is left in a stdio=
 buffer that
+     * fclose() would free without clearing=2E */
+    int fd=
 =3D platform_open(filename, O_RDONLY, 0);
+    if (fd =3D=3D -1)
     {
  =
       return ret;
     }
 
     const size_t size =3D file_stat=2Est_size;=

     ret =3D alloc_buf_gc(size + 1, gc); /* space for trailing \0 */
-    =
size_t read_size =3D fread(BPTR(&ret), 1, size, fp);
+    size_t read_size =
=3D 0;
+    while (read_size < size)
+    {
+        const ssize_t len =3D =
read(fd, BPTR(&ret) + read_size, (unsigned int)(size - read_size));
+      =
  if (len <=3D 0)
+        {
+            break;
+        }
+        read_s=
ize +=3D (size_t)len;
+    }
     if (read_size =3D=3D 0)
     {
         f=
ree_buf_gc(&ret, gc);
@@ -1424,7 +1436,7 @@
     buf_null_terminate(&ret);
=
 
 cleanup:
-    fclose(fp);
+    close(fd);
     return ret;
 }
 
diff --g=
it a/src/openvpn/misc=2Ec b/src/openvpn/misc=2Ec
index 3986a31=2E=2Eccaaf86=
 100644
--- a/src/openvpn/misc=2Ec
+++ b/src/openvpn/misc=2Ec
@@ -283,6 +28=
3,9 @@
                 {
                     msg(M_ERR, "Error opening '%=
s' auth file: %s", prefix, auth_file);
                 }
+                =
/* Do not let the C library keep a copy of the credentials in
+            =
     * a stdio buffer, which fclose() frees without clearing=2E */
+       =
         setvbuf(fp, NULL, _IONBF, 0);
 
                 if ((flags & GET_=
USER_PASS_PASSWORD_ONLY) =3D=3D 0)
                 {
@@ -323,6 +326,7 @@
 =
                }
 
                 fclose(fp);
+                secure_me=
mzero(password_buf, sizeof(password_buf));
 
                 if (!(flags &=
 GET_USER_PASS_PASSWORD_ONLY) && strlen(up->username) =3D=3D 0)
           =
      {
diff --git a/src/openvpn/options_parse=2Ec b/src/openvpn/options_pa=
rse=2Ec
index 404f914=2E=2E0cf9752 100644
--- a/src/openvpn/options_parse=
=2Ec
+++ b/src/openvpn/options_parse=2Ec
@@ -365,6 +365,13 @@
         }
  =
       if (fp)
         {
+            /* The config may contain inline key=
s and credentials; do not let
+             * the C library keep a copy in =
a stdio buffer, which fclose()
+             * frees without clearing=2E */=

+            if (fp !=3D stdin)
+            {
+                setvbuf(fp=
, NULL, _IONBF, 0);
+            }
             int line_num =3D 0;
       =
      while (fgets(line, sizeof(line), fp))
             {

-- 
To view, vi=
sit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2448?usp=3Demail
To unsubscr=
ibe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet=
/settings?usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Project: open=
vpn
Gerrit-Branch: master
Gerrit-Change-Id: I69b33fb29ea91fa010430de3ae3576=
08fc780ac1
Gerrit-Change-Number: 2448
Gerrit-PatchSet: 2
Gerrit-Owner: Hans=
aem Wi <hansaemw@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@r=
fc2549=2Eorg>
Gerrit-Reviewer: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerri=
t-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn=
-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Hansaem =
Wi <hansaemw@gmail=2Ecom>
Gerrit-Attention: R=C4=83zvan Cojocaru <razvanc@m=
ailbox=2Eorg>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
G=
errit-Attention: Gert Doering <gert@greenie=2Emuc=2Ede>

--rCgG/1pDYaU=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Gert Doering, Hansaem Wi, R=C4=83zvan C=
ojocaru=2E </p>
<p>Hansaem Wi <strong>uploaded patch set #2</strong> to thi=
s change=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/244=
8?usp=3Demail">View Change</a></p><p>The following approvals got outdated a=
nd were removed:
Code-Review+2 by R=C4=83zvan Cojocaru, Code-Review-1 by Ge=
rt Doering</p><p>The change is no longer submittable: Code-Review and check=
s~ChecksSubmitRule are unsatisfied now=2E</p><pre class=3D"blocks" style=3D=
"font-family: monospace,monospace; white-space: pre-wrap;">Keep credential,=
 key and config file contents out of stdio buffers<br><br>fclose() frees th=
e stdio buffer without clearing it, so whatever was read<br>through it stay=
s in freed memory: the password from an --auth-user-pass<br>file, the priva=
te key passphrase from an --askpass file, key files read<br>with buffer_rea=
d_from_file() (tls-auth, tls-crypt, tls-crypt-v2 and<br>auth-token keys), a=
nd config files, which may contain inline keys and<br>&lt;auth-user-pass&gt=
; credentials=2E<br><br>Read key files with platform_open() and read() in<b=
r>buffer_read_from_file(), like buffer_write_file() writes them=2E The<br>c=
redential and config file readers parse line by line with fgets(), so<br>tu=
rn off stdio buffering there with setvbuf(); fgets() then reads one<br>byte=
 per read() call, which does not matter for small files read at<br>startup=
=2E Also clear the password buffer on the stack in<br>get_user_pass_cr()=2E=
<br><br>Found by scanning freed heap blocks for known secrets: without this=
 change<br>a client freed a 4 KiB stdio buffer holding the --auth-user-pass=
 password,<br>one holding the --askpass passphrase, one holding the tls-cry=
pt-v2 client<br>key and one holding the inline key and credentials of its c=
onfig, and a<br>server freed one holding the tls-crypt-v2 server key=2E Wit=
h this change,<br>none=2E<br><br>Assisted-by: Claude Code:claude-opus-5-5<b=
r>Change-Id: I69b33fb29ea91fa010430de3ae357608fc780ac1<br>Signed-off-by: Ha=
nsaem Wi &lt;hansaemw@gmail=2Ecom&gt;<br>---<br>M src/openvpn/buffer=2Ec<br=
>M src/openvpn/misc=2Ec<br>M src/openvpn/options_parse=2Ec<br>3 files chang=
ed, 27 insertions(+), 4 deletions(-)<br><br></pre><pre class=3D"blocks" sty=
le=3D"font-family: monospace,monospace; white-space: pre-wrap;">git pull ss=
h://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/48/2448/2</pre><pre s=
tyle=3D"font-family: monospace,monospace; white-space: pre-wrap;"><span>dif=
f --git a/src/openvpn/buffer=2Ec b/src/openvpn/buffer=2Ec</span><br><span>i=
ndex 126de0c=2E=2Ed232f08 100644</span><br><span>--- a/src/openvpn/buffer=
=2Ec</span><br><span>+++ b/src/openvpn/buffer=2Ec</span><br><span>@@ -1406,=
15 +1406,27 @@</span><br><span>         return ret;</span><br><span>     }<=
/span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-    =
FILE *fp =3D platform_fopen(filename, &quot;r&quot;);</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    if (!fp)</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    /* Used for key files: read() straight into re=
t instead of going through</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+     * stdio, so that no copy of the file is left in a stdio buffer =
that</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * fclose()=
 would free without clearing=2E */</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    int fd =3D platform_open(filename, O_RDONLY, 0);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    if (fd =3D=3D -1)</span=
><br><span>     {</span><br><span>         return ret;</span><br><span>    =
 }</span><br><span> </span><br><span>     const size_t size =3D file_stat=
=2Est_size;</span><br><span>     ret =3D alloc_buf_gc(size + 1, gc); /* spa=
ce for trailing \0 */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
    size_t read_size =3D fread(BPTR(&amp;ret), 1, size, fp);</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    size_t read_size =3D 0;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    while (read_size &lt; =
size)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        const ssize_t len =
=3D read(fd, BPTR(&amp;ret) + read_size, (unsigned int)(size - read_size));=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (len &lt=
;=3D 0)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+            break;</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        read_size +=3D (size_t)le=
n;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><=
span>     if (read_size =3D=3D 0)</span><br><span>     {</span><br><span>  =
       free_buf_gc(&amp;ret, gc);</span><br><span>@@ -1424,7 +1436,7 @@</sp=
an><br><span>     buf_null_terminate(&amp;ret);</span><br><span> </span><br=
><span> cleanup:</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    f=
close(fp);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    close=
(fd);</span><br><span>     return ret;</span><br><span> }</span><br><span> =
</span><br><span>diff --git a/src/openvpn/misc=2Ec b/src/openvpn/misc=2Ec</=
span><br><span>index 3986a31=2E=2Eccaaf86 100644</span><br><span>--- a/src/=
openvpn/misc=2Ec</span><br><span>+++ b/src/openvpn/misc=2Ec</span><br><span=
>@@ -283,6 +283,9 @@</span><br><span>                 {</span><br><span>   =
                  msg(M_ERR, &quot;Error opening &#39;%s&#39; auth file: %s=
&quot;, prefix, auth_file);</span><br><span>                 }</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+                /* Do not let th=
e C library keep a copy of the credentials in</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+                 * a stdio buffer, which fclose()=
 frees without clearing=2E */</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+                setvbuf(fp, NULL, _IONBF, 0);</span><br><span> </=
span><br><span>                 if ((flags &amp; GET_USER_PASS_PASSWORD_ONL=
Y) =3D=3D 0)</span><br><span>                 {</span><br><span>@@ -323,6 +=
326,7 @@</span><br><span>                 }</span><br><span> </span><br><sp=
an>                 fclose(fp);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+                secure_memzero(password_buf, sizeof(password_bu=
f));</span><br><span> </span><br><span>                 if (!(flags &amp; G=
ET_USER_PASS_PASSWORD_ONLY) &amp;&amp; strlen(up-&gt;username) =3D=3D 0)</s=
pan><br><span>                 {</span><br><span>diff --git a/src/openvpn/o=
ptions_parse=2Ec b/src/openvpn/options_parse=2Ec</span><br><span>index 404f=
914=2E=2E0cf9752 100644</span><br><span>--- a/src/openvpn/options_parse=2Ec=
</span><br><span>+++ b/src/openvpn/options_parse=2Ec</span><br><span>@@ -36=
5,6 +365,13 @@</span><br><span>         }</span><br><span>         if (fp)<=
/span><br><span>         {</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+            /* The config may contain inline keys and credentials; d=
o not let</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          =
   * the C library keep a copy in a stdio buffer, which fclose()</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+             * frees without c=
learing=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
      if (fp !=3D stdin)</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+            {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
               setvbuf(fp, NULL, _IONBF, 0);</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+            }</span><br><span>             int lin=
e_num =3D 0;</span><br><span>             while (fgets(line, sizeof(line), =
fp))</span><br><span>             {</span><br></pre><p>To view, visit <a hr=
ef=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2448?usp=3Demail">change 2=
448</a>=2E To unsubscribe, or for help writing mail filters, visit <a href=
=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p=
><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscop=
e itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link ite=
mprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2448?usp=
=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<=
div style=3D"display:none"> Gerrit-MessageType: newpatchset </div>
<div sty=
le=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:n=
one"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Chan=
ge-Id: I69b33fb29ea91fa010430de3ae357608fc780ac1 </div>
<div style=3D"displ=
ay:none"> Gerrit-Change-Number: 2448 </div>
<div style=3D"display:none"> Ge=
rrit-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-Owner: Hansaem =
Wi &lt;hansaemw@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-=
Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt;gert@greenie=2Emuc=2Ed=
e&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojo=
caru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerr=
it-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>=

<div style=3D"display:none"> Gerrit-Attention: Hansaem Wi &lt;hansaemw@gma=
il=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: R=C4=83z=
van Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:non=
e"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div=
>
<div style=3D"display:none"> Gerrit-Attention: Gert Doering &lt;gert@gree=
nie=2Emuc=2Ede&gt; </div>

</body></html>
--rCgG/1pDYaU=--


--===============4383554591675211194==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4383554591675211194==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4383554591675211194==--

