Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7275C606A31A
	for <openvpn-devel@archiver.kernel.org>; Mon, 21 Dec 2026 12:46:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=jO+eSBXa;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=iG4Taw0H;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Pn70CTR8;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=SrRdyC1O
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AQcQZvUDNMXEchXzk6BnxKrKO7POjya6Pqf533Qwz9U=; b=jO+eSBXao/KXpkUzVxGJpjOU/z
	GGL9WRdDal6SCA1u7kF506CSKqqKO4St/vFo84/Wq3vQzyorZK7qVwS6/YM3+W+LqAs6BdgplzDUp
	ugph2j7aKOO7Tk3a/XWkBEOz3sMxlg8FPWY/VeTG8soHFRC96VTpR6c+8PYTSAYOI9gU=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfcmV-0000000049r-2WRx;
	Mon, 21 Dec 2026 12:46:23 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xfcmU-0000000049k-2aeC
 for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 12:46:22 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=CaeC023G7xT8Ejc9IXyr5o3kZ762ZW5vArzgiJbR9ec=; b=iG4Taw0HuHaJdLVDwYEZ5FwNRf
 nSdYr3fU597SjYX9sjxdLP4OfdbF+oqLzGGS/Fq9rXJnjtJxqViRqOL78vNCm5xFbqRR6X31G1Uc3
 rIwSf9f46gWTTFVxx3bw/xrhlqFCWaiHr2wrDjKVY67iqKabFK8BHn7ebEJUxGFjQ8dE=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=CaeC023G7xT8Ejc9IXyr5o3kZ762ZW5vArzgiJbR9ec=; b=Pn70CTR8RT6baEPfhfdLXg1u8x
 OZ5arv2NRh2PG1Y+aYKf7N0uNaYcAC9FwcjrZd2Orys13vDQ3qSdArkLQHP4RKR8GZbvw3IwnQRCL
 wtcaJ6tKE5eQQgwCFtapJXMkPk3hKiF0vJxlg/CnSYhvWz8kGQe3G01ytKXXMxxF2MRo=;
Received: from mail-wm1-f43.google.com ([209.85.128.43])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfcmT-000000001GC-33mU for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 12:46:22 +0000
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-49d05d51553so27378235e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 21 Dec 2026 04:46:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797857175; x=1798461975; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=CaeC023G7xT8Ejc9IXyr5o3kZ762ZW5vArzgiJbR9ec=;
 b=SrRdyC1OYRXRUE0yY69Pl11DxuBTE4lF8eG8Vl+2J8Dj2K87Z+nPfpeNDGXOe4TCVw
 RBTskFRBN7ttIXK1Y8efH3BE4KA+ZhoT1oYIUUXXK/GEMY3gpPiXZRwGJZUNLU+x/3hH
 KmB9VQEn+jAw1SWNeVbCLTYabzaKsCVPD7ZwNE/pxczZRNgQcc6zWfYTFW/QwGTGzv05
 NoTRswpTUuwtPgdJhpSonfn8NRMPyQcujJvl/WHMVhm1Dip0aBcghqtlKNrhgAbcJIBd
 PQCtREZ2kqg31gUIEhz05q4gRLnq1Poe45z7JBtuATb2PC770uUwChQplo/CDYJOFB8I
 Oq2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797857175; x=1798461975;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=CaeC023G7xT8Ejc9IXyr5o3kZ762ZW5vArzgiJbR9ec=;
 b=Qkk0Do8h9aP9EHltqXHxT4XfQ/hJP/XNaS6aY+dGQxoxxHR03ZD2d4CbCvKlunsT/Y
 TftQTYyACQIXiJswZKKkbwhkfj2qKZuK5vqrwCTgrDkCn0ycGJwCpLI0DPki2eTl19GY
 HgKolfW4l5FjWOcaQdWnrSZtfp7X4X7MwC7ITCwKEPcCtOqJ0i2Ia3iA167lHlu1I1rC
 vyNUeyt6H+RXpBpWTNFsv4wZurQvPN7/UBMviWUp38lfmrD1dKgqd8NAxt3AP9iO3wzE
 RU3rMohqEi9gKv6po2eSKW/wxfwEbQsfkcHCyMy7drzPI82uRX7u5sTJcdvEdZl3lhn3
 Yllw==
X-Gm-Message-State: AB4q+uECJmofyJonu1pCTjFznJsuxCyXCYBBx9gJ6Y33TRGI0c7TJTGx
 N32lA/TnKfAMIJupqJsPMk2zfL66OlfLTjb5CoqgW7jd3BcV7xmHoGGoJCd5T4TgBISJDDrRNpX
 Wx3xNS9YnkH2ODIbRRW0t2X9BwLK69tvThHVgct22IRr+cfEi0HO7Wk2MpFlS1zPnPpGO
X-Gm-Gg: AZFdTZen6qJirEeYMPzn0a8/CqwmHd/nfCBpljC/WKFPd6qJNsWhWrNnrFcOuA/E7dw
 z6EFtxPgzrtSIKfdv86E+C4pnl76gs0xWdgwXtSgstEfQg2M6Q3sfaZ+TQ9KtThkc4lAAc3mSqj
 qKxlEE2OndxWpQKtzl3olt1F73XU0itkLcuaLMfzAXaiGQgTbyBkiNVOiKQQ3tUlM3k+bs+6YoR
 9TGjBtKRYI/53SXjbPwnyR03dgUAZqZymGaJlCpHha8e8cvj7sBGdKoIp6kIGN8qZQkbJx42aax
 U/Z6SDF/5D3tavgjZ3rQICuhx9hmRQ3CExsm9gHaXmHqbFa9/Fn+uQG39K17LC0LyOid1FLUAQ5
 cWwjVoAXgDY9pI9mDOQ4kQcmkmGUjMxCDO3zvQMTYTis/bU1W4osqotYxLwXm5NfoYcabHl2JfB
 igKYBZG36h43ATi3vcm+S3QHC09mlEN2yrnnQAxefD0QgM3AerehZEAkoKNwOA6MPxVD3c+JiFc
 VKB9tDWd3h3ojpbKmAAL3JMySQir4oFjoFJq0Vdy+CZn1C1tHTzb2mQB6YHMvoBtpYTxy9iFtD0
 022LxV2I4fYInRuaTP433CH53MusrZdCFf82y9mXAS8c1KqbBaXHuHuG7Df7VKpU4xrgAyWIg4S
 1cVosHg3SoSnrr0PkBw/Pq4nwGq2obJef3SpA4KRPkOpjrCdnfqfuxdkCHGuaM5QwH+Q5Fq3JQf
 QnQmEAuHzD+mqeoCibHFr2ZqGrgrE9pMmCU9eDEg==
X-Received: by 2002:a05:600c:3b0e:b0:4bb:e992:1ddc with SMTP id
 5b1f17b1804b1-4bdb2567e7dmr118057585e9.31.1797857174891; 
 Mon, 21 Dec 2026 04:46:14 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdccbcc642sm1767985e9.0.2026.12.21.04.46.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 04:46:14 -0800 (PST)
X-Google-Original-From: "Hansaem Wi (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 21 Dec 2026 12:46:13 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Ief6cb27f745adf127847bc1966732b702ba267e3
X-Gerrit-Change-Number: 2449
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2449?usp=email>
X-Gerrit-Commit: 31bfac9948e62df7a841867ac114d54e66fc6d82
In-Reply-To: <gerrit.1797643613000.Ief6cb27f745adf127847bc1966732b702ba267e3@gerrit.openvpn.net>
References: <gerrit.1797643613000.Ief6cb27f745adf127847bc1966732b702ba267e3@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3NjQzNjEzMDAwLkllZjZjYjI3Zjc0NWFkZjEyNzg0N2JjMTk2NjczMmI3MDJiYTI2N2UzQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <8ea31d407a7557a44e1552229945738c7fe91659-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfcmT-000000001GC-33mU
Subject: [Openvpn-devel] [S] Change in openvpn[master]: env_set: Clear the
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
Content-Type: multipart/mixed; boundary="===============5637771809911913971=="
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5637771809911913971==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="07x4UIinJgY="; charset=UTF-8

--07x4UIinJgY=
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
ch set (#2)=2E

The following approvals got outdated and were removed:
Code=
-Review+2 by R=C4=83zvan Cojocaru, Code-Review-1 by Gert Doering

The chang=
e is no longer submittable: Code-Review and checks~ChecksSubmitRule are uns=
atisfied now=2E


Change subject: env_set: Clear the temporary copies of an=
 env value
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

e=
nv_set: Clear the temporary copies of an env value

setenv_str_ex() copies =
the value with string_mod_const() and builds the
"name=3Dvalue" string in a=
 local gc arena, then releases both with
gc_free() without clearing them=2E=
 env_set_add() keeps its own copy, and
remove_env_item() clears that one wh=
en the variable is deleted, but the
two temporaries stay in freed memory=2E=
 For --auth-user-pass-verify scripts
and plugins the value is the client's =
password, set once per
authentication in verify_user_pass_script() and veri=
fy_user_pass_plugin()=2E

Clear both temporaries before gc_free()=2E Make t=
he value copy with
string_alloc() and string_mod() rather than string_mod_c=
onst(), so that
neither pointer has to be declared const and cast back for =
clearing=2E

Found by scanning freed heap blocks for a known password on a =
server with
--auth-user-pass-verify via-env: every client authentication fr=
eed two
blocks from setenv_str_ex() holding the password=2E With this chang=
e, none=2E

Assisted-by: Claude Code:claude-opus-5-5
Change-Id: Ief6cb27f74=
5adf127847bc1966732b702ba267e3
Signed-off-by: Hansaem Wi <hansaemw@gmail=2E=
com>
---
M src/openvpn/env_set=2Ec
1 file changed, 9 insertions(+), 3 delet=
ions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/change=
s/49/2449/2

diff --git a/src/openvpn/env_set=2Ec b/src/openvpn/env_set=2Ec=

index 9494851=2E=2Ed3d6c5e 100644
--- a/src/openvpn/env_set=2Ec
+++ b/src/=
openvpn/env_set=2Ec
@@ -355,7 +355,7 @@
 {
     struct gc_arena gc =3D gc_n=
ew();
     const char *name_tmp;
-    const char *val_tmp =3D NULL;
+    ch=
ar *val_tmp =3D NULL;
 
     ASSERT(name && strlen(name) > 1);
 
@@ -363,18=
 +363,24 @@
 
     if (value)
     {
-        val_tmp =3D string_mod_const(=
value, value_include, value_exclude, value_replace, &gc);
+        val_tmp =
=3D string_alloc(value, &gc);
+        string_mod(val_tmp, value_include, v=
alue_exclude, value_replace);
     }
 
     ASSERT(es);
 
     if (val_tmp)=

     {
-        const char *str =3D construct_name_value(name_tmp, val_tmp=
, &gc);
+        char *str =3D construct_name_value(name_tmp, val_tmp, &gc)=
;
         env_set_add(es, str);
 #if DEBUG_VERBOSE_SETENV
         msg(M_I=
NFO, "SETENV_ES '%s'", str);
 #endif
+        /* env_set_add() keeps its ow=
n copy, which is cleared when the
+         * variable is deleted=2E The va=
lue may be a password, so clear the
+         * temporary copies before gc_=
free() releases them=2E */
+        secure_memzero(str, strlen(str));
+    =
    secure_memzero(val_tmp, strlen(val_tmp));
     }
     else
     {

-- 
=
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2449?usp=3Demail
=
To unsubscribe, or for help writing mail filters, visit https://gerrit=2Eop=
envpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Pr=
oject: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ief6cb27f745adf12784=
7bc1966732b702ba267e3
Gerrit-Change-Number: 2449
Gerrit-PatchSet: 2
Gerrit-=
Owner: Hansaem Wi <hansaemw@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arn=
e-openvpn@rfc2549=2Eorg>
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

--07x4UIinJgY=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Gert Doering, Hansaem Wi, R=C4=83zvan C=
ojocaru=2E </p>
<p>Hansaem Wi <strong>uploaded patch set #2</strong> to thi=
s change=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/244=
9?usp=3Demail">View Change</a></p><p>The following approvals got outdated a=
nd were removed:
Code-Review+2 by R=C4=83zvan Cojocaru, Code-Review-1 by Ge=
rt Doering</p><p>The change is no longer submittable: Code-Review and check=
s~ChecksSubmitRule are unsatisfied now=2E</p><pre class=3D"blocks" style=3D=
"font-family: monospace,monospace; white-space: pre-wrap;">env_set: Clear t=
he temporary copies of an env value<br><br>setenv_str_ex() copies the value=
 with string_mod_const() and builds the<br>&quot;name=3Dvalue&quot; string =
in a local gc arena, then releases both with<br>gc_free() without clearing =
them=2E env_set_add() keeps its own copy, and<br>remove_env_item() clears t=
hat one when the variable is deleted, but the<br>two temporaries stay in fr=
eed memory=2E For --auth-user-pass-verify scripts<br>and plugins the value =
is the client&#39;s password, set once per<br>authentication in verify_user=
_pass_script() and verify_user_pass_plugin()=2E<br><br>Clear both temporari=
es before gc_free()=2E Make the value copy with<br>string_alloc() and strin=
g_mod() rather than string_mod_const(), so that<br>neither pointer has to b=
e declared const and cast back for clearing=2E<br><br>Found by scanning fre=
ed heap blocks for a known password on a server with<br>--auth-user-pass-ve=
rify via-env: every client authentication freed two<br>blocks from setenv_s=
tr_ex() holding the password=2E With this change, none=2E<br><br>Assisted-b=
y: Claude Code:claude-opus-5-5<br>Change-Id: Ief6cb27f745adf127847bc1966732=
b702ba267e3<br>Signed-off-by: Hansaem Wi &lt;hansaemw@gmail=2Ecom&gt;<br>--=
-<br>M src/openvpn/env_set=2Ec<br>1 file changed, 9 insertions(+), 3 deleti=
ons(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: monospace,m=
onospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:294=
18/openvpn refs/changes/49/2449/2</pre><pre style=3D"font-family: monospace=
,monospace; white-space: pre-wrap;"><span>diff --git a/src/openvpn/env_set=
=2Ec b/src/openvpn/env_set=2Ec</span><br><span>index 9494851=2E=2Ed3d6c5e 1=
00644</span><br><span>--- a/src/openvpn/env_set=2Ec</span><br><span>+++ b/s=
rc/openvpn/env_set=2Ec</span><br><span>@@ -355,7 +355,7 @@</span><br><span>=
 {</span><br><span>     struct gc_arena gc =3D gc_new();</span><br><span>  =
   const char *name_tmp;</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-    const char *val_tmp =3D NULL;</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    char *val_tmp =3D NULL;</span><br><span> </span><br><s=
pan>     ASSERT(name &amp;&amp; strlen(name) &gt; 1);</span><br><span> </sp=
an><br><span>@@ -363,18 +363,24 @@</span><br><span> </span><br><span>     i=
f (value)</span><br><span>     {</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-        val_tmp =3D string_mod_const(value, value_include, value=
_exclude, value_replace, &amp;gc);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        val_tmp =3D string_alloc(value, &amp;gc);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+        string_mod(val_tmp, va=
lue_include, value_exclude, value_replace);</span><br><span>     }</span><b=
r><span> </span><br><span>     ASSERT(es);</span><br><span> </span><br><spa=
n>     if (val_tmp)</span><br><span>     {</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-        const char *str =3D construct_name_value(name_=
tmp, val_tmp, &amp;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        char *str =3D construct_name_value(name_tmp, val_tmp, &amp;gc);=
</span><br><span>         env_set_add(es, str);</span><br><span> #if DEBUG_=
VERBOSE_SETENV</span><br><span>         msg(M_INFO, &quot;SETENV_ES &#39;%s=
&#39;&quot;, str);</span><br><span> #endif</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        /* env_set_add() keeps its own copy, which i=
s cleared when the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
        * variable is deleted=2E The value may be a password, so clear the<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+         * temporary=
 copies before gc_free() releases them=2E */</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+        secure_memzero(str, strlen(str));</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        secure_memzero(val_t=
mp, strlen(val_tmp));</span><br><span>     }</span><br><span>     else</spa=
n><br><span>     {</span><br></pre><p>To view, visit <a href=3D"https://ger=
rit=2Eopenvpn=2Enet/c/openvpn/+/2449?usp=3Demail">change 2449</a>=2E To uns=
ubscribe, or for help writing mail filters, visit <a href=3D"https://gerrit=
=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope it=
emtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"acti=
on" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2449?usp=3Demail"/><meta ite=
mprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display=
:none"> Gerrit-MessageType: newpatchset </div>
<div style=3D"display:none">=
 Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch:=
 master </div>
<div style=3D"display:none"> Gerrit-Change-Id: Ief6cb27f745a=
df127847bc1966732b702ba267e3 </div>
<div style=3D"display:none"> Gerrit-Cha=
nge-Number: 2449 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 2 </d=
iv>
<div style=3D"display:none"> Gerrit-Owner: Hansaem Wi &lt;hansaemw@gmai=
l=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwa=
be &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> G=
errit-Reviewer: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div st=
yle=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mai=
lbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel=
 &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"displ=
ay:none"> Gerrit-Attention: Hansaem Wi &lt;hansaemw@gmail=2Ecom&gt; </div>
=
<div style=3D"display:none"> Gerrit-Attention: R=C4=83zvan Cojocaru &lt;raz=
vanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attention=
: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-Attention: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; <=
/div>

</body></html>
--07x4UIinJgY=--


--===============5637771809911913971==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5637771809911913971==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5637771809911913971==--

