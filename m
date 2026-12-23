Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1FF0606A31A
	for <openvpn-devel@archiver.kernel.org>; Wed, 23 Dec 2026 01:40:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=HgXi+xSf;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=lbUG2qgA;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=aA4wd69e;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=hMnj1UP6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6GRVF/XgpcwGY7f1U9o9toHriJ+2hBY1G3eHT4umkb4=; b=HgXi+xSf2BKn/rI7srqM7VGYEY
	PZ/sjuFCDlyaGPE2WaCGLjUgXps39hD+8Pq20kQaKu4BipWowQbWZv6bpkfKgZQNv2fkuor/SKG0J
	Ucl5w/xyWW1en0CwbtTShE64RqUZQ44qOFit5aeKw9erPO2YgFsR1Grg9+EigqroGpdA=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xgBKl-000000007Vv-0I6F;
	Wed, 23 Dec 2026 01:40:03 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xgBKf-000000007Us-2E4x
 for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 01:39:57 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=b/GDI61AZ3pIy9Pm41iWnkAgQZIpP0Nim5KSw62zvBE=; b=lbUG2qgATMCLFW7vAOGpHXZvmP
 f7JqBK7Qc0csiLSWQuIZXbcOwVdf4iqZmALuNTJZHXavjcyh8oZcrymEGMANlIRi8QgW3ikmcfm+Z
 0QZyKKZuf1bPOb+Q0IxHFEPJgaR1iMfWeIT8EIC8y4c7kRYdlDwh22OKJb2n8IBxRv/w=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=b/GDI61AZ3pIy9Pm41iWnkAgQZIpP0Nim5KSw62zvBE=; b=aA4wd69eV4nHO2qy0U6LHih7lY
 HzTVO/fynEQC9cr4WQp92iBDpxpPQzv4QCRzM1BEw/KjRgrkm6j0kAJOFA87379VU+uZZzpRheZ/B
 GbxRHvqRqNO7tPwjKMIHtE5YaxWNYSNJW44Xv/gm3re+qMtIPuu3ooSMERtWwrE08VKI=;
Received: from mail-wm1-f52.google.com ([209.85.128.52])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xgBKd-000000004Ap-12f4 for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 01:39:57 +0000
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bc37c1b6deso13238405e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 22 Dec 2026 17:39:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797989989; x=1798594789; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=b/GDI61AZ3pIy9Pm41iWnkAgQZIpP0Nim5KSw62zvBE=;
 b=hMnj1UP6gWUFblrLbZxC/gcKONh3K2K791lAkI3yEE5nfb9eQAY/3yIJWd+Ilg3xBs
 Xvin6frWg27p35ymYiL1dlv2cUXThLZKwHmox51KdMrTuzp5WNG+30FrtDvT636yx7dz
 v/iCB6fHpvtbDiBe5VZl3qNiNQ4DxoBuAXoo9cW+BNeMm9ROZNR5DoT10h2pJelG7apk
 2oGnmxlUDPZht03e1idusQamIoxEnSnaOvx3V5Q7oq3h1hKnJfG6xLVFegGZaajmz05o
 o1YZgEmbHJYtXUKPmwKH7T7/dOhIxGLSJD41ZAvx5veZ3N5yVOjmjje6uMRVTatPAYJm
 Kh5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797989989; x=1798594789;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=b/GDI61AZ3pIy9Pm41iWnkAgQZIpP0Nim5KSw62zvBE=;
 b=M9Ms9Mk+VHpgkz3GloVSJJoDyd6V2zQYWFlsmhCMM0GMZwfmal9++3PMWWe5MlGBaE
 NNcZd6w3kcU1IdVb1yy5PIqJZXq5txwrkcquoW7EyQJN+jpqLpSpZFrCg1PviDqMPL4A
 6gINGo9xApefMB7hkcXtAIA8XqHbFaDTDkWYL1F4M1S880+hRb3rdJtfgDp3K7j8C7lb
 XJn3/umGNpvjGPSyh68GmoGR1DCcKt0WtXSSe991R1NDf4KKW6eHEHd0voZfbbR/bhuH
 gAhrNUIp8Y85ip/kTWMq53/jpFMAFhKp4K0G14b/TphO+iU8MaeZNrjJRXUn9y4ZxS2W
 I7iw==
X-Gm-Message-State: AB4q+uHdA6NYoSGchyNiqrF6WDk5sTEtgquz93kuA07KgdxaN77kpvHQ
 bhz/Ev1c89wo/lj1vRe4rjV6dWrOEKIwQJj3qgiP3IJjPJPiIGAxwJhbxCDEy2Iqk7OJTAZLNRw
 jmSKcdx5sMph+aWC79yd1An0odwSB1mbQ/UqUjx6wC1G8tnRNVgeAxN+3IP/AyhPNrNhM
X-Gm-Gg: AZFdTZc3g29gLmPZc17dv64PF9Y0utNB/Q21eRh5uIoCF1UAA66ts1lOW/P9f29hsQj
 GAJMXFa4MZ4K2Gi/b4MaUYPxcjVTKP9PeOva9bJgQEozcdN1ky2ngFaMVE8pK0kD+1icOvSzCCk
 KZc2X8J8X2c1Rc6Hkse55sSwO2qXCaIB23jwPsyCQnPnI7nQzWcQ7aHOWsFUsGLQ2XayRLJbGMc
 qpITzygBUY9CrKWQM/UJA0AQNUDOo8ENVtuRQZjq8aIE7WnV9zSEw865htHNKjLsJloi4B/hj+C
 6TWA3Fd8V5mJ/OaqgIAEKw+z8ntFao2GLd+6WE0P+TURyxdBX2VFFiY8Ot7YEQM7Tjw8Qm8uclq
 A+bB0/JfKmh94gqEjwEIEGxupAEqoSPku3O+ShG+Pz74vLc2Gsxi0zvD2pBWLc0TVr2/yJZFifS
 +acAUCejJBu8yN6RvUZ7rwbzJjrpsBlpDWqag+NKi5Q/8aIvfAAQvBJ+nLjaPKl5UkR2HBmEYkR
 eaXDbvERekpyU9rf2v3KYd4Ar+JmwWRYNH0E5HwVJ8HqEMd/w9VyJ9+DcvjDO2k55q0L7MeVXMy
 NNkMCis+DYP8edssggPJxMPmWKndISQJrnTX6TPLGxOb5hbKWZ8Sz3hSaBMnG3ZQjc4fpIdIrz1
 ENM+N7AS+eawAIIQmTc575B9OwBO0gglEdLogoyoFp56i7knkk1G9ctz1zUM+c/x15tX3fxqL6A
 GXk4roePDavClZ6JqWluYo/s9tK8tYa3w8BN2BWfU=
X-Received: by 2002:a05:600c:3b05:b0:4a3:59c9:a756 with SMTP id
 5b1f17b1804b1-4bdcf8bd559mr75501595e9.6.1797989988440; 
 Tue, 22 Dec 2026 17:39:48 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda4aee05fsm244988755e9.4.2026.12.22.17.39.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 17:39:48 -0800 (PST)
X-Google-Original-From: "Hansaem Wi (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 23 Dec 2026 01:39:47 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: Ief6cb27f745adf127847bc1966732b702ba267e3
X-Gerrit-Change-Number: 2449
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2449?usp=email>
X-Gerrit-Commit: 9484b0b208450f2a793900452b8a020dc123076f
In-Reply-To: <gerrit.1797643613000.Ief6cb27f745adf127847bc1966732b702ba267e3@gerrit.openvpn.net>
References: <gerrit.1797643613000.Ief6cb27f745adf127847bc1966732b702ba267e3@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3NjQzNjEzMDAwLkllZjZjYjI3Zjc0NWFkZjEyNzg0N2JjMTk2NjczMmI3MDJiYTI2N2UzQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <f7a287f3600c3d7e2ff74960827397e08521d144-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xgBKd-000000004Ap-12f4
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: env_set: Clear the
 temporary copies of an env value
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
Content-Type: multipart/mixed; boundary="===============3042859280824325866=="
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3042859280824325866==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="k2FOoewzR0A="; charset=UTF-8

--k2FOoewzR0A=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Gert Doering, Hansaem W=
i, R=C4=83zvan Cojocaru=2E

Hello Arne Schwabe, Gert Doering, R=C4=83zvan C=
ojocaru, 

I'd like you to reexamine a change=2E Please visit

    https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2449?usp=3Demail

to look at the new pat=
ch set (#3)=2E

The following approvals got outdated and were removed:
Code=
-Review-1 by Gert Doering


Change subject: env_set: Clear the temporary co=
pies of an env value
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E

env_set: Clear the temporary copies of an env value

setenv_str_ex(=
) copies the value with string_mod_const() and builds the
"name=3Dvalue" st=
ring in a local gc arena, then releases both with
gc_free() without clearin=
g them=2E env_set_add() keeps its own copy, and
remove_env_item() clears th=
at one when the variable is deleted, but the
two temporaries stay in freed =
memory=2E For --auth-user-pass-verify scripts
and plugins the value is the =
client's password, set once per
authentication in verify_user_pass_script()=
 and verify_user_pass_plugin()=2E

Clear both temporaries before gc_free()=
=2E Since string_mod_const() no
longer returns a const pointer (commit e23f=
3e24), neither temporary has
to be cast for clearing=2E

Found by scanning =
freed heap blocks for a known password on a server with
--auth-user-pass-ve=
rify via-env: every client authentication freed two
blocks from setenv_str_=
ex() holding the password=2E With this change, none=2E

Assisted-by: Claude=
 Code:claude-opus-5-5
Change-Id: Ief6cb27f745adf127847bc1966732b702ba267e3
=
Signed-off-by: Hansaem Wi <hansaemw@gmail=2Ecom>
---
M src/openvpn/env_set=
=2Ec
1 file changed, 7 insertions(+), 2 deletions(-)


  git pull ssh://ger=
rit=2Eopenvpn=2Enet:29418/openvpn refs/changes/49/2449/3

diff --git a/src/=
openvpn/env_set=2Ec b/src/openvpn/env_set=2Ec
index 9494851=2E=2E45bcd72 10=
0644
--- a/src/openvpn/env_set=2Ec
+++ b/src/openvpn/env_set=2Ec
@@ -355,7 =
+355,7 @@
 {
     struct gc_arena gc =3D gc_new();
     const char *name_tm=
p;
-    const char *val_tmp =3D NULL;
+    char *val_tmp =3D NULL;
 
     A=
SSERT(name && strlen(name) > 1);
 
@@ -370,11 +370,16 @@
 
     if (val_tmp=
)
     {
-        const char *str =3D construct_name_value(name_tmp, val_tm=
p, &gc);
+        char *str =3D construct_name_value(name_tmp, val_tmp, &gc=
);
         env_set_add(es, str);
 #if DEBUG_VERBOSE_SETENV
         msg(M_=
INFO, "SETENV_ES '%s'", str);
 #endif
+        /* env_set_add() keeps its o=
wn copy, which is cleared when the
+         * variable is deleted=2E The v=
alue may be a password, so clear the
+         * temporary copies before gc=
_free() releases them=2E */
+        secure_memzero(str, strlen(str));
+   =
     secure_memzero(val_tmp, strlen(val_tmp));
     }
     else
     {

-- =

To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2449?usp=3Demail=

To unsubscribe, or for help writing mail filters, visit https://gerrit=2Eo=
penvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-P=
roject: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ief6cb27f745adf1278=
47bc1966732b702ba267e3
Gerrit-Change-Number: 2449
Gerrit-PatchSet: 3
Gerrit=
-Owner: Hansaem Wi <hansaemw@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <ar=
ne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering <gert@greenie=2Emuc=
=2Ede>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit=
-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attenti=
on: Hansaem Wi <hansaemw@gmail=2Ecom>
Gerrit-Attention: R=C4=83zvan Cojocar=
u <razvanc@mailbox=2Eorg>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2=
549=2Eorg>
Gerrit-Attention: Gert Doering <gert@greenie=2Emuc=2Ede>

--k2FOoewzR0A=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Gert Doering, Hansaem Wi, R=C4=83zvan C=
ojocaru=2E </p>
<p>Hansaem Wi <strong>uploaded patch set #3</strong> to thi=
s change=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/244=
9?usp=3Demail">View Change</a></p><p>The following approvals got outdated a=
nd were removed:
Code-Review-1 by Gert Doering</p><pre class=3D"blocks" sty=
le=3D"font-family: monospace,monospace; white-space: pre-wrap;">env_set: Cl=
ear the temporary copies of an env value<br><br>setenv_str_ex() copies the =
value with string_mod_const() and builds the<br>&quot;name=3Dvalue&quot; st=
ring in a local gc arena, then releases both with<br>gc_free() without clea=
ring them=2E env_set_add() keeps its own copy, and<br>remove_env_item() cle=
ars that one when the variable is deleted, but the<br>two temporaries stay =
in freed memory=2E For --auth-user-pass-verify scripts<br>and plugins the v=
alue is the client&#39;s password, set once per<br>authentication in verify=
_user_pass_script() and verify_user_pass_plugin()=2E<br><br>Clear both temp=
oraries before gc_free()=2E Since string_mod_const() no<br>longer returns a=
 const pointer (commit e23f3e24), neither temporary has<br>to be cast for c=
learing=2E<br><br>Found by scanning freed heap blocks for a known password =
on a server with<br>--auth-user-pass-verify via-env: every client authentic=
ation freed two<br>blocks from setenv_str_ex() holding the password=2E With=
 this change, none=2E<br><br>Assisted-by: Claude Code:claude-opus-5-5<br>Ch=
ange-Id: Ief6cb27f745adf127847bc1966732b702ba267e3<br>Signed-off-by: Hansae=
m Wi &lt;hansaemw@gmail=2Ecom&gt;<br>---<br>M src/openvpn/env_set=2Ec<br>1 =
file changed, 7 insertions(+), 2 deletions(-)<br><br></pre><pre class=3D"bl=
ocks" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">gi=
t pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/49/2449/3</p=
re><pre style=3D"font-family: monospace,monospace; white-space: pre-wrap;">=
<span>diff --git a/src/openvpn/env_set=2Ec b/src/openvpn/env_set=2Ec</span>=
<br><span>index 9494851=2E=2E45bcd72 100644</span><br><span>--- a/src/openv=
pn/env_set=2Ec</span><br><span>+++ b/src/openvpn/env_set=2Ec</span><br><spa=
n>@@ -355,7 +355,7 @@</span><br><span> {</span><br><span>     struct gc_are=
na gc =3D gc_new();</span><br><span>     const char *name_tmp;</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-    const char *val_tmp =3D NULL;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    char *val_tmp =
=3D NULL;</span><br><span> </span><br><span>     ASSERT(name &amp;&amp; str=
len(name) &gt; 1);</span><br><span> </span><br><span>@@ -370,11 +370,16 @@<=
/span><br><span> </span><br><span>     if (val_tmp)</span><br><span>     {<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-        const char *st=
r =3D construct_name_value(name_tmp, val_tmp, &amp;gc);</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        char *str =3D construct_name_va=
lue(name_tmp, val_tmp, &amp;gc);</span><br><span>         env_set_add(es, s=
tr);</span><br><span> #if DEBUG_VERBOSE_SETENV</span><br><span>         msg=
(M_INFO, &quot;SETENV_ES &#39;%s&#39;&quot;, str);</span><br><span> #endif<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        /* env_set_a=
dd() keeps its own copy, which is cleared when the</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+         * variable is deleted=2E The value =
may be a password, so clear the</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+         * temporary copies before gc_free() releases them=2E *=
/</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        secure_mem=
zero(str, strlen(str));</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        secure_memzero(val_tmp, strlen(val_tmp));</span><br><span>     =
}</span><br><span>     else</span><br><span>     {</span><br></pre><p>To vi=
ew, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2449?usp=3D=
email">change 2449</a>=2E To unsubscribe, or for help writing mail filters,=
 visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">sett=
ings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"=
><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAct=
ion"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvp=
n/+/2449?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></d=
iv></div>

<div style=3D"display:none"> Gerrit-MessageType: newpatchset </d=
iv>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=
=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"=
> Gerrit-Change-Id: Ief6cb27f745adf127847bc1966732b702ba267e3 </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Number: 2449 </div>
<div style=3D"disp=
lay:none"> Gerrit-PatchSet: 3 </div>
<div style=3D"display:none"> Gerrit-Ow=
ner: Hansaem Wi &lt;hansaemw@gmail=2Ecom&gt; </div>
<div style=3D"display:n=
one"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </di=
v>
<div style=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt;gert@gree=
nie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=
=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=
=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Hansaem Wi=
 &lt;hansaemw@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-At=
tention: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div sty=
le=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc254=
9=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Gert Doer=
ing &lt;gert@greenie=2Emuc=2Ede&gt; </div>

</body></html>
--k2FOoewzR0A=--


--===============3042859280824325866==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3042859280824325866==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3042859280824325866==--

