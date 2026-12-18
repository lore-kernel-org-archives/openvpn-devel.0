Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D572606A69B
	for <openvpn-devel@archiver.kernel.org>; Fri, 18 Dec 2026 13:01:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ZPMOQ4Mv;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=FU4Weq42;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=gvPMaSvN;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=dQ2ZQGip
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IgSW1Cq47yul5FTDteMPHaQ7hpivlSmPgu3icuJKr20=; b=ZPMOQ4MvgTbBU+DfrrKX8yyHgS
	D/bCsx+JVGypfNxKVScs5l4HAFtNzqK3vf7pRPQ6yX4ZYNXI3c8kVGjFYGmzRHCyM50u8Aff+N401
	7+EFJhvz5kQY332bm5WpcmweYHXHvY4D4jknRJwFZF8VfqAcsIeKFFzZ12WhrrA4eG6o=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xeXag-000000005hE-2N2w;
	Fri, 18 Dec 2026 13:01:42 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xeXae-000000005h2-3BKg
 for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 13:01:40 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=30I0d3TK9MT5nPb9Knp9oXHKEbznmPRkzJ501bRtzT4=; b=FU4Weq4261j850E6jNN4BovfPl
 QsSHFOyRu6G2LuulIU0OK8EoIqsUZdrBjC6fdFAOse7WcJ4zklSRH+RfJYiMOr/rggUzaYqIdHliu
 D9FoTMP/DPb7YcKA8ngTu0kbjrxmGrYHiEbSQED90vH9VMDWmEUdZ0ukCC41bLAhsd2E=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=30I0d3TK9MT5nPb9Knp9oXHKEbznmPRkzJ501bRtzT4=; b=gvPMaSvN2+UgnWkn0f10dM7UEp
 AcALe/BfRmkAM7Xbls74S71ALKahS1d4PVIlCPAvpChXf82EcEsboWXrjXuHQN5Gv0vzDt6OBg3+X
 J0Rh6enbGY9LeVd8UP9t/zSIIQWT79K3LvjwDX8a4a4jZHDVDYrc1al5uWsQRi/wIFQM=;
Received: from mail-wm1-f46.google.com ([209.85.128.46])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xeXaP-0000000064C-1Hx2 for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 13:01:28 +0000
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4bd8c5f3c53so13722785e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 18 Dec 2026 05:01:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797598878; x=1798203678; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=30I0d3TK9MT5nPb9Knp9oXHKEbznmPRkzJ501bRtzT4=;
 b=dQ2ZQGipmLw0ldFawYZAxUE1NwXshC6pDiftpqLGxt3raYYYodUrsKrL6V6FLZMGx0
 xQB67X3LOyz78tpKjtK0JXKFfcnmX7I8dpqLrkSLC7qUjPLkiM7UNmAIJp/JQxLezbCG
 JvqXip3LuksEKGIAaAynENtUe5b5FPr5RHU/fvZQITrafEL0XKig4sMxzm/0uoqcT33O
 rSqOzzfdtwGA3G6SpHWhNuLaUmm9tROBzeHsSPgDmgQs13qN/9yXw9VzPZ3a0oFmFvGC
 NdKIN5hZ5Ck47BNsAamyBMmmWzq2leUTur3vq+oc2xdJX/R70NUMlDWeKcKJ1DqpO8Ih
 LrGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797598878; x=1798203678;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=30I0d3TK9MT5nPb9Knp9oXHKEbznmPRkzJ501bRtzT4=;
 b=ezDBIOe1A+pnAExoSSaUWrbAKv9ksNfMI2CdZddMzAdBKSP2fCtyFpMqSeS9O6xbaz
 3TMmHyoNYG0YIBULogskM3HY2LMM8N67sEJz19Qul7RaU0crd9VG3G9giOujimhmdGiD
 dH+SNfIGB6SZAjHSSUG4KXQ0/UMU8gFdMF+DMvqWhbVrWoi2Eo0EvqYt/caHarTa9+5J
 NdrdYHVPgUlMunMMbDRD4kFgmv8wqgfE8gbsE+B3IEzNA4dCH0s0YP/qOuKgfwrfg3tp
 NIBv1oKUd0QRgZRqS0ewDGl6PgIr+7o94SSL+YwvwMps5aq5QUNkl3t3OMx99Ct1eI1/
 bO8g==
X-Forwarded-Encrypted: i=1;
 AL+hErG5i+fPYFRcZpNPoRxFs29CoMigHgpr5K+PYtmiAV1ZKhbiCQfb22P/pZnmoyf5/MlngfKE8pW3v/HzQWSS@lists.sourceforge.net
X-Gm-Message-State: AB4q+uG8BRy/nQ+dmVIE7S3tpJn3ZcSLNggFrrxmoeuBa1KxM7gcdcKM
 qWRXE7i4/98Q0db4weR/dWEzJgfgqUknG+nnUtFT+iURskBh+gUG4pYiGb248f0IoUs10dPR2/Z
 uQJzmIreomYlL4yia62eE1OGfCJ/SLDwz0UWrrgVTU8xBHg0eoqMgJK7Av6uB4nbEHP8Z
X-Gm-Gg: AZFdTZdb92kdq2kEmABdAP/4nMUcu/g7OYdJETNCV6EXu/jif31ic73R9MUHcGx5YyH
 pctdqH1/Qa/9zF4aRM/MpSA6VF6MIZJIbu4T6I7f70Y/fj9GDjJLkmvedjQyKdz7Z6RU3Z4KKxK
 Xh7mF9fXeiDRS2dZIw1e0BHCwPb466hzuRuZ8Dff/Oh12/TBDsQND7+hNbcD8v3+K9E2AJmhqFJ
 j4w4ZgsDycqQY+yOGS1sWPunjf5s+FAXjbaOAuafduS6rIYFYnk7lARMEp1BXeIuPvc5I9YkqrY
 tLXJX5SY+cw57G5QTgufp9/sejKR5dOZU88EM4HTdeRhGNlZKzFXir9X+X7JQDbAwwaO9keCCip
 1lkRqDd9sb4RHQ7kJOQ7QSj0sEjfamAPwIOLnyNL/2Av8Ly52VmYKrU2v//kQn42tFbtHHbAY/R
 4IOtuyXRwvpr9cwzuvrHplbTjkmPJn3ygcgJWXnDci05cNMDbZm8UqMBorEzzrb46v6ECA8nOJW
 cqlUjJPM/PczdmTwMMGj7Bi9aAF7gqLsqg2QzNpjVMmb75KVvX4lwxsHdatcrfz0hkzvpHOMFTg
 tA7QYR96iSTPXoSLeest7nDNL9chxBYwJ8pZwjsd3cxJrurGoTrpQJPAM6pJ2WB2jb6dP03HALt
 iJJ1mq4MqHLm3A7ds1zU6cqKmctAausP4tpyCakP4xIR/iKeMhET66/FCbC/AMcGy+GMfbntGap
 BYwF7Nhp8vRii8ZK2As1BWJPJCwjY2EEKeA9MMZA==
X-Received: by 2002:a05:600c:37c9:b0:4bc:3a74:5cda with SMTP id
 5b1f17b1804b1-4bd9e0b0e15mr82735825e9.10.1797598847966; 
 Fri, 18 Dec 2026 05:00:47 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda3635415sm29272705e9.0.2026.12.18.05.00.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 05:00:46 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 18 Dec 2026 13:00:46 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Id3ad7f6ca907cbeba30e9f37236f75952c179b2d
X-Gerrit-Change-Number: 2436
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2436?usp=email>
X-Gerrit-Commit: c53999410d9d29c009e60e3d4ca1fb85cb92041b
In-Reply-To: <gerrit.1797361513000.Id3ad7f6ca907cbeba30e9f37236f75952c179b2d@gerrit.openvpn.net>
References: <gerrit.1797361513000.Id3ad7f6ca907cbeba30e9f37236f75952c179b2d@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MzYxNTEzMDAwLklkM2FkN2Y2Y2E5MDdjYmViYTMwZTlmMzcyMzZmNzU5NTJjMTc5YjJkQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <5cc1ff2b1130b3c7975cb863bd6152461b6e2088-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xeXaP-0000000064C-1Hx2
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: ssl_verify: don't
 leave the password in the env on early plugin return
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
 openvpn-devel@lists.sourceforge.net, max@max-fillinger.net
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>, Max Fillinger <max@max-fillinger.net>
Content-Type: multipart/mixed; boundary="===============6675847693427260169=="
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6675847693427260169==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="7VCiQmsEhwY="; charset=UTF-8

--7VCiQmsEhwY=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2436?usp=3Demail )

Change subject: ssl_verify: don't leave the=
 password in the env on early plugin return
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

ssl_verify: don't leave the password in the=
 env on early plugin return

verify_user_pass_plugin() put the password in =
the session's env set and
then returned early if the auth control files cou=
ld not be created,
without deleting it again=2E Set it only once the plugin=
 is about to be
called=2E

Broken since 3e0fd2b0 ("Don't throw fatal errors=
 from create_temp_file()")=2E

Change-Id: Id3ad7f6ca907cbeba30e9f37236f7595=
2c179b2d
Signed-off-by: Razvan Cojocaru <razvanc@mailbox=2Eorg>
Acked-by: M=
ax Fillinger <max@max-fillinger=2Enet>
Gerrit URL: https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2436
Message-Id: <20261216070026=2E12722-1-gert@greenie=
=2Emuc=2Ede>
URL: https://www=2Email-archive=2Ecom/openvpn-devel@lists=2Eso=
urceforge=2Enet/msg42741=2Ehtml
Signed-off-by: Gert Doering <gert@greenie=
=2Emuc=2Ede>
---
M src/openvpn/ssl_verify=2Ec
1 file changed, 3 insertions(=
+), 3 deletions(-)




diff --git a/src/openvpn/ssl_verify=2Ec b/src/openvp=
n/ssl_verify=2Ec
index 604d5e7=2E=2E67f384c 100644
--- a/src/openvpn/ssl_ve=
rify=2Ec
+++ b/src/openvpn/ssl_verify=2Ec
@@ -1464,9 +1464,6 @@
     int re=
tval =3D OPENVPN_PLUGIN_FUNC_ERROR;
     struct key_state *ks =3D &session-=
>key[KS_PRIMARY]; /* primary key */
 
-    /* set password in private env s=
pace */
-    setenv_str(session->opt->es, "password", up->password);
-
    =
 /* generate filename for deferred auth control file */
     if (!key_state=
_gen_auth_control_files(&ks->plugin_auth, session->opt))
     {
@@ -1477,6 =
+1474,9 @@
         return retval;
     }
 
+    /* set password in private=
 env space */
+    setenv_str(session->opt->es, "password", up->password);
=
+
     /* call command */
     retval =3D plugin_call(session->opt->plugins=
, OPENVPN_PLUGIN_AUTH_USER_PASS_VERIFY, NULL, NULL,
                       =
   session->opt->es);

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/2436?usp=3Demail
To unsubscribe, or for help writing mail filters=
, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-Message=
Type: merged
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id=
: Id3ad7f6ca907cbeba30e9f37236f75952c179b2d
Gerrit-Change-Number: 2436
Gerr=
it-PatchSet: 2
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
G=
errit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: =
Max Fillinger <max@max-fillinger=2Enet>
Gerrit-CC: openvpn-devel <openvpn-d=
evel@lists=2Esourceforge=2Enet>

--7VCiQmsEhwY=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2436?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">ssl_verify: don&#39;t leave the pa=
ssword in the env on early plugin return<br><br>verify_user_pass_plugin() p=
ut the password in the session&#39;s env set and<br>then returned early if =
the auth control files could not be created,<br>without deleting it again=
=2E Set it only once the plugin is about to be<br>called=2E<br><br>Broken s=
ince 3e0fd2b0 (&quot;Don&#39;t throw fatal errors from create_temp_file()&q=
uot;)=2E<br><br>Change-Id: Id3ad7f6ca907cbeba30e9f37236f75952c179b2d<br>Sig=
ned-off-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>Acked-by: Max =
Fillinger &lt;max@max-fillinger=2Enet&gt;<br>Gerrit URL: https://gerrit=2Eo=
penvpn=2Enet/c/openvpn/+/2436<br>Message-Id: &lt;20261216070026=2E12722-1-g=
ert@greenie=2Emuc=2Ede&gt;<br>URL: https://www=2Email-archive=2Ecom/openvpn=
-devel@lists=2Esourceforge=2Enet/msg42741=2Ehtml<br>Signed-off-by: Gert Doe=
ring &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M src/openvpn/ssl_verify=2Ec=
<br>1 file changed, 3 insertions(+), 3 deletions(-)<br><br></pre>
<pre styl=
e=3D"font-family: monospace,monospace; white-space: pre-wrap;"><span>diff -=
-git a/src/openvpn/ssl_verify=2Ec b/src/openvpn/ssl_verify=2Ec</span><br><s=
pan>index 604d5e7=2E=2E67f384c 100644</span><br><span>--- a/src/openvpn/ssl=
_verify=2Ec</span><br><span>+++ b/src/openvpn/ssl_verify=2Ec</span><br><spa=
n>@@ -1464,9 +1464,6 @@</span><br><span>     int retval =3D OPENVPN_PLUGIN_=
FUNC_ERROR;</span><br><span>     struct key_state *ks =3D &amp;session-&gt;=
key[KS_PRIMARY]; /* primary key */</span><br><span> </span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    /* set password in private env space */=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    setenv_str(sessio=
n-&gt;opt-&gt;es, &quot;password&quot;, up-&gt;password);</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-</span><br><span>     /* generate filen=
ame for deferred auth control file */</span><br><span>     if (!key_state_g=
en_auth_control_files(&amp;ks-&gt;plugin_auth, session-&gt;opt))</span><br>=
<span>     {</span><br><span>@@ -1477,6 +1474,9 @@</span><br><span>        =
 return retval;</span><br><span>     }</span><br><span> </span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    /* set password in private env spa=
ce */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    setenv_str=
(session-&gt;opt-&gt;es, &quot;password&quot;, up-&gt;password);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span>     /* call =
command */</span><br><span>     retval =3D plugin_call(session-&gt;opt-&gt;=
plugins, OPENVPN_PLUGIN_AUTH_USER_PASS_VERIFY, NULL, NULL,</span><br><span>=
                          session-&gt;opt-&gt;es);</span><br></pre><p>To vi=
ew, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2436?usp=3D=
email">change 2436</a>=2E To unsubscribe, or for help writing mail filters,=
 visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">sett=
ings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"=
><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAct=
ion"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvp=
n/+/2436?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></d=
iv></div>

<div style=3D"display:none"> Gerrit-MessageType: merged </div>
<=
div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"di=
splay:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerr=
it-Change-Id: Id3ad7f6ca907cbeba30e9f37236f75952c179b2d </div>
<div style=
=3D"display:none"> Gerrit-Change-Number: 2436 </div>
<div style=3D"display:=
none"> Gerrit-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-Owner:=
 R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"di=
splay:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&g=
t; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Max Fillinger &lt;m=
ax@max-fillinger=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-CC: o=
penvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>

</body=
></html>
--7VCiQmsEhwY=--


--===============6675847693427260169==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6675847693427260169==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6675847693427260169==--

