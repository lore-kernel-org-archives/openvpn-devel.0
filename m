Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED1E2606A31F
	for <openvpn-devel@archiver.kernel.org>; Wed, 23 Dec 2026 11:43:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=VEVMYILy;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Tvvq3mM7;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=EqYA+QTy;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=IdFVRH+A
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5pduqP0coDuYtfVf2ZCxl4U5sNMqFK/7jnMDCQzqJ8E=; b=VEVMYILyFoZPwOSi+x5xQL31sz
	tYcokUbcheV7ZhohhQ82mLRZaGOiGexAAk3QtAzXsidN2KEzwT7Fuk1xV2DB4iuKXOuQjs6XVMOX4
	aPf8FTw71mqNnqYbyzsybomTZiiMtbXXZQTU/5w+beh5OHj9Nrovg3YFPJFLiTR+w09U=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xgKks-000000003yj-2jI5;
	Wed, 23 Dec 2026 11:43:38 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xgKkq-000000003yT-1Erm
 for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 11:43:36 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=XOPqdZE7wBRnNJ5xlO/Sse3mX0GWp1ZqI4neOct605M=; b=Tvvq3mM7NhqR9lFwT5ZnNcNNzl
 XsntJW4qY4miHVfYrmE1p+r+1pYE1LjbtbEYaeZCplLwX9JW1lkLkyTnh6JtDs0YQyrmzzXC6PR5t
 PkNdf5Qq2VLcXDSCLw3WP0gJkKzmtwHbEHzMCGUASFLlLCq9hyGsuKT5yHo4vXvqk/Jg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=XOPqdZE7wBRnNJ5xlO/Sse3mX0GWp1ZqI4neOct605M=; b=EqYA+QTyCQlxjAgdbFMocUDKvJ
 MgwemAMxGdQDbfmrmOMCZ09kbGEssvjOgPE5PoyCOZA7ImQ8dcKV4A3cBwiplR1N1kc5ce56NoIWH
 3MyPmVk5jXszrffR1r756zNc7IkBKJRUR8+pdZVisrErR1zk9uaIWLYmeX46UkkU22vI=;
Received: from mail-wr1-f49.google.com ([209.85.221.49])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xgKka-000000004UN-1eou for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 11:43:21 +0000
Received: by mail-wr1-f49.google.com with SMTP id
 ffacd0b85a97d-4efa36da9ccso1069879f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 23 Dec 2026 03:43:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798026194; x=1798630994; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=XOPqdZE7wBRnNJ5xlO/Sse3mX0GWp1ZqI4neOct605M=;
 b=IdFVRH+AhvchZivCvLCnh8ll07ULj5i5nle8scLbG2p1tY1ScVOay6OROprO4RROpq
 B2WcWseZronO3Zle3Bj/4ed8LljoXn1zFCqQh74fa0UtlNs/9fDW1wjdLTqScb1QcUNu
 c729XwdMyKhHZBB6C/g1RHU2LKpPfz+4KJHwZ7HSjW6VwXYF1BK8R8KTJAIHd20Jfows
 pJARf2d7yoolxN2ayuvJLEk9fsD8LeNG83HMzHamYz/Pk7Z03s5IwQgRDH6qLXk2lrqU
 JCWbA7XIAs5FviZIL5HrdvxPCvar9dub2GjLywM6CdRvQazcDB3JbJuzFdYNl02dcmA4
 mVtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798026194; x=1798630994;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=XOPqdZE7wBRnNJ5xlO/Sse3mX0GWp1ZqI4neOct605M=;
 b=2ajCjQfWr+fpeQ3HJBgxyfZMTmGI6BzsB5VOdVcc7T66PLU2d92uQt8ursGzttP3do
 WQWNLTaqFq8F0TpXHOzUpRFyhhULyP8Q1UPbEMfnmormcw5j9GO3whiGyyYUBH4sKoJp
 t50+6oTLRDPO6rt1ukPuaCwN7ELdvDgpoFVV6bsK1e3E1t1XNdrwNivYdibpPqJVaF8g
 WpcaNqoL/CvaV5iFaljWS50iHzuikfnin2ggeIzcX4ux+RIOjiWGoiJZTjmPReeFKkBV
 Vwz65yvU/Jc4P3Uz3QxLKK1rYpD7Y96PoFoON8QCRjTTD+Kb92P6jvkpTffoUPr8bZSJ
 VcHg==
X-Forwarded-Encrypted: i=1;
 AL+hErESlWn9BoAdplkqyseqT2PoKNsXM8ZQ3CXaisMkHhbIfVKRuvkW9A1SWrCp6rS+SrA7CQ7L03kzLwSzws7E@lists.sourceforge.net
X-Gm-Message-State: AB4q+uHE2FH71j0hb8fA5bWDLZ9iLLaYYxRTSg44b0X9Q46pRIzHn1Fb
 nkDldsUtyyO1bvhLYRSWClFPRSBeB2n2kNr66dh5oBjFy+P15iUQ1fm1Gz3Ne+CITbEi74MC48K
 XDNwa7/vyQGfR0HX46f1vHaRPwm8saAMlUAy+Amjb62gZJZyXvkM+7GpKPWSlnZGzD0jsNFo910
 REg2Uttg==
X-Gm-Gg: AZFdTZc77IUDMg/RNp+XMk+Ad2YHdICr0ZhxinRQ9KE++sw3+WGmV7hOONvjV8xogtB
 Ip4k6CAyskdRg/r7T9O+vITGHB2Wy5Axn9oUxcStBzafEAmX6o0zx2nXlvW96vTMYvDQtqqFSfa
 Z3tThF6cfy5aNF2HkBJlY1JzWhtAKODrp+5dry1zfXJwAYrGFIF83lHUarrtM5r6vikCqzUU5nh
 MqtnJ/eE6Bejmh0QNm9M97QjnxalWLjUIYb2TH/RIqfQ1kYFEtKh7pyd6TsRdNksT/ubkPU06lJ
 j5u2j033Fn1kREAnQpUmuvXEy9VEpXLNc2hdXLEUk3DKO3VcdxmGACa/pYa2zh1whp/7fo3wBjL
 wX/njxrucPvdgJoYDcCwbM9i/0dEsyDw3DDa/A0NZQz4PZFZCjww5aCcDTqv770IXgVwBzcRc2h
 d/6nj9GgW9a1jIS+UjNI+O6lX+bUicw3zL9HrX3+cROqFdLCgXCf2YqkeAhP+JxHeRIWbW1cqzz
 kKMvS4FOYnL0u5v5pvv7Vv8+gPqME6fiOCSZD1DC9Ybb1P1eDPMV3AEktABxpml1nkMfQ2p//X7
 MZvZlciP1YUNR9fDcdCnLB4BITUgBY/P4k1zprJ8UG+sc4s5YnapofHVc9RaKdxhisENI1x11cE
 gNRoFeLxSsyUAkgXNhkGcnFY78IXmXTOwH6OFmzZBjlwo/te6Yz+08UvH7WYnsqKWvRXDMycBe9
 IzhgWrcYIeJyGeZLD+OsUmJL5pfRtxb6EJC+xBUMw=
X-Received: by 2002:a05:6000:29d5:b0:4f0:16c4:465b with SMTP id
 ffacd0b85a97d-4f016c44785mr6285211f8f.50.1798026193560; 
 Wed, 23 Dec 2026 03:43:13 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f13e47cc58sm5456944f8f.36.2026.12.23.03.43.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 03:43:13 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 23 Dec 2026 11:43:12 +0000
To: Hansaem Wi <hansaemw@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 4
X-Gerrit-Change-Id: Ief6cb27f745adf127847bc1966732b702ba267e3
X-Gerrit-Change-Number: 2449
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2449?usp=email>
X-Gerrit-Commit: 68a0fbae48a64a2efed6f555162e7f8fcc3ec879
In-Reply-To: <gerrit.1797643613000.Ief6cb27f745adf127847bc1966732b702ba267e3@gerrit.openvpn.net>
References: <gerrit.1797643613000.Ief6cb27f745adf127847bc1966732b702ba267e3@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3NjQzNjEzMDAwLkllZjZjYjI3Zjc0NWFkZjEyNzg0N2JjMTk2NjczMmI3MDJiYTI2N2UzQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <917170d4ebd44f697cbafedb5580e4e1d69dac48-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xgKka-000000004UN-1eou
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
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============6057821950184826406=="
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6057821950184826406==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="ZY3Q7PUxo3E="; charset=UTF-8

--ZY3Q7PUxo3E=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2449?usp=3Demail )

Change subject: env_set: Clear the temporar=
y copies of an env value
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E

env_set: Clear the temporary copies of an env value

setenv_s=
tr_ex() copies the value with string_mod_const() and builds the
"name=3Dval=
ue" string in a local gc arena, then releases both with
gc_free() without c=
learing them=2E env_set_add() keeps its own copy, and
remove_env_item() cle=
ars that one when the variable is deleted, but the
two temporaries stay in =
freed memory=2E For --auth-user-pass-verify scripts
and plugins the value i=
s the client's password, set once per
authentication in verify_user_pass_sc=
ript() and verify_user_pass_plugin()=2E

Clear both temporaries before gc_f=
ree()=2E Since string_mod_const() no
longer returns a const pointer (commit=
 e23f3e24), neither temporary has
to be cast for clearing=2E

Found by scan=
ning freed heap blocks for a known password on a server with
--auth-user-pa=
ss-verify via-env: every client authentication freed two
blocks from setenv=
_str_ex() holding the password=2E With this change, none=2E

Assisted-by: C=
laude Code:claude-opus-5-5
Change-Id: Ief6cb27f745adf127847bc1966732b702ba2=
67e3
Signed-off-by: Hansaem Wi <hansaemw@gmail=2Ecom>
Acked-by: Gert Doerin=
g <gert@greenie=2Emuc=2Ede>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/op=
envpn/+/2449
Message-Id: <20261223071520=2E9852-1-gert@greenie=2Emuc=2Ede>
=
URL: https://lore=2Ekernel=2Eorg/openvpn-devel/20261223071520=2E9852-1-gert=
@greenie=2Emuc=2Ede
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
-=
--
M src/openvpn/env_set=2Ec
1 file changed, 7 insertions(+), 2 deletions(-=
)




diff --git a/src/openvpn/env_set=2Ec b/src/openvpn/env_set=2Ec
index =
9494851=2E=2E45bcd72 100644
--- a/src/openvpn/env_set=2Ec
+++ b/src/openvpn=
/env_set=2Ec
@@ -355,7 +355,7 @@
 {
     struct gc_arena gc =3D gc_new();
 =
    const char *name_tmp;
-    const char *val_tmp =3D NULL;
+    char *val=
_tmp =3D NULL;
 
     ASSERT(name && strlen(name) > 1);
 
@@ -370,11 +370,1=
6 @@
 
     if (val_tmp)
     {
-        const char *str =3D construct_name=
_value(name_tmp, val_tmp, &gc);
+        char *str =3D construct_name_value=
(name_tmp, val_tmp, &gc);
         env_set_add(es, str);
 #if DEBUG_VERBOSE=
_SETENV
         msg(M_INFO, "SETENV_ES '%s'", str);
 #endif
+        /* en=
v_set_add() keeps its own copy, which is cleared when the
+         * varia=
ble is deleted=2E The value may be a password, so clear the
+         * tem=
porary copies before gc_free() releases them=2E */
+        secure_memzero(=
str, strlen(str));
+        secure_memzero(val_tmp, strlen(val_tmp));
     =
}
     else
     {

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2449?usp=3Demail
To unsubscribe, or for help writing mail filters, v=
isit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageTyp=
e: merged
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I=
ef6cb27f745adf127847bc1966732b702ba267e3
Gerrit-Change-Number: 2449
Gerrit-=
PatchSet: 4
Gerrit-Owner: Hansaem Wi <hansaemw@gmail=2Ecom>
Gerrit-Reviewer=
: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering <=
gert@greenie=2Emuc=2Ede>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mai=
lbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2En=
et>

--ZY3Q7PUxo3E=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2449?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">env_set: Clear the temporary copie=
s of an env value<br><br>setenv_str_ex() copies the value with string_mod_c=
onst() and builds the<br>&quot;name=3Dvalue&quot; string in a local gc aren=
a, then releases both with<br>gc_free() without clearing them=2E env_set_ad=
d() keeps its own copy, and<br>remove_env_item() clears that one when the v=
ariable is deleted, but the<br>two temporaries stay in freed memory=2E For =
--auth-user-pass-verify scripts<br>and plugins the value is the client&#39;=
s password, set once per<br>authentication in verify_user_pass_script() and=
 verify_user_pass_plugin()=2E<br><br>Clear both temporaries before gc_free(=
)=2E Since string_mod_const() no<br>longer returns a const pointer (commit =
e23f3e24), neither temporary has<br>to be cast for clearing=2E<br><br>Found=
 by scanning freed heap blocks for a known password on a server with<br>--a=
uth-user-pass-verify via-env: every client authentication freed two<br>bloc=
ks from setenv_str_ex() holding the password=2E With this change, none=2E<b=
r><br>Assisted-by: Claude Code:claude-opus-5-5<br>Change-Id: Ief6cb27f745ad=
f127847bc1966732b702ba267e3<br>Signed-off-by: Hansaem Wi &lt;hansaemw@gmail=
=2Ecom&gt;<br>Acked-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>Ger=
rit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2449<br>Message-Id: &lt=
;20261223071520=2E9852-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://lore=
=2Ekernel=2Eorg/openvpn-devel/20261223071520=2E9852-1-gert@greenie=2Emuc=2E=
de<br>Signed-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br=
>M src/openvpn/env_set=2Ec<br>1 file changed, 7 insertions(+), 2 deletions(=
-)<br><br></pre>
<pre style=3D"font-family: monospace,monospace; white-spac=
e: pre-wrap;"><span>diff --git a/src/openvpn/env_set=2Ec b/src/openvpn/env_=
set=2Ec</span><br><span>index 9494851=2E=2E45bcd72 100644</span><br><span>-=
-- a/src/openvpn/env_set=2Ec</span><br><span>+++ b/src/openvpn/env_set=2Ec<=
/span><br><span>@@ -355,7 +355,7 @@</span><br><span> {</span><br><span>    =
 struct gc_arena gc =3D gc_new();</span><br><span>     const char *name_tmp=
;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    const char *val_=
tmp =3D NULL;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ch=
ar *val_tmp =3D NULL;</span><br><span> </span><br><span>     ASSERT(name &a=
mp;&amp; strlen(name) &gt; 1);</span><br><span> </span><br><span>@@ -370,11=
 +370,16 @@</span><br><span> </span><br><span>     if (val_tmp)</span><br><=
span>     {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        co=
nst char *str =3D construct_name_value(name_tmp, val_tmp, &amp;gc);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        char *str =3D const=
ruct_name_value(name_tmp, val_tmp, &amp;gc);</span><br><span>         env_s=
et_add(es, str);</span><br><span> #if DEBUG_VERBOSE_SETENV</span><br><span>=
         msg(M_INFO, &quot;SETENV_ES &#39;%s&#39;&quot;, str);</span><br><s=
pan> #endif</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
/* env_set_add() keeps its own copy, which is cleared when the</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+         * variable is deleted=
=2E The value may be a password, so clear the</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+         * temporary copies before gc_free() rele=
ases them=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
    secure_memzero(str, strlen(str));</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+        secure_memzero(val_tmp, strlen(val_tmp));</span><=
br><span>     }</span><br><span>     else</span><br><span>     {</span><br>=
</pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn=
/+/2449?usp=3Demail">change 2449</a>=2E To unsubscribe, or for help writing=
 mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=
=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg=
/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=
=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2449?usp=3Demail"/><meta itemprop=3D"name" content=3D"Vi=
ew Change"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: =
merged </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<=
div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"disp=
lay:none"> Gerrit-Change-Id: Ief6cb27f745adf127847bc1966732b702ba267e3 </di=
v>
<div style=3D"display:none"> Gerrit-Change-Number: 2449 </div>
<div styl=
e=3D"display:none"> Gerrit-PatchSet: 4 </div>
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

</body></html>
--ZY3Q7PUxo3E=--


--===============6057821950184826406==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6057821950184826406==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6057821950184826406==--

