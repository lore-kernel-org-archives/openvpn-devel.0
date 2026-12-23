Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6177606A31A
	for <openvpn-devel@archiver.kernel.org>; Wed, 23 Dec 2026 11:43:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=XQT7qCMA;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Cu+wHDgS;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=ScFo+xiB;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=QbKhF5Vm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OLXjCl9jmvcLpWNvBoHtUs2Zoil1G8qfZ+GhTW03mMY=; b=XQT7qCMA5wxwk2VwKnvXWWgzv3
	Qth/2o/iSkh8c8SKdK/qwK9Y7DfWcC049SJjtxnttCUVN5qMc2fbHFSx1JtjE8j06tACu0k5un2Om
	LyHtgjDbBWzFhnMDE+d98eLoTdj8pzMhzgXJGfGvywueKMiJOpntVqOxqOUj4/fkTvIA=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xgKks-0000000075t-2ghE;
	Wed, 23 Dec 2026 11:43:38 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xgKkq-0000000075f-1Exs
 for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 11:43:36 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=1DjgPB5Ou51wRZO7eJoAeZTni/0iX4l6kf8e1gzLrZM=; b=Cu+wHDgS5SZ6u01DeZXV2HA/WF
 6BPr9w4le4ZmsnAnobN4iLxgb5PEWWJwDvXwbvCOD7Ayzyt4iahdsgvsM71hr53zRgP3tgdW81YbZ
 Q5wzoRpEHUl9WTxY7h9Z+0OHAiTj5xcAcpEVFM1uMXqBLV6//7+LRmwT/pKzwZrboFmU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=1DjgPB5Ou51wRZO7eJoAeZTni/0iX4l6kf8e1gzLrZM=; b=ScFo+xiBz+XxBvWYkJ9D8iW2gA
 /QpdYHYu439x/dxw4jFDR6OfC0HOOQd6dkUiEe0SkqAhNd6y4OEC+LARKCnfqSdLCVdMf5lFgbgYK
 nJh3nCFcSJTKWQgdAbuPqJrEHoqGhA9ZoHBj9Om+/xsAbw0goO2UY+EgW9Qe+YqDfzzk=;
Received: from mail-wr1-f44.google.com ([209.85.221.44])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xgKkZ-000000004UL-2GqO for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 11:43:20 +0000
Received: by mail-wr1-f44.google.com with SMTP id
 ffacd0b85a97d-4f1416dd8a2so334201f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 23 Dec 2026 03:43:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798026193; x=1798630993; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=1DjgPB5Ou51wRZO7eJoAeZTni/0iX4l6kf8e1gzLrZM=;
 b=QbKhF5Vm/6vd/JEzKzA0nIz7pLC6WFElS36bLjce00iaxbixDbq7sHmwbsmzt3IHql
 zxPh8UqIz9Zi3DuAVRqbNFDvOWXRwzI+4AkwGcg9XY+KcdaT652mfct2NPbe74knOtgk
 qingEbRCqPKCLvqP5LNRTI2XxFo+heX9OojnOJz1C62qv59XSdKJCMtkbjRn/ccN0dEg
 ejO+DJC6pdIgZRp6C9UZ0JtYn0U/j1UR9F3XU24VWAzfkl/dYC09CVXCIOvTu5SPlAcy
 wBNhOSiYAwNByLjBSiHoXYDabwyF6YEx79jH3rJqxyBNUJNgtR1UH5IQ+Bq3bMVjbjUc
 6tQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798026193; x=1798630993;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=1DjgPB5Ou51wRZO7eJoAeZTni/0iX4l6kf8e1gzLrZM=;
 b=BdeDeBa/XzKjhOguXyXS2LbGquP2ijkAhM8U3qlsg/ncc9a2rTsDUEBcYIIqmJHWV7
 iLYWH6grztNYbzp+3ry5sT6oZ0NHdxRBe9jXuNV36I8v5Ej7MjA9Qxw8Qu4ZaFNghhsq
 GwfcIOlyw2yBRal39iYPVBSPo87QDlRuHRElg8AoRNIAd6o7ltEuGxj4W4vw4l8hVCXT
 gNtjcxUuKQz0hdlacoB9Y/u12nbOzFKLJTYcQJe0he5swa3X7aSJZnwCfHvZarm3kKtB
 BX4WthCeZJtHuhiCa4J5mxrT9l1Eo5o2gcxJTDIx0R4uXkaDERvz6yNhnNQal2+5bX3p
 h7YA==
X-Gm-Message-State: AB4q+uG8b7Kpqd0JNypTxbei74jBiqJ+mpYKYhRKyQYjqIIFDYKacrDE
 Jdfkonup7dRDoGcr0PpRkugQjQK+v3itzoOx8QGMAHXwwhzDO5RjRiPm424jpuWrh382cugwsXf
 nfpdikBYXh8LJ+YGW6dAQN+QU6s6ilXQAqxNOfGObREw4LhRABjuxY+LSdZjVlxTVHTXy
X-Gm-Gg: AZFdTZc0jjh9JvPcQCbctMU9Gr/64QXx2f9USeucKtWBc2y+cR2VLvTxH/E7Goivhnd
 yBHTdgtaJ6OCB+kLyd/4F9q7Z0LP+KDReNP5825iyqxhkshOimB2swP97AHtAW0c93VMQYyuTbI
 uP4/IFROFtPMBfULhx6WH2RCaaMmRlT2bBJquSTb7hsztyu8OX74hqWYMfYRWsBfaVEitzY0/PJ
 mMBhaKRnmSp+Jg6NhCUQVbfTZJSndvMyNLrptmqGTpdKPjGIjhFFLoBYISaoQ/2z+vOwtiAlQ5P
 GZQ1NOuH7ui8X4snOQ1HfRpchahOUO1cAGB3GRVIRQLMRlKJ7FvTRVQ+CnQ585LnL0V2NnABO/7
 +vSCY7X7sY4bEg2uLRhiBvA2um1Gj/faTdQ8HAGnu4ven8rw3TKDvIrhadG3EjuYUFqpDVGBKtL
 vGEM8cNAPUsmTAiW8fqlAjHB/nnsObhUL63BoQCbWaVLxpSgLCEFDMsyOvWMx2d7QobFrTR19NH
 8qv6uhqHBnKhqO+oTjD8BE3w4RD51Rw1VLWUBX8bWLQCovidrJgMGPjdYcZ96wNJewrasO+dYEG
 4nmalplxF8eVvCAInVMtjr3Rm6GfUeh1haXFKoORKXl9nrf4OOnrfmWFSK6FCcY2CBBd/0zzjKM
 o0JtF0PK2pJP7+i3dVwGU6IX+DEMvoCM8wHDc2od7a3lzscuooI3A1ZFtd6uzU2inGLGwis3NQr
 F/XXC78B9ok6Gnhhsba6DPubP23NhZ4R71Huv/phg=
X-Received: by 2002:a05:600c:34d3:b0:4bd:96c1:5643 with SMTP id
 5b1f17b1804b1-4bdcf8b9583mr95611375e9.29.1798026192714; 
 Wed, 23 Dec 2026 03:43:12 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef133a58cesm30597053f8f.17.2026.12.23.03.43.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 03:43:12 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 23 Dec 2026 11:43:10 +0000
To: Hansaem Wi <hansaemw@gmail.com>,
 =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 4
X-Gerrit-Change-Id: Ief6cb27f745adf127847bc1966732b702ba267e3
X-Gerrit-Change-Number: 2449
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2449?usp=email>
X-Gerrit-Commit: 68a0fbae48a64a2efed6f555162e7f8fcc3ec879
In-Reply-To: <gerrit.1797643613000.Ief6cb27f745adf127847bc1966732b702ba267e3@gerrit.openvpn.net>
References: <gerrit.1797643613000.Ief6cb27f745adf127847bc1966732b702ba267e3@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3NjQzNjEzMDAwLkllZjZjYjI3Zjc0NWFkZjEyNzg0N2JjMTk2NjczMmI3MDJiYTI2N2UzQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <917170d4ebd44f697cbafedb5580e4e1d69dac48-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xgKkZ-000000004UL-2GqO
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
From: "Gert Doering \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, hansaemw@gmail.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============0863464082812224931=="
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0863464082812224931==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="C9iSJPDNPnQ="; charset=UTF-8

--C9iSJPDNPnQ=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#4) to the change originally cre=
ated by Hansaem Wi=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2449?usp=
=3Demail )

The following approvals got outdated and were removed:
Build-Re=
quest+1 by Gert Doering, Code-Review+2 by Gert Doering


Change subject: en=
v_set: Clear the temporary copies of an env value
=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

env_set: Clear the temporary copies o=
f an env value

setenv_str_ex() copies the value with string_mod_const() an=
d builds the
"name=3Dvalue" string in a local gc arena, then releases both =
with
gc_free() without clearing them=2E env_set_add() keeps its own copy, a=
nd
remove_env_item() clears that one when the variable is deleted, but the
=
two temporaries stay in freed memory=2E For --auth-user-pass-verify scripts=

and plugins the value is the client's password, set once per
authenticatio=
n in verify_user_pass_script() and verify_user_pass_plugin()=2E

Clear both=
 temporaries before gc_free()=2E Since string_mod_const() no
longer returns=
 a const pointer (commit e23f3e24), neither temporary has
to be cast for cl=
earing=2E

Found by scanning freed heap blocks for a known password on a se=
rver with
--auth-user-pass-verify via-env: every client authentication free=
d two
blocks from setenv_str_ex() holding the password=2E With this change,=
 none=2E

Assisted-by: Claude Code:claude-opus-5-5
Change-Id: Ief6cb27f745a=
df127847bc1966732b702ba267e3
Signed-off-by: Hansaem Wi <hansaemw@gmail=2Eco=
m>
Acked-by: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit URL: https://ger=
rit=2Eopenvpn=2Enet/c/openvpn/+/2449
Message-Id: <20261223071520=2E9852-1-g=
ert@greenie=2Emuc=2Ede>
URL: https://lore=2Ekernel=2Eorg/openvpn-devel/2026=
1223071520=2E9852-1-gert@greenie=2Emuc=2Ede
Signed-off-by: Gert Doering <ge=
rt@greenie=2Emuc=2Ede>
---
M src/openvpn/env_set=2Ec
1 file changed, 7 inse=
rtions(+), 2 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/o=
penvpn refs/changes/49/2449/4

diff --git a/src/openvpn/env_set=2Ec b/src/o=
penvpn/env_set=2Ec
index 9494851=2E=2E45bcd72 100644
--- a/src/openvpn/env_=
set=2Ec
+++ b/src/openvpn/env_set=2Ec
@@ -355,7 +355,7 @@
 {
     struct gc=
_arena gc =3D gc_new();
     const char *name_tmp;
-    const char *val_tmp=
 =3D NULL;
+    char *val_tmp =3D NULL;
 
     ASSERT(name && strlen(name) =
> 1);
 
@@ -370,11 +370,16 @@
 
     if (val_tmp)
     {
-        const cha=
r *str =3D construct_name_value(name_tmp, val_tmp, &gc);
+        char *str=
 =3D construct_name_value(name_tmp, val_tmp, &gc);
         env_set_add(es,=
 str);
 #if DEBUG_VERBOSE_SETENV
         msg(M_INFO, "SETENV_ES '%s'", str=
);
 #endif
+        /* env_set_add() keeps its own copy, which is cleared w=
hen the
+         * variable is deleted=2E The value may be a password, so =
clear the
+         * temporary copies before gc_free() releases them=2E */=

+        secure_memzero(str, strlen(str));
+        secure_memzero(val_tmp=
, strlen(val_tmp));
     }
     else
     {

-- 
To view, visit https://ger=
rit=2Eopenvpn=2Enet/c/openvpn/+/2449?usp=3Demail
To unsubscribe, or for hel=
p writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=
=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Project: openvpn
Gerrit-Br=
anch: master
Gerrit-Change-Id: Ief6cb27f745adf127847bc1966732b702ba267e3
Ge=
rrit-Change-Number: 2449
Gerrit-PatchSet: 4
Gerrit-Owner: Hansaem Wi <hansa=
emw@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>=

Gerrit-Reviewer: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-Reviewer: R=
=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openv=
pn-devel@lists=2Esourceforge=2Enet>

--C9iSJPDNPnQ=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #4</strong> to the change originally created by Hans=
aem Wi=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2449?=
usp=3Demail">View Change</a></p><p>The following approvals got outdated and=
 were removed:
Build-Request+1 by Gert Doering, Code-Review+2 by Gert Doeri=
ng</p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; whit=
e-space: pre-wrap;">env_set: Clear the temporary copies of an env value<br>=
<br>setenv_str_ex() copies the value with string_mod_const() and builds the=
<br>&quot;name=3Dvalue&quot; string in a local gc arena, then releases both=
 with<br>gc_free() without clearing them=2E env_set_add() keeps its own cop=
y, and<br>remove_env_item() clears that one when the variable is deleted, b=
ut the<br>two temporaries stay in freed memory=2E For --auth-user-pass-veri=
fy scripts<br>and plugins the value is the client&#39;s password, set once =
per<br>authentication in verify_user_pass_script() and verify_user_pass_plu=
gin()=2E<br><br>Clear both temporaries before gc_free()=2E Since string_mod=
_const() no<br>longer returns a const pointer (commit e23f3e24), neither te=
mporary has<br>to be cast for clearing=2E<br><br>Found by scanning freed he=
ap blocks for a known password on a server with<br>--auth-user-pass-verify =
via-env: every client authentication freed two<br>blocks from setenv_str_ex=
() holding the password=2E With this change, none=2E<br><br>Assisted-by: Cl=
aude Code:claude-opus-5-5<br>Change-Id: Ief6cb27f745adf127847bc1966732b702b=
a267e3<br>Signed-off-by: Hansaem Wi &lt;hansaemw@gmail=2Ecom&gt;<br>Acked-b=
y: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>Gerrit URL: https://gerr=
it=2Eopenvpn=2Enet/c/openvpn/+/2449<br>Message-Id: &lt;20261223071520=2E985=
2-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://lore=2Ekernel=2Eorg/openvpn=
-devel/20261223071520=2E9852-1-gert@greenie=2Emuc=2Ede<br>Signed-off-by: Ge=
rt Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M src/openvpn/env_set=
=2Ec<br>1 file changed, 7 insertions(+), 2 deletions(-)<br><br></pre><pre c=
lass=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre=
-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/49=
/2449/4</pre><pre style=3D"font-family: monospace,monospace; white-space: p=
re-wrap;"><span>diff --git a/src/openvpn/env_set=2Ec b/src/openvpn/env_set=
=2Ec</span><br><span>index 9494851=2E=2E45bcd72 100644</span><br><span>--- =
a/src/openvpn/env_set=2Ec</span><br><span>+++ b/src/openvpn/env_set=2Ec</sp=
an><br><span>@@ -355,7 +355,7 @@</span><br><span> {</span><br><span>     st=
ruct gc_arena gc =3D gc_new();</span><br><span>     const char *name_tmp;</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-    const char *val_tmp=
 =3D NULL;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    char =
*val_tmp =3D NULL;</span><br><span> </span><br><span>     ASSERT(name &amp;=
&amp; strlen(name) &gt; 1);</span><br><span> </span><br><span>@@ -370,11 +3=
70,16 @@</span><br><span> </span><br><span>     if (val_tmp)</span><br><spa=
n>     {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        const=
 char *str =3D construct_name_value(name_tmp, val_tmp, &amp;gc);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+        char *str =3D construc=
t_name_value(name_tmp, val_tmp, &amp;gc);</span><br><span>         env_set_=
add(es, str);</span><br><span> #if DEBUG_VERBOSE_SETENV</span><br><span>   =
      msg(M_INFO, &quot;SETENV_ES &#39;%s&#39;&quot;, str);</span><br><span=
> #endif</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        /* =
env_set_add() keeps its own copy, which is cleared when the</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+         * variable is deleted=2E T=
he value may be a password, so clear the</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+         * temporary copies before gc_free() releases =
them=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        s=
ecure_memzero(str, strlen(str));</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+        secure_memzero(val_tmp, strlen(val_tmp));</span><br><s=
pan>     }</span><br><span>     else</span><br><span>     {</span><br></pre=
><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/24=
49?usp=3Demail">change 2449</a>=2E To unsubscribe, or for help writing mail=
 filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Dem=
ail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/Emai=
lMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eor=
g/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet=
/c/openvpn/+/2449?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Cha=
nge"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: newpat=
chset </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<d=
iv style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"displ=
ay:none"> Gerrit-Change-Id: Ief6cb27f745adf127847bc1966732b702ba267e3 </div=
>
<div style=3D"display:none"> Gerrit-Change-Number: 2449 </div>
<div style=
=3D"display:none"> Gerrit-PatchSet: 4 </div>
<div style=3D"display:none"> G=
errit-Owner: Hansaem Wi &lt;hansaemw@gmail=2Ecom&gt; </div>
<div style=3D"d=
isplay:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&=
gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt;g=
ert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-Revie=
wer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourc=
eforge=2Enet&gt; </div>

</body></html>
--C9iSJPDNPnQ=--


--===============0863464082812224931==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0863464082812224931==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0863464082812224931==--

