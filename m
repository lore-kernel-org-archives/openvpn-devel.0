Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13592606A31A
	for <openvpn-devel@archiver.kernel.org>; Wed, 23 Dec 2026 04:16:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=UlXG2OX4;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=aePd+vw0;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=JGltf1Js;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=d3H5ETeX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=TmjdaMLWfOrKpliON9tYxFf6KO7y5GyqWvjmKgGmQUo=; b=UlXG2OX4mebYKiLSovzDpB1eNi
	PCYEmdvlGBZyC27Aptbdc3izvE8kIzubcJRnRCrWo0WgGUMnHXIYTlvEr4h00FQ1CTu4PW0ihUHTL
	4dTvE9Ddl47UiCo4mq3QxTm25esyFWu+gKJ0Cvl5RXSZTyx9FZJ0n8YqwtcTvg24DGWE=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xgDli-000000005cS-3IjB;
	Wed, 23 Dec 2026 04:16:02 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xgDlg-000000005cB-2T7o
 for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 04:16:00 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=yUEev/ZLAqXtL5xsnotaOFZBVZLZORixsyeq4h2GfaE=; b=aePd+vw0qblPMX/dyLlLBXYiE+
 IqIIvA7DYZy0M079+6JbK/KDVBoWjNiPBr4auAA4yyeI8CAJLMKFgE/EtxR/WvG8nDQdD4E8gKGhh
 g6QwgSaTunlQBePoUrEXjaq3vzNDJ91biE3xO4uFAAll2q4aDPRN5Vv0Vdn1m2pI1T1M=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=yUEev/ZLAqXtL5xsnotaOFZBVZLZORixsyeq4h2GfaE=; b=JGltf1JsxZNjoTT9DdOkmOW/ih
 unerWoiD1SBZsJQL7ybULQvKa44pbLIn1oxcdAqjsV1L6Ljlt5dmg6UO/vlIBB+iV/0tDwEqZijBu
 VdK50sX+ayd70MhRErAZ5DAeg94HfACRKLsFEmwvpws1doikqmjFTwG8NFDicxDDQp+0=;
Received: from mail-wm1-f41.google.com ([209.85.128.41])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xgDle-000000006cU-2xsw for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 04:16:00 +0000
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4bdb779be7fso10849215e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 22 Dec 2026 20:15:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797999352; x=1798604152; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=yUEev/ZLAqXtL5xsnotaOFZBVZLZORixsyeq4h2GfaE=;
 b=d3H5ETeXQGVchlxkuuUqTuLlNmJ3BFoQhoQbt9rNPriII2x+vltyBpnjITpAiy1Pzz
 DRfZaRO4l5MUE1Zln5ea5ooQeW5aa53KTrucp5Q1Nic9CBdukm4uprqaJH7nskKPb3tA
 gqXIsV/eOEwARwojnYHBYw7YvUK81sb9U1BCWARF9SRK2uRqmDEuND8BwjZsALrLqScS
 tB08e9fq6eDTt+jbbtgJltPEGVFvP/wlHI2KDheOH41OScCTyoBCuQJC0A7F594Gzj2n
 9Az7F6cV9+JPYdRYFoHVfyDjugpp2BxJV++5ZUpZOIA0GcsnGhEyi8lV7ZuUpyLtRpWC
 gvbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797999352; x=1798604152;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=yUEev/ZLAqXtL5xsnotaOFZBVZLZORixsyeq4h2GfaE=;
 b=fjXe6rZYXaENFEfUTzNYtwNMuGs1lGSs0xhXKFFAgNOXFq4KhyRA4AanCa9puTKZeM
 rSVvpZjaf8MprxbeFdy034f+NcYQ4BnOSUigTtwnn1RtIZWEi7TSqLp95nQZYTMZnDre
 GGxt/7+UTPPAB50J7ZNsCaNEol2EXqh8A+M1cMC0yJC70AjxnZobDjjDA1u8B8mkgmks
 J7D177eHDTT23KCkhe7T0Nl16uzE9Fl9aAzgch9MnmSxTwRlRI8HL1UbSbeKIo3m6gEj
 zRKuLrpa7/AMgs1STQQ5nrq+wgXr6unIzG8VfuqHCb0Uqq2U5p+aYwH5SvGOyywPGkOa
 CBkQ==
X-Gm-Message-State: AB4q+uGJBgEA7IUxd91/PBVYUg1FHEDwX8lIxqVR8ebjt3cA9ZlkEWVl
 sdaU8WWKdvU/sjgQ7nMRkaLk8ovSStwZxoVmVVOPLyhD1gR5EMa4TvL7xmhVPNBJJXlV0NaYNjH
 XBjU+HRToW94xOXSAjLj07egYcs8LRiK2W8K1EScTeqvhQT4slfUkUbgXi6ZQ3GB68yhyOQFTBo
 kzhicaAA==
X-Gm-Gg: AZFdTZdIitv9WXsGX/4Mqa4tils3aGnT62zNmuv5OFWmHx9OX9obh6xmoBcL868bvz6
 4ME8lKkyUyJ7ToNQDpLYCcReDhNy70A/lfTe7BeCmpBG8biHqYJXIw8tAW9k+uHfagggSSo2t6L
 4vlzdvoCjt9WQFZtUsrBmQVWOE8E8ABcjdpUELTJsssDNWrmxc5ZiqFLnjo3py3uZ2oGZbOk8Z7
 aUgH6jV9glBFeQNwd56p3T+itUWgAngFbKhXPS7CpshjM+HsYELS/FqL+rP3PHF9jLx9LxCy0oy
 ghP4LiFz4ehMEcVdFWKRQ3b/FCwfouuSrdunIQ/6NTadIVdBxubi+iTs3dTAqR/jJXoG3omXm/s
 fYmUbC6QCj6nFy+MDBkes/+I/wlO+Slv7/F/Fg200XUL+DX9wDCFvTe/+V6DJoc4XxE4Y2GQWes
 WwZYzU8mKCgo8v1NCjIOw9wH+xhSS8QAySuCbiE7eQXYYLIQCPFR8BjK+ySGoagQkhitalXucU+
 pB0/a32G88ptoZmx7mDQNVktwWQciNfUlnzW+3PmrKJlfMjaqlXBICQ1aS/mk6BIwg5wRSqKWkh
 bnon81+TsZ58CGlOlzaFoodPg58laBx54FQW+ZgmKEWwzuIKUo9IDK9MBgbL0fqY+s4qLHmLVUQ
 KhX/wcukfEFwBttPuUuX886ZgG5z/8m0nV7d4fzbNiUUIXpotQ81bOAIZL+FrQK7MBFHdfviBf+
 qFGOSAMEwIj3LGVf888RUVFLwaBo6hUkEkkNfKxA==
X-Received: by 2002:a05:600c:3492:b0:4a2:677:ad8e with SMTP id
 5b1f17b1804b1-4bdcf8e56famr85531155e9.34.1797999351771; 
 Tue, 22 Dec 2026 20:15:51 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdadf61d5esm344839645e9.0.2026.12.22.20.15.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 20:15:51 -0800 (PST)
X-Google-Original-From: "Hansaem Wi (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 23 Dec 2026 04:15:49 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 5
X-Gerrit-Change-Id: I69b33fb29ea91fa010430de3ae357608fc780ac1
X-Gerrit-Change-Number: 2448
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2448?usp=email>
X-Gerrit-Commit: 406a2242b1d2f565007130fac1cd80996e50af21
In-Reply-To: <gerrit.1797643608000.I69b33fb29ea91fa010430de3ae357608fc780ac1@gerrit.openvpn.net>
References: <gerrit.1797643608000.I69b33fb29ea91fa010430de3ae357608fc780ac1@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3NjQzNjA4MDAwLkk2OWIzM2ZiMjllYTkxZmEwMTA0MzBkZTNhZTM1NzYwOGZjNzgwYWMxQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <c7da284a707b03d974f4257e3ba53044998b5cf6-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xgDle-000000006cU-2xsw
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
Content-Type: multipart/mixed; boundary="===============3062365260484875340=="
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3062365260484875340==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="rIx7KLaEH8g="; charset=UTF-8

--rIx7KLaEH8g=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Gert Doering=2E

Hello =
Arne Schwabe, Gert Doering, R=C4=83zvan Cojocaru, 

I'd like you to reexami=
ne a change=2E Please visit

    https://gerrit=2Eopenvpn=2Enet/c/openvpn/+=
/2448?usp=3Demail

to look at the new patch set (#5)=2E

The change is no l=
onger submittable: checks~ChecksSubmitRule is unsatisfied now=2E


Change s=
ubject: Keep credential, key and config file contents out of stdio buffers
=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

Keep credenti=
al, key and config file contents out of stdio buffers

fclose() frees the s=
tdio buffer without clearing it, so whatever was read
through it stays in f=
reed memory: the password from an --auth-user-pass
file, the private key pa=
ssphrase from an --askpass file, key files read
with buffer_read_from_file(=
) (tls-auth, tls-crypt, tls-crypt-v2 and
auth-token keys), and config files=
, which may contain inline keys and
<auth-user-pass> credentials=2E

Read k=
ey files with a single platform_open() and read() in
buffer_read_from_file(=
), like buffer_write_file() writes them=2E The
credential and config file r=
eaders parse line by line with fgets(), so
give stdio a buffer on the stack=
 there with setvbuf() and clear it after
fclose()=2E Reads stay buffered, w=
hich matters for read_config_file(): it
also runs on every client connect f=
or --client-config-dir and
--client-connect files=2E Also clear the passwor=
d buffer on the stack in
get_user_pass_cr()=2E

Found by scanning freed hea=
p blocks for known secrets: without this change
a client freed a 4 KiB stdi=
o buffer holding the --auth-user-pass password,
one holding the --askpass p=
assphrase, one holding the tls-crypt-v2 client
key and one holding the inli=
ne key and credentials of its config, and a
server freed one holding the tl=
s-crypt-v2 server key=2E With this change,
none=2E

Assisted-by: Claude Cod=
e:claude-opus-5-5
Change-Id: I69b33fb29ea91fa010430de3ae357608fc780ac1
Sign=
ed-off-by: Hansaem Wi <hansaemw@gmail=2Ecom>
---
M src/openvpn/buffer=2Ec
M=
 src/openvpn/misc=2Ec
M src/openvpn/options_parse=2Ec
3 files changed, 26 i=
nsertions(+), 5 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:2941=
8/openvpn refs/changes/48/2448/5

diff --git a/src/openvpn/buffer=2Ec b/src=
/openvpn/buffer=2Ec
index 126de0c=2E=2Ea243972 100644
--- a/src/openvpn/buf=
fer=2Ec
+++ b/src/openvpn/buffer=2Ec
@@ -1406,16 +1406,19 @@
         retur=
n ret;
     }
 
-    FILE *fp =3D platform_fopen(filename, "r");
-    if (!=
fp)
+    /* Used for key files: read() straight into ret instead of going t=
hrough
+     * stdio, so that no copy of the file is left in a stdio buffer=
 that
+     * fclose() would free without clearing=2E */
+    int fd =3D pl=
atform_open(filename, O_RDONLY, 0);
+    if (fd =3D=3D -1)
     {
         =
return ret;
     }
 
     const size_t size =3D file_stat=2Est_size;
     r=
et =3D alloc_buf_gc(size + 1, gc); /* space for trailing \0 */
-    size_t =
read_size =3D fread(BPTR(&ret), 1, size, fp);
-    if (read_size =3D=3D 0)
=
+    const ssize_t read_size =3D read(fd, BPTR(&ret), (unsigned int)size);
=
+    if (read_size <=3D 0)
     {
         free_buf_gc(&ret, gc);
         =
goto cleanup;
@@ -1424,7 +1427,7 @@
     buf_null_terminate(&ret);
 
 clean=
up:
-    fclose(fp);
+    close(fd);
     return ret;
 }
 
diff --git a/src=
/openvpn/misc=2Ec b/src/openvpn/misc=2Ec
index 3986a31=2E=2E250ef38 100644
=
--- a/src/openvpn/misc=2Ec
+++ b/src/openvpn/misc=2Ec
@@ -277,12 +277,17 @@=

                  */
                 FILE *fp;
                 char pass=
word_buf[USER_PASS_LEN] =3D { '\0' };
+                char iobuf[1024];
 
=
                 fp =3D platform_fopen(auth_file, "r");
                 if=
 (!fp)
                 {
                     msg(M_ERR, "Error opening '%=
s' auth file: %s", prefix, auth_file);
                 }
+                =
/* Give stdio our own buffer and clear it after fclose(), so
+             =
    * that no copy of the credentials is left in a buffer that
+           =
      * fclose() frees without clearing=2E */
+                setvbuf(fp, =
iobuf, _IOFBF, sizeof(iobuf));
 
                 if ((flags & GET_USER_PAS=
S_PASSWORD_ONLY) =3D=3D 0)
                 {
@@ -323,6 +328,8 @@
         =
        }
 
                 fclose(fp);
+                secure_memzero(io=
buf, sizeof(iobuf));
+                secure_memzero(password_buf, sizeof(p=
assword_buf));
 
                 if (!(flags & GET_USER_PASS_PASSWORD_ONLY=
) && strlen(up->username) =3D=3D 0)
                 {
diff --git a/src/ope=
nvpn/options_parse=2Ec b/src/openvpn/options_parse=2Ec
index 404f914=2E=2E5=
cab8b1 100644
--- a/src/openvpn/options_parse=2Ec
+++ b/src/openvpn/options=
_parse=2Ec
@@ -351,6 +351,7 @@
     FILE *fp;
     char line[OPTION_LINE_SI=
ZE + 1];
     char *p[MAX_PARMS + 1];
+    char iobuf[1024];
 
     ++level=
;
     if (level <=3D max_recursive_levels)
@@ -365,6 +366,15 @@
         }=

         if (fp)
         {
+            /* The config may contain inline =
keys and credentials=2E Give stdio
+             * our own buffer and clear=
 it after fclose(), so that no copy is
+             * left in a buffer tha=
t fclose() frees without clearing=2E This
+             * also runs for eve=
ry client connect (--client-config-dir), so
+             * keep the reads =
buffered=2E */
+            if (fp !=3D stdin)
+            {
+            =
    setvbuf(fp, iobuf, _IOFBF, sizeof(iobuf));
+            }
             =
int line_num =3D 0;
             while (fgets(line, sizeof(line), fp))
    =
         {
@@ -396,6 +406,7 @@
             if (fp !=3D stdin)
            =
 {
                 fclose(fp);
+                secure_memzero(iobuf, size=
of(iobuf));
             }
         }
         else

-- 
To view, visit htt=
ps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2448?usp=3Demail
To unsubscribe, or=
 for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settin=
gs?usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Project: openvpn
Ger=
rit-Branch: master
Gerrit-Change-Id: I69b33fb29ea91fa010430de3ae357608fc780=
ac1
Gerrit-Change-Number: 2448
Gerrit-PatchSet: 5
Gerrit-Owner: Hansaem Wi =
<hansaemw@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=
=2Eorg>
Gerrit-Reviewer: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-Revi=
ewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel=
 <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <=
arne-openvpn@rfc2549=2Eorg>
Gerrit-Attention: Gert Doering <gert@greenie=2E=
muc=2Ede>

--rIx7KLaEH8g=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Gert Doering=2E </p>
<p>Hansaem Wi <str=
ong>uploaded patch set #5</strong> to this change=2E</p><p><a href=3D"https=
://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2448?usp=3Demail">View Change</a></p>=
<p>The change is no longer submittable: checks~ChecksSubmitRule is unsatisf=
ied now=2E</p><pre class=3D"blocks" style=3D"font-family: monospace,monospa=
ce; white-space: pre-wrap;">Keep credential, key and config file contents o=
ut of stdio buffers<br><br>fclose() frees the stdio buffer without clearing=
 it, so whatever was read<br>through it stays in freed memory: the password=
 from an --auth-user-pass<br>file, the private key passphrase from an --ask=
pass file, key files read<br>with buffer_read_from_file() (tls-auth, tls-cr=
ypt, tls-crypt-v2 and<br>auth-token keys), and config files, which may cont=
ain inline keys and<br>&lt;auth-user-pass&gt; credentials=2E<br><br>Read ke=
y files with a single platform_open() and read() in<br>buffer_read_from_fil=
e(), like buffer_write_file() writes them=2E The<br>credential and config f=
ile readers parse line by line with fgets(), so<br>give stdio a buffer on t=
he stack there with setvbuf() and clear it after<br>fclose()=2E Reads stay =
buffered, which matters for read_config_file(): it<br>also runs on every cl=
ient connect for --client-config-dir and<br>--client-connect files=2E Also =
clear the password buffer on the stack in<br>get_user_pass_cr()=2E<br><br>F=
ound by scanning freed heap blocks for known secrets: without this change<b=
r>a client freed a 4 KiB stdio buffer holding the --auth-user-pass password=
,<br>one holding the --askpass passphrase, one holding the tls-crypt-v2 cli=
ent<br>key and one holding the inline key and credentials of its config, an=
d a<br>server freed one holding the tls-crypt-v2 server key=2E With this ch=
ange,<br>none=2E<br><br>Assisted-by: Claude Code:claude-opus-5-5<br>Change-=
Id: I69b33fb29ea91fa010430de3ae357608fc780ac1<br>Signed-off-by: Hansaem Wi =
&lt;hansaemw@gmail=2Ecom&gt;<br>---<br>M src/openvpn/buffer=2Ec<br>M src/op=
envpn/misc=2Ec<br>M src/openvpn/options_parse=2Ec<br>3 files changed, 26 in=
sertions(+), 5 deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"fon=
t-family: monospace,monospace; white-space: pre-wrap;">git pull ssh://gerri=
t=2Eopenvpn=2Enet:29418/openvpn refs/changes/48/2448/5</pre><pre style=3D"f=
ont-family: monospace,monospace; white-space: pre-wrap;"><span>diff --git a=
/src/openvpn/buffer=2Ec b/src/openvpn/buffer=2Ec</span><br><span>index 126d=
e0c=2E=2Ea243972 100644</span><br><span>--- a/src/openvpn/buffer=2Ec</span>=
<br><span>+++ b/src/openvpn/buffer=2Ec</span><br><span>@@ -1406,16 +1406,19=
 @@</span><br><span>         return ret;</span><br><span>     }</span><br><=
span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-    FILE *fp =
=3D platform_fopen(filename, &quot;r&quot;);</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-    if (!fp)</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    /* Used for key files: read() straight into ret instead=
 of going through</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
   * stdio, so that no copy of the file is left in a stdio buffer that</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+     * fclose() would fr=
ee without clearing=2E */</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    int fd =3D platform_open(filename, O_RDONLY, 0);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    if (fd =3D=3D -1)</span><br><spa=
n>     {</span><br><span>         return ret;</span><br><span>     }</span>=
<br><span> </span><br><span>     const size_t size =3D file_stat=2Est_size;=
</span><br><span>     ret =3D alloc_buf_gc(size + 1, gc); /* space for trai=
ling \0 */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    size_t =
read_size =3D fread(BPTR(&amp;ret), 1, size, fp);</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-    if (read_size =3D=3D 0)</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    const ssize_t read_size =3D read(fd=
, BPTR(&amp;ret), (unsigned int)size);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    if (read_size &lt;=3D 0)</span><br><span>     {</spa=
n><br><span>         free_buf_gc(&amp;ret, gc);</span><br><span>         go=
to cleanup;</span><br><span>@@ -1424,7 +1427,7 @@</span><br><span>     buf_=
null_terminate(&amp;ret);</span><br><span> </span><br><span> cleanup:</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-    fclose(fp);</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    close(fd);</span><br><span>=
     return ret;</span><br><span> }</span><br><span> </span><br><span>diff =
--git a/src/openvpn/misc=2Ec b/src/openvpn/misc=2Ec</span><br><span>index 3=
986a31=2E=2E250ef38 100644</span><br><span>--- a/src/openvpn/misc=2Ec</span=
><br><span>+++ b/src/openvpn/misc=2Ec</span><br><span>@@ -277,12 +277,17 @@=
</span><br><span>                  */</span><br><span>                 FILE=
 *fp;</span><br><span>                 char password_buf[USER_PASS_LEN] =3D=
 { &#39;\0&#39; };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
               char iobuf[1024];</span><br><span> </span><br><span>        =
         fp =3D platform_fopen(auth_file, &quot;r&quot;);</span><br><span> =
                if (!fp)</span><br><span>                 {</span><br><span=
>                     msg(M_ERR, &quot;Error opening &#39;%s&#39; auth file=
: %s&quot;, prefix, auth_file);</span><br><span>                 }</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+                /* Give stdi=
o our own buffer and clear it after fclose(), so</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+                 * that no copy of the credent=
ials is left in a buffer that</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+                 * fclose() frees without clearing=2E */</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+                setvbuf(fp, =
iobuf, _IOFBF, sizeof(iobuf));</span><br><span> </span><br><span>          =
       if ((flags &amp; GET_USER_PASS_PASSWORD_ONLY) =3D=3D 0)</span><br><s=
pan>                 {</span><br><span>@@ -323,6 +328,8 @@</span><br><span>=
                 }</span><br><span> </span><br><span>                 fclos=
e(fp);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+             =
   secure_memzero(iobuf, sizeof(iobuf));</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+                secure_memzero(password_buf, sizeof(pa=
ssword_buf));</span><br><span> </span><br><span>                 if (!(flag=
s &amp; GET_USER_PASS_PASSWORD_ONLY) &amp;&amp; strlen(up-&gt;username) =3D=
=3D 0)</span><br><span>                 {</span><br><span>diff --git a/src/=
openvpn/options_parse=2Ec b/src/openvpn/options_parse=2Ec</span><br><span>i=
ndex 404f914=2E=2E5cab8b1 100644</span><br><span>--- a/src/openvpn/options_=
parse=2Ec</span><br><span>+++ b/src/openvpn/options_parse=2Ec</span><br><sp=
an>@@ -351,6 +351,7 @@</span><br><span>     FILE *fp;</span><br><span>     =
char line[OPTION_LINE_SIZE + 1];</span><br><span>     char *p[MAX_PARMS + 1=
];</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    char iobuf[10=
24];</span><br><span> </span><br><span>     ++level;</span><br><span>     i=
f (level &lt;=3D max_recursive_levels)</span><br><span>@@ -365,6 +366,15 @@=
</span><br><span>         }</span><br><span>         if (fp)</span><br><spa=
n>         {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
     /* The config may contain inline keys and credentials=2E Give stdio</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+             * our own=
 buffer and clear it after fclose(), so that no copy is</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+             * left in a buffer that fc=
lose() frees without clearing=2E This</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+             * also runs for every client connect (--clie=
nt-config-dir), so</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
            * keep the reads buffered=2E */</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+            if (fp !=3D stdin)</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+            {</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+                setvbuf(fp, iobuf, _IOFBF, siz=
eof(iobuf));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
     }</span><br><span>             int line_num =3D 0;</span><br><span>   =
          while (fgets(line, sizeof(line), fp))</span><br><span>           =
  {</span><br><span>@@ -396,6 +406,7 @@</span><br><span>             if (fp=
 !=3D stdin)</span><br><span>             {</span><br><span>               =
  fclose(fp);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
          secure_memzero(iobuf, sizeof(iobuf));</span><br><span>           =
  }</span><br><span>         }</span><br><span>         else</span><br></pr=
e><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2=
448?usp=3Demail">change 2448</a>=2E To unsubscribe, or for help writing mai=
l filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3De=
mail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/Ema=
ilMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eo=
rg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Ene=
t/c/openvpn/+/2448?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Ch=
ange"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: newpa=
tchset </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<=
div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"disp=
lay:none"> Gerrit-Change-Id: I69b33fb29ea91fa010430de3ae357608fc780ac1 </di=
v>
<div style=3D"display:none"> Gerrit-Change-Number: 2448 </div>
<div styl=
e=3D"display:none"> Gerrit-PatchSet: 5 </div>
<div style=3D"display:none"> =
Gerrit-Owner: Hansaem Wi &lt;hansaemw@gmail=2Ecom&gt; </div>
<div style=3D"=
display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg=
&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt;=
gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-Revi=
ewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourc=
eforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne=
 Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:no=
ne"> Gerrit-Attention: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
=

</body></html>
--rIx7KLaEH8g=--


--===============3062365260484875340==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3062365260484875340==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3062365260484875340==--

