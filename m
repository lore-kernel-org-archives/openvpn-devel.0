Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB796606A32D
	for <openvpn-devel@archiver.kernel.org>; Sat, 19 Dec 2026 01:27:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=XXnhcRwz;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=mUxUJXwj;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=BNdoRnIh;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=dNUPMGQu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=fRyQVKFSnVYE/Ej4HjTUjiof0jq4xgdZacV05PQTnMw=; b=XXnhcRwzJ/sW0bHi8bNjxHhN34
	txKYcTdV+mDjcrUzfxs+/l4OsIWOpx8v05dN0g/8J1KpuE27B0cxmU0pNJxYkvm6YN4aQDWRKBGln
	97LHdokMwm1Fk8/3dghZ4R75wna8/cyZrvJf9cPUHmjZNswW8gjemlTbe69ZzqZWbnF8=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xejDw-000000004o6-1fLI;
	Sat, 19 Dec 2026 01:27:00 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xejDu-000000004ny-1iDZ
 for openvpn-devel@lists.sourceforge.net;
 Sat, 19 Dec 2026 01:26:58 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=aHKEYPpjjX4Sg5Qbj/6llzb3i8qk96dXuT+JegJ7c+o=; b=mUxUJXwjY83azPImf8f1KPumK4
 0YJfDZwTQzzVawMdpWQ/4lDbFJ5aEUvK8FkzWD0lb7bR+SnOjEHunHNHQe03cYaimWzHwwPherVkq
 +rx1RREwm44QRea+pKtakz3lw9cE2ss2ga45bbEhtQicBCsKZ2Gj66GVxwYqws9dcL98=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=aHKEYPpjjX4Sg5Qbj/6llzb3i8qk96dXuT+JegJ7c+o=; b=BNdoRnIhhyxHLSmAOVp9GL1rHz
 3FlAewVhzl3j2bMqlYz3GrlDfeVcqm+j17zzjgMolHQPM1RigY8S1NAGVAh5Fkr5i2tsJsA0Rs8I8
 GTmG/2A5lHZft/35gzHQVbeU/cQj2M+k2KNCsoKkkyqjnqm6xUzULX/X5Yj5LJlD7hTw=;
Received: from mail-wr1-f48.google.com ([209.85.221.48])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xejDt-000000007Bl-29fO for openvpn-devel@lists.sourceforge.net;
 Sat, 19 Dec 2026 01:26:58 +0000
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-4eeb3dfef6fso104708f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 18 Dec 2026 17:26:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797643611; x=1798248411; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=aHKEYPpjjX4Sg5Qbj/6llzb3i8qk96dXuT+JegJ7c+o=;
 b=dNUPMGQuxYc4ODEh7pjRev6VTqdEBCw0uq2C5Xpo71g9DKe+TXBjerqGoem75/SmPb
 BnBefZR2UXxLTu7IGRtuOgiNXw1/1cSHjR631hK6t1sNC8XyekY3tj6St/6T4MRTR/xX
 jIfFUjlAkzaJmowdLke6rycPt4+8RrZF+iOT7W5RqE5p72M8x17XdOyaZ/RRW9jpTYS+
 G+PEkwNiikZibkp7GLmlBypI3ZWMjJ0WLXhtcO0igKJH+FfcS58xxTv/4eODPIOdmwyS
 JD/E3+SiltyoiLPP37xWwxWWi4Ooh1av1POY/kIuEGqgW02E1ffwAh3CbruCAtBnaQ0b
 y1NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797643611; x=1798248411;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=aHKEYPpjjX4Sg5Qbj/6llzb3i8qk96dXuT+JegJ7c+o=;
 b=AknZU2snNSow9mZ0WPpkWpQR8k1Y7/Z1u4rhTgC5N8r6kg5AnfiD/JglbnsBKRjsxI
 q00dWAY5uszlx9gSqhaJ7y0e9Ti32R0UzJJ37v4mzidKuf9qaUylibO+ghgXe550MPp1
 R6XKN8B3sKt1EcsEi9xqHbJu3F/BwKpNP/QtVddS9nVX1dhtqFB+eVApuptLtJiVIz0Q
 fEjN+5c9cMpxg3OLOg20a3BiRoFtY5unySp7bDiCI6mXdNUdOWHiq/MM+gkU2SGb0Ntv
 I2dVaND905bsVb0ekj5ThgWFKEd0lzEcpQIEASKGp/58RFsvsY9/UmnONKtDK9Mciszc
 fgzA==
X-Gm-Message-State: AB4q+uH7e+nMKpLtKto0MBevg6ycdEaeZu6esnGuWz3DStfByETihwdv
 49R8nU5rzkZiQPiZ6kJflz4OmIX1z7snzfjcVpZ4PuajxaAwWOceWZm9Ab20bEOOXy/8iLSXw3Y
 TdJWt1pundGvZewLEMP4DO0A8MU+U54LLQcUj7iO7gKZYCfeSTxUzhLKwtP98vyXXHk9QpjtIHK
 FBBdiAjw==
X-Gm-Gg: AZFdTZcjIsTaeTeA472JzV4odGjPj94afaNkS9AgDgUnWdwjOPiy0SlKgjUpHccULp3
 jCyq43IM/GAaYLv0NGinD84EfCilh0gafE2RQOdk/5utIGJP1LVzKOpWHlnrEd5zOfRX6YNk4eA
 yZbeftOd5hE6Rb5n+m0S8EXEsl97GAcDH8bmEty3pmWywZ4sCEhNVFppX/lwb72yJJHj84dfb25
 csR+bhdB0ZUpFOhlfkPMB/Yrw+yiCTA4Z0X4f8LqZhI5mjs+qPwTrtPaia4xi1pXkZghHsNUtfk
 QwZ0XcKqsAVOkjDIbC/5vujLSIEv0UqjzbAUtABJhZUEko0UdhGnj8bgFwmO7B/n77fc1JUpuEu
 6/Vp1Od6bUq6Ei7AfphyLEi8Enpr0lzJArHCh62c1r7G1pq9P9Hytyt8+mAnlPU+HM+2HWeuRPt
 s3zESMVSDmDDxcoAKUJOCmKzNw/JPRcgV66F4JuyJyxlI9YSWres+YpkHApJFOZUm+ar7ljz1Mz
 MgGaTMZkhJKD3jjFH+ZD01nOeHEFXBLnuaBY3VC/TmKBTi0k1oR7zwEkypm/T9meTYZNy6+pY4a
 dqP5G0NAdZGmqZ6x90j8HoQuWaaG5FYur9R7PPJWL/BR0CHVv3PGlGrDXc1gqdqLpO1Zvmklyr5
 GfdxiY03/64rAd9/cqdbtEDrc7nNlx+ohC4xfasXNpLDqOwHMtrY7WIh3xrz8q5MkU9lFbpdPun
 dMd02iRbUQwXsSAKndkWBs+XM5cBYexUuw7eAn3Q==
X-Received: by 2002:a05:6000:208a:b0:48f:bcdf:6f7d with SMTP id
 ffacd0b85a97d-4eee41593bamr314686f8f.34.1797643610805; 
 Fri, 18 Dec 2026 17:26:50 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eeddd15306sm364179f8f.3.2026.12.18.17.26.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 17:26:50 -0800 (PST)
X-Google-Original-From: "Hansaem Wi (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sat, 19 Dec 2026 01:26:49 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I69b33fb29ea91fa010430de3ae357608fc780ac1
X-Gerrit-Change-Number: 2448
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2448?usp=email>
X-Gerrit-Commit: bc4a2af186b41279f04d60b04eed8ccc8626f580
References: <gerrit.1797643608000.I69b33fb29ea91fa010430de3ae357608fc780ac1@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3NjQzNjA4MDAwLkk2OWIzM2ZiMjllYTkxZmEwMTA0MzBkZTNhZTM1NzYwOGZjNzgwYWMxQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <1f5ee68e588946cf01419f4d30ab4701ba330e79-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xejDt-000000007Bl-29fO
Subject: [Openvpn-devel] [S] Change in openvpn[master]: Read credential,
 key and config files without stdio buffering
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
Reply-To: hansaemw@gmail.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Hansaem Wi \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============3680721720119366553=="
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3680721720119366553==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="6Fh4CzLUO0o="; charset=UTF-8

--6Fh4CzLUO0o=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2448?usp=3Demail

to review the following change=2E
=


Change subject: Read credential, key and config files without stdio buffe=
ring
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

Read cr=
edential, key and config files without stdio buffering

fclose() frees the =
stdio buffer without clearing it, so whatever was read
through it stays in =
freed memory: the password from an --auth-user-pass
file, the private key p=
assphrase from an --askpass file, key files read
with buffer_read_from_file=
() (tls-auth, tls-crypt, tls-crypt-v2 and
auth-token keys), and config file=
s, which may contain inline keys and
<auth-user-pass> credentials=2E

Turn =
off stdio buffering for these files with setvbuf(), so that the data
goes s=
traight into OpenVPN's own buffers=2E fgets() then reads one byte per
read(=
) call, which does not matter for small files read at startup=2E Also
clear=
 the password buffer on the stack in get_user_pass_cr()=2E

Found by scanni=
ng freed heap blocks for known secrets: without this change
a client freed =
a 4 KiB stdio buffer holding the --auth-user-pass password,
one holding the=
 --askpass passphrase, one holding the tls-crypt-v2 client
key and one hold=
ing the inline key and credentials of its config, and a
server freed one ho=
lding the tls-crypt-v2 server key=2E With this change,
none=2E

Assisted-by=
: Claude Code:claude-opus-5-5
Change-Id: I69b33fb29ea91fa010430de3ae357608f=
c780ac1
Signed-off-by: Hansaem Wi <hansaemw@gmail=2Ecom>
---
M src/openvpn/=
buffer=2Ec
M src/openvpn/misc=2Ec
M src/openvpn/options_parse=2Ec
3 files c=
hanged, 14 insertions(+), 0 deletions(-)



  git pull ssh://gerrit=2Eopenv=
pn=2Enet:29418/openvpn refs/changes/48/2448/1

diff --git a/src/openvpn/buf=
fer=2Ec b/src/openvpn/buffer=2Ec
index 126de0c=2E=2E869d218 100644
--- a/sr=
c/openvpn/buffer=2Ec
+++ b/src/openvpn/buffer=2Ec
@@ -1411,6 +1411,9 @@
   =
  {
         return ret;
     }
+    /* Used for key files: read straight i=
nto ret, so that no copy of the
+     * file is left in a stdio buffer that=
 fclose() frees without clearing=2E */
+    setvbuf(fp, NULL, _IONBF, 0);
 =

     const size_t size =3D file_stat=2Est_size;
     ret =3D alloc_buf_gc(=
size + 1, gc); /* space for trailing \0 */
diff --git a/src/openvpn/misc=2E=
c b/src/openvpn/misc=2Ec
index 3986a31=2E=2Eccaaf86 100644
--- a/src/openvp=
n/misc=2Ec
+++ b/src/openvpn/misc=2Ec
@@ -283,6 +283,9 @@
                 =
{
                     msg(M_ERR, "Error opening '%s' auth file: %s", prefi=
x, auth_file);
                 }
+                /* Do not let the C libr=
ary keep a copy of the credentials in
+                 * a stdio buffer, w=
hich fclose() frees without clearing=2E */
+                setvbuf(fp, NUL=
L, _IONBF, 0);
 
                 if ((flags & GET_USER_PASS_PASSWORD_ONLY)=
 =3D=3D 0)
                 {
@@ -323,6 +326,7 @@
                 }
 
    =
             fclose(fp);
+                secure_memzero(password_buf, size=
of(password_buf));
 
                 if (!(flags & GET_USER_PASS_PASSWORD_=
ONLY) && strlen(up->username) =3D=3D 0)
                 {
diff --git a/src=
/openvpn/options_parse=2Ec b/src/openvpn/options_parse=2Ec
index 404f914=2E=
=2E0cf9752 100644
--- a/src/openvpn/options_parse=2Ec
+++ b/src/openvpn/opt=
ions_parse=2Ec
@@ -365,6 +365,13 @@
         }
         if (fp)
         {
=
+            /* The config may contain inline keys and credentials; do not =
let
+             * the C library keep a copy in a stdio buffer, which fclo=
se()
+             * frees without clearing=2E */
+            if (fp !=3D =
stdin)
+            {
+                setvbuf(fp, NULL, _IONBF, 0);
+     =
       }
             int line_num =3D 0;
             while (fgets(line, s=
izeof(line), fp))
             {

-- 
To view, visit https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/2448?usp=3Demail
To unsubscribe, or for help writing m=
ail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Ger=
rit-MessageType: newchange
Gerrit-Project: openvpn
Gerrit-Branch: master
Ge=
rrit-Change-Id: I69b33fb29ea91fa010430de3ae357608fc780ac1
Gerrit-Change-Num=
ber: 2448
Gerrit-PatchSet: 1
Gerrit-Owner: Hansaem Wi <hansaemw@gmail=2Ecom=
>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: ope=
nvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne=
 Schwabe <arne-openvpn@rfc2549=2Eorg>

--6Fh4CzLUO0o=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Hansaem Wi would like Arne Sc=
hwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/2448?usp=3Demail">View Change</a></p><pre=
 class=3D"blocks" style=3D"font-family: monospace,monospace; white-space: p=
re-wrap;">Read credential, key and config files without stdio buffering<br>=
<br>fclose() frees the stdio buffer without clearing it, so whatever was re=
ad<br>through it stays in freed memory: the password from an --auth-user-pa=
ss<br>file, the private key passphrase from an --askpass file, key files re=
ad<br>with buffer_read_from_file() (tls-auth, tls-crypt, tls-crypt-v2 and<b=
r>auth-token keys), and config files, which may contain inline keys and<br>=
&lt;auth-user-pass&gt; credentials=2E<br><br>Turn off stdio buffering for t=
hese files with setvbuf(), so that the data<br>goes straight into OpenVPN&#=
39;s own buffers=2E fgets() then reads one byte per<br>read() call, which d=
oes not matter for small files read at startup=2E Also<br>clear the passwor=
d buffer on the stack in get_user_pass_cr()=2E<br><br>Found by scanning fre=
ed heap blocks for known secrets: without this change<br>a client freed a 4=
 KiB stdio buffer holding the --auth-user-pass password,<br>one holding the=
 --askpass passphrase, one holding the tls-crypt-v2 client<br>key and one h=
olding the inline key and credentials of its config, and a<br>server freed =
one holding the tls-crypt-v2 server key=2E With this change,<br>none=2E<br>=
<br>Assisted-by: Claude Code:claude-opus-5-5<br>Change-Id: I69b33fb29ea91fa=
010430de3ae357608fc780ac1<br>Signed-off-by: Hansaem Wi &lt;hansaemw@gmail=
=2Ecom&gt;<br>---<br>M src/openvpn/buffer=2Ec<br>M src/openvpn/misc=2Ec<br>=
M src/openvpn/options_parse=2Ec<br>3 files changed, 14 insertions(+), 0 del=
etions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: monospac=
e,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:=
29418/openvpn refs/changes/48/2448/1</pre><pre style=3D"font-family: monosp=
ace,monospace; white-space: pre-wrap;"><span>diff --git a/src/openvpn/buffe=
r=2Ec b/src/openvpn/buffer=2Ec</span><br><span>index 126de0c=2E=2E869d218 1=
00644</span><br><span>--- a/src/openvpn/buffer=2Ec</span><br><span>+++ b/sr=
c/openvpn/buffer=2Ec</span><br><span>@@ -1411,6 +1411,9 @@</span><br><span>=
     {</span><br><span>         return ret;</span><br><span>     }</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    /* Used for key files: r=
ead straight into ret, so that no copy of the</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+     * file is left in a stdio buffer that fclose=
() frees without clearing=2E */</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    setvbuf(fp, NULL, _IONBF, 0);</span><br><span> </span><br><=
span>     const size_t size =3D file_stat=2Est_size;</span><br><span>     r=
et =3D alloc_buf_gc(size + 1, gc); /* space for trailing \0 */</span><br><s=
pan>diff --git a/src/openvpn/misc=2Ec b/src/openvpn/misc=2Ec</span><br><spa=
n>index 3986a31=2E=2Eccaaf86 100644</span><br><span>--- a/src/openvpn/misc=
=2Ec</span><br><span>+++ b/src/openvpn/misc=2Ec</span><br><span>@@ -283,6 +=
283,9 @@</span><br><span>                 {</span><br><span>               =
      msg(M_ERR, &quot;Error opening &#39;%s&#39; auth file: %s&quot;, pref=
ix, auth_file);</span><br><span>                 }</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+                /* Do not let the C library =
keep a copy of the credentials in</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+                 * a stdio buffer, which fclose() frees witho=
ut clearing=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
              setvbuf(fp, NULL, _IONBF, 0);</span><br><span> </span><br><sp=
an>                 if ((flags &amp; GET_USER_PASS_PASSWORD_ONLY) =3D=3D 0)=
</span><br><span>                 {</span><br><span>@@ -323,6 +326,7 @@</sp=
an><br><span>                 }</span><br><span> </span><br><span>         =
        fclose(fp);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
                secure_memzero(password_buf, sizeof(password_buf));</span><=
br><span> </span><br><span>                 if (!(flags &amp; GET_USER_PASS=
_PASSWORD_ONLY) &amp;&amp; strlen(up-&gt;username) =3D=3D 0)</span><br><spa=
n>                 {</span><br><span>diff --git a/src/openvpn/options_parse=
=2Ec b/src/openvpn/options_parse=2Ec</span><br><span>index 404f914=2E=2E0cf=
9752 100644</span><br><span>--- a/src/openvpn/options_parse=2Ec</span><br><=
span>+++ b/src/openvpn/options_parse=2Ec</span><br><span>@@ -365,6 +365,13 =
@@</span><br><span>         }</span><br><span>         if (fp)</span><br><s=
pan>         {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
       /* The config may contain inline keys and credentials; do not let</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+             * the C l=
ibrary keep a copy in a stdio buffer, which fclose()</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+             * frees without clearing=2E =
*/</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            if (f=
p !=3D stdin)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
      {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            =
    setvbuf(fp, NULL, _IONBF, 0);</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+            }</span><br><span>             int line_num =3D 0=
;</span><br><span>             while (fgets(line, sizeof(line), fp))</span>=
<br><span>             {</span><br></pre><p>To view, visit <a href=3D"https=
://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2448?usp=3Demail">change 2448</a>=2E =
To unsubscribe, or for help writing mail filters, visit <a href=3D"https://=
gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemsc=
ope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=
=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"u=
rl" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2448?usp=3Demail"/><=
meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D=
"display:none"> Gerrit-MessageType: newchange </div>
<div style=3D"display:=
none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-B=
ranch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I69b33f=
b29ea91fa010430de3ae357608fc780ac1 </div>
<div style=3D"display:none"> Gerr=
it-Change-Number: 2448 </div>
<div style=3D"display:none"> Gerrit-PatchSet:=
 1 </div>
<div style=3D"display:none"> Gerrit-Owner: Hansaem Wi &lt;hansaem=
w@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne=
 Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:no=
ne"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&g=
t; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;a=
rne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--6Fh4CzLUO0o=--


--===============3680721720119366553==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3680721720119366553==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3680721720119366553==--

