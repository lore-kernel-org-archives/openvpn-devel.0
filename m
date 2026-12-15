Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB621606A31D
	for <openvpn-devel@archiver.kernel.org>; Tue, 15 Dec 2026 19:05:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=gek13tBg;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=JUYLA+iF;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=a1sl6lnR;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=dCKi02Mt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=nXNIjX2jan6WbYBsxF5sFV37PvaXENJmsJuyHuJzJ10=; b=gek13tBg7Sv65C4Oi+PWm/YtHi
	KcQjOYaGdeQpqeI6/RVO6GrcLYl7wiGwSRkulInvt0kcLq6FclwZasF97Ip9BrGnisr2il5z0Wfmq
	6X8keTG/ZgJBqhbVUSweeIKBD7/chiGPDFDLnk4SW+BMwnPBk2pOHppMFWIPsbxbhtL4=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdXq0-0000000046x-35K1;
	Tue, 15 Dec 2026 19:05:24 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xdXpy-0000000046G-3jSE
 for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 19:05:22 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=vZAHQsehMiHibgdpbjIp5nFCLCLL5GQw0sGFuKBtdm4=; b=JUYLA+iFaIiPc8XsuE+ftUB6aE
 tbpXGw33nrJiTfnyF0BVWyMhEdtTI03VSe/hhn5/5JVcKeJV3r5BF/CP9mt0YGa0J2HAiQx7STkJA
 +SatwniVn0NvzglIQ0ndUY6gB9IAXZS/Z6bkQXYbxrxVaJDNVSZoN0jCUo/tae0HMy90=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=vZAHQsehMiHibgdpbjIp5nFCLCLL5GQw0sGFuKBtdm4=; b=a1sl6lnRRdony7DrgZ1Rc7rFwL
 dvbrzJdPuBr4hDfDRS22e5WWqoZfsk+fUIiCTiefMQ1I5dzge9E6/olpdZL7DwbXBs/hIxQOKmrXc
 o4fSeBhl4DAXIZAuBLhYxT2EDwJZkbLUInERR5mXBh2K7Ltc9JcPSWARW/nvt6TV7EBM=;
Received: from mail-wm1-f41.google.com ([209.85.128.41])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xdXpy-000000001NR-1CNX for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 19:05:22 +0000
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4bd88ecdb6cso10351815e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 15 Dec 2026 11:05:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797361516; x=1797966316; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=vZAHQsehMiHibgdpbjIp5nFCLCLL5GQw0sGFuKBtdm4=;
 b=dCKi02Mtga3HD3iuCVERAwgZl0vYVBPdZB86Jd/22SscKHR9ZwL4qjvg7uX227hzfj
 INcnc8mx+CAafduEHiNsNT2bJ8fV+FW+XZUDZ1YmMBbxHHPf473JgtCU5kySDb8Ztba6
 4gMZNliqCaAqnxfTXG76UV8MFtsvCWMlEO7dO3GaebkVBzPc5X3YDdxh03k/8+Iif7DS
 t3thyyoRiKCKwIEmIyDLHUclxk6d7b7yj2KbTLktP8aRbxoZFNNOyL0FVhpoYKbRdMzM
 5h1EkveqiQ0kjkEF6p6Dd1ZZprmr5NRM2k/FdKHTx1ntg8MH6ApbylxZRhNCIgbbFgVV
 sNvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797361516; x=1797966316;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vZAHQsehMiHibgdpbjIp5nFCLCLL5GQw0sGFuKBtdm4=;
 b=fBFoDh7XvraUyPMVnXkWwiupT2ZvCBrT3mKtwh9byOnBL050+Uvk8qQl+100sj3qzA
 h/2ZD2NydYaJqNSyYtDmuKbnsNxFICoEL4CCYQXLrJeMvSlMYfIQRTQZyWsgc93U0jiT
 XC4MMa2Ae6YGH1mjH9Ms4BpTUPRZgEp4IKlrsNV8oqv9MOJVr2Aic1nrn9cpNTq8Cw8P
 RsMwt1XbcsiFA3pKBD5SzBljynBQwwDaZTWo/t78aqbePX9RBdI8QWfSvGOVg6kzKdaD
 /138sBnnGUZbnRPBH8BUdEi9z6C1CpYTQa0IRO//2zFN9476I9nRdQWmgL6zX39K02IV
 r2Bw==
X-Gm-Message-State: AB4q+uGHeI4WCtMPYDgADdPjRlENe0ybDxWzvHSuNw6EHzj+5xI0tCiU
 EapcdyDDAJhmV47DdsMVBrcF/F2RU8t8a7ZZrNXsZ5ssA9mpbk7f7CrsyX5W6CJpmDIzJzr0Ame
 QImsRR877cT1lcqSiAEm5ltQJXn7dECFH0gHyG9A04fIeTgLilDZrDG0qJf6fBsJX525WfJI1AS
 rGW7X4uw==
X-Gm-Gg: AZFdTZdO6qbguF6UlQXK2dF8ifFZZLFs9YeyNxl1nnV21NysYnTBSqY1d+JwdTjwAVM
 LEnhMX16cn5XXyN23vDX8v7UJzODCKpaI7iFGnXpyJBhwwbdcVf/9SL165Au45dBJPLmBq978DP
 uid1YpjRffXeKgH750tsC9dTqQiCkI3+O7pzUnEt+L8s5nDYtT6ynCUv+u54Zoyo2f+pA3QUngr
 57T20EJOYeXMCSbtMAu2IcVYjAvdFmXG96dSyWHHS7z/ua4RkkGQAiGbJolCYMSzxCSSU+DOax4
 VHpO3Wj9gXmUbY6pbHhTVqb3hIFjPXiS0uocN0r8Nhfv/ZAsMu54z5/56kzbEkRLKJBATKA28PL
 GB36hg45IbdoA3iXO7BWCrCptpw0Iv5y38IY0kuHSveQzRKmjAsHzlERiSH0ajdUPZvAi/M9OJL
 EVR2PHt6qiiN9XpJryJrYKei2Cky6t0ddxe6B+TBUgB8SaESXnnAH7ub1eeX3QH5pvKScPJN4TJ
 uVSaR1GwlTJP9+Es2Q2GFnHglmlOXsoszsHE3Jbc/ZUvJdMplDnE+W7oPtp9qjBJSFSoBFBXgcd
 pAVEf9P0yRQCrj6MHL8T0uWMyE/tp7gzzmoF7jDqrlSrwwGiUUFI/r3/ud+UfAMH8sVjtonrihN
 ocDMts6jRnJGsggaxE9YX+4k+5VDph85WQeB5tILCAAAyXO4vo1h8mC5xZ10+pnAHSQWXKKFalh
 BCs+vzwpqT2esSHfVQBsMHfxszDpb6y8fdIlF6xa6gKjtiw8/aZgzWYD3aLYI=
X-Received: by 2002:a05:600c:34d2:b0:4a4:4d57:8487 with SMTP id
 5b1f17b1804b1-4bd92d046d6mr3098825e9.5.1797361515456; 
 Tue, 15 Dec 2026 11:05:15 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea58396485sm381572f8f.8.2026.12.15.11.05.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 11:05:15 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 15 Dec 2026 19:05:14 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Id3ad7f6ca907cbeba30e9f37236f75952c179b2d
X-Gerrit-Change-Number: 2436
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2436?usp=email>
X-Gerrit-Commit: f0162c7570de0294382afc71666f900c74284acf
References: <gerrit.1797361513000.Id3ad7f6ca907cbeba30e9f37236f75952c179b2d@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MzYxNTEzMDAwLklkM2FkN2Y2Y2E5MDdjYmViYTMwZTlmMzcyMzZmNzU5NTJjMTc5YjJkQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <b365027f06b19720a8d15d8d536c72780db2a038-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xdXpy-000000001NR-1CNX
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
From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= via Openvpn-devel
 <openvpn-devel@lists.sourceforge.net>
Reply-To: razvanc@mailbox.org, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============0222832023323445149=="
X-Spam-Status: No, score=-14.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0222832023323445149==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="qPgokIrMyuE="; charset=UTF-8

--qPgokIrMyuE=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2436?usp=3Demail

to review the following change=2E
=


Change subject: ssl_verify: don't leave the password in the env on early =
plugin return
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=


ssl_verify: don't leave the password in the env on early plugin return

v=
erify_user_pass_plugin() put the password in the session's env set and
then=
 returned early if the auth control files could not be created,
without del=
eting it again=2E Set it only once the plugin is about to be
called=2E

Bro=
ken since 3e0fd2b0 ("Don't throw fatal errors from create_temp_file()")=2E
=

Change-Id: Id3ad7f6ca907cbeba30e9f37236f75952c179b2d
Signed-off-by: Razvan=
 Cojocaru <razvanc@mailbox=2Eorg>
---
M src/openvpn/ssl_verify=2Ec
1 file c=
hanged, 3 insertions(+), 3 deletions(-)



  git pull ssh://gerrit=2Eopenvp=
n=2Enet:29418/openvpn refs/changes/36/2436/1

diff --git a/src/openvpn/ssl_=
verify=2Ec b/src/openvpn/ssl_verify=2Ec
index 2f81968=2E=2E6d3da45 100644
-=
-- a/src/openvpn/ssl_verify=2Ec
+++ b/src/openvpn/ssl_verify=2Ec
@@ -1475,9=
 +1475,6 @@
     int retval =3D OPENVPN_PLUGIN_FUNC_ERROR;
     struct key_=
state *ks =3D &session->key[KS_PRIMARY]; /* primary key */
 
-    /* set pa=
ssword in private env space */
-    setenv_str(session->opt->es, "password"=
, up->password);
-
     /* generate filename for deferred auth control file=
 */
     if (!key_state_gen_auth_control_files(&ks->plugin_auth, session->o=
pt))
     {
@@ -1488,6 +1485,9 @@
         return retval;
     }
 
+    /* =
set password in private env space */
+    setenv_str(session->opt->es, "pas=
sword", up->password);
+
     /* call command */
     retval =3D plugin_cal=
l(session->opt->plugins, OPENVPN_PLUGIN_AUTH_USER_PASS_VERIFY, NULL, NULL,
=
                          session->opt->es);

-- 
To view, visit https://ge=
rrit=2Eopenvpn=2Enet/c/openvpn/+/2436?usp=3Demail
To unsubscribe, or for he=
lp writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=
=3Demail

Gerrit-MessageType: newchange
Gerrit-Project: openvpn
Gerrit-Bran=
ch: master
Gerrit-Change-Id: Id3ad7f6ca907cbeba30e9f37236f75952c179b2d
Gerr=
it-Change-Number: 2436
Gerrit-PatchSet: 1
Gerrit-Owner: R=C4=83zvan Cojocar=
u <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc25=
49=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet=
>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>

--qPgokIrMyuE=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>R=C4=83zvan Cojocaru would li=
ke Arne Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2436?usp=3Demail">View Change</=
a></p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; whit=
e-space: pre-wrap;">ssl_verify: don&#39;t leave the password in the env on =
early plugin return<br><br>verify_user_pass_plugin() put the password in th=
e session&#39;s env set and<br>then returned early if the auth control file=
s could not be created,<br>without deleting it again=2E Set it only once th=
e plugin is about to be<br>called=2E<br><br>Broken since 3e0fd2b0 (&quot;Do=
n&#39;t throw fatal errors from create_temp_file()&quot;)=2E<br><br>Change-=
Id: Id3ad7f6ca907cbeba30e9f37236f75952c179b2d<br>Signed-off-by: Razvan Cojo=
caru &lt;razvanc@mailbox=2Eorg&gt;<br>---<br>M src/openvpn/ssl_verify=2Ec<b=
r>1 file changed, 3 insertions(+), 3 deletions(-)<br><br></pre><pre class=
=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-wra=
p;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/36/243=
6/1</pre><pre style=3D"font-family: monospace,monospace; white-space: pre-w=
rap;"><span>diff --git a/src/openvpn/ssl_verify=2Ec b/src/openvpn/ssl_verif=
y=2Ec</span><br><span>index 2f81968=2E=2E6d3da45 100644</span><br><span>---=
 a/src/openvpn/ssl_verify=2Ec</span><br><span>+++ b/src/openvpn/ssl_verify=
=2Ec</span><br><span>@@ -1475,9 +1475,6 @@</span><br><span>     int retval =
=3D OPENVPN_PLUGIN_FUNC_ERROR;</span><br><span>     struct key_state *ks =
=3D &amp;session-&gt;key[KS_PRIMARY]; /* primary key */</span><br><span> </=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-    /* set password in =
private env space */</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
   setenv_str(session-&gt;opt-&gt;es, &quot;password&quot;, up-&gt;password=
);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span>  =
   /* generate filename for deferred auth control file */</span><br><span> =
    if (!key_state_gen_auth_control_files(&amp;ks-&gt;plugin_auth, session-=
&gt;opt))</span><br><span>     {</span><br><span>@@ -1488,6 +1485,9 @@</spa=
n><br><span>         return retval;</span><br><span>     }</span><br><span>=
 </span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* set passwor=
d in private env space */</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    setenv_str(session-&gt;opt-&gt;es, &quot;password&quot;, up-&gt;p=
assword);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br=
><span>     /* call command */</span><br><span>     retval =3D plugin_call(=
session-&gt;opt-&gt;plugins, OPENVPN_PLUGIN_AUTH_USER_PASS_VERIFY, NULL, NU=
LL,</span><br><span>                          session-&gt;opt-&gt;es);</spa=
n><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/o=
penvpn/+/2436?usp=3Demail">change 2436</a>=2E To unsubscribe, or for help w=
riting mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settin=
gs?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=
=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://=
schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/2436?usp=3Demail"/><meta itemprop=3D"name" content=
=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Message=
Type: newchange </div>
<div style=3D"display:none"> Gerrit-Project: openvpn=
 </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div styl=
e=3D"display:none"> Gerrit-Change-Id: Id3ad7f6ca907cbeba30e9f37236f75952c17=
9b2d </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2436 </div>
=
<div style=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"displa=
y:none"> Gerrit-Owner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; <=
/div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-o=
penvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: ope=
nvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div styl=
e=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>

</body></html>
--qPgokIrMyuE=--


--===============0222832023323445149==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0222832023323445149==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0222832023323445149==--

