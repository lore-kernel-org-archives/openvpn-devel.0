Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D7E1606A31D
	for <openvpn-devel@archiver.kernel.org>; Tue, 15 Dec 2026 18:39:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=LLyd2kGg;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=f+KAfO3T;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=mPda3/Id;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=VmCYzOhi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=2621FjbszpWoXsC6bADLzBUpsypUmU7oVNyHaXXN/nE=; b=LLyd2kGgn675td+fDs4vidSLXz
	pzQ29mLSMKYnpZYHEjPr7kICwKaYcz3gAZe1yjTFlYLSGHM5EGOW5hD17lJn8rZYdXgkxKhHdTPTT
	B+J/D9AUSUwloOCcdjQ6mGK5c3Erp8W2ZtIMGcXRfVk15Nys4EN6ii02bncOCCc4ID4w=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdXRL-000000006JY-1g7e;
	Tue, 15 Dec 2026 18:39:55 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xdXR6-000000006IE-23XG
 for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 18:39:40 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=MzOIUEGXCLh6oT0yMTlqsVc7xTfUQkfDNwVIJpG0kWY=; b=f+KAfO3TIxocy0p3MHLSSglwwm
 4GM8zYoITQBuLCtsuneYQoEVWMRaoTf6/FTJXMJvHuY2fzVd1YzlWwY9Kaz+XcsclzwgBn0KAfVg9
 XMCGjE2Ab1bMGr4NWB+YUXISY5SOzu7j+SS2U+JMmTxtQWaYp40JXqCZKurZaRN8SDxs=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=MzOIUEGXCLh6oT0yMTlqsVc7xTfUQkfDNwVIJpG0kWY=; b=mPda3/IdqGFkHvTv2kR0EPsw0F
 gitcrugVW3cS3UAzaM28JiYVrqGpM+ecnQZHB99ujegaPT2BnIxQT6KUWqGAh0M2FkQLE6XrL2/i8
 OXK9TVHTpI1fHZ99SWs2y6wBnveh1V+3PqLOC2WPiuXRcqbobaDbw2POiQNtglTjjRk4=;
Received: from mail-wm1-f51.google.com ([209.85.128.51])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xdXR4-000000006z2-2oQ6 for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 18:39:40 +0000
Received: by mail-wm1-f51.google.com with SMTP id
 5b1f17b1804b1-4bc1c8e8e73so7166035e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 15 Dec 2026 10:39:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797359972; x=1797964772; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=MzOIUEGXCLh6oT0yMTlqsVc7xTfUQkfDNwVIJpG0kWY=;
 b=VmCYzOhi8I7IdjzPCNwPAnyz/hN1yRTsRq3PibmMyaL+xFn1GLoo1ZCV1Zm8JaPehG
 rzWC4h2ZHxCoKWJrHqYw3SyMjC3ppV8tKXeQtP1Rk9wUrI+6YL7snfDRxTJ4tsEfTEGQ
 LqmPAczOBWoVQMpIFMGVP6sS7K8owTCQvlxQiFqh5hwLVO5SZN391XkhNRvqGqQnske9
 Qf71sHlhJMAJxp8ylSpHtQgC3ZmD9+okXiqjhYWfprnnrISuY1315N/BdyLDUs/4tHvt
 tj19V4FMpcmvd+HtvWUJFtfgKrUeopuYz+C1zmGS6EJaL6/nxGi2LlYo5ombQ99Cwpxu
 aH1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797359972; x=1797964772;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=MzOIUEGXCLh6oT0yMTlqsVc7xTfUQkfDNwVIJpG0kWY=;
 b=bc0w77el10AreBo6LwF38Oj0LNu9oV4Q8bCq5+ecn8YvyhOtvK5fizbBXXWYHXC3QF
 ZEBJ5NU9Zm7hKYdcHCbRk56L8y7Ak01HCgfFfLFiegumLCyHsX5Zy+emcS6CwcIWEA3W
 /IhwgLbJ6GLagO0BRs9HBDh0yQFtwAShHvbE5GSLnlCPVXcmzSp9EtdK61EFF1zdynOB
 kKt//3LmlffAWSQYx4tbKg4aq4G69PlMrJWMDnc2+nogdLfEymotGFbDmFusjrGjM+Nb
 3PUcA6uADMjTCXh7VR4gUBIyS+kdL7oDo08ydaVWaVmJEPz1IHPK2c20tR3UpOsnluiK
 JYhg==
X-Gm-Message-State: AB4q+uENrQwQkZcnB+rR8f2Opph7xST7AZKxgoB/Z7nrPmfeo7Dni4BE
 qcXpLVlGVfSgkBBrcEJmryxyzGrJdUtvNlerpZOZLY/JmIuJ2TcFvJFpOZKNgThV3qNTjPuxAiu
 NrTGgadPyNk1JF6ViyBAxkgsODg6bKfSkJSL/kcAy/cH4BVi1WqoFJU1eND7ZRBOVJJCp7Bsthb
 X0G+daVg==
X-Gm-Gg: AZFdTZeTA0uUNqNN9Gwr1sOKI0fie+8PKSB26tzL3SnDIsx/97neWnvuEN5Pp0wS6cJ
 J/20YuykbOfLMO5wKN/IUuJb2Le7mhWYXQ7RY0b/gfA+mLLEbEt13luSIB8J3sxTgbn208wA+lc
 qdPkhu4cujEisGu8Q0piJizCfu7VdeCUSFCXDZlH23ylcz0+bUP2jLFJqOtCJ6RRamXP7Tu83Q1
 6iS4MTjSM47ubYov6LCD34CCdsgE4/NpsFmavul94dF9iLoRI8hIGFfoKcvnPhbGXM8hBxJujkI
 pGgnyUhvH5/8MP2R+fLuP8H+0vYEIN8BYTde/YdJ3DB8kOkOKS6gtvQl5q3OwLzVXra1193NSL4
 L/6PtKvV6jsxu4dVMkXmZ7hkNW/qm6VcgfPms3P/HiK/FqJhP3KRlSwsXVNyr22//IjIphri2uN
 MOdBUk4DijXpJqZDSHNNyGUEuFYpXx73CdClsAzlMbWhOyX+ylkXEEmHmp9u/6/Tjmutl/idEUV
 RmuOLgHUvEinnY2hWhiQWAl39gjPNrIxDjNWQv6xxrBdUF1rgYpUrXh/UE3lLjsGWB0RAIdmtCb
 WwsuBnKYOYY5zEAE9w6DGx++wRubCw0rwO3BE5AIOZa30GcmE13/Ijx+sJ5BuCN3yeQtDSfKaMj
 I0Ie49sRCw7YCtOlZbiZW+s9v0e3wEnrqwwdcBk8re5T8M5LVWXk9LosBbo/JVfEYrgT9395ZYC
 +UBKoYwegf/xwaDkKoJiiLOJd5G6jGHhXG1OzGBdE=
X-Received: by 2002:a05:600c:4f0b:b0:4bb:f74e:eafc with SMTP id
 5b1f17b1804b1-4bd92e54b9dmr1757275e9.31.1797359971864; 
 Tue, 15 Dec 2026 10:39:31 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd9286e05esm5090885e9.1.2026.12.15.10.39.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 10:39:31 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 15 Dec 2026 18:39:31 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I3540ad68263f739f8ccbcd919bf2f96215ab35a5
X-Gerrit-Change-Number: 2433
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2433?usp=email>
X-Gerrit-Commit: b8a361eca90dcdfc398f653145163a1ba31afce3
References: <gerrit.1797359970000.I3540ad68263f739f8ccbcd919bf2f96215ab35a5@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MzU5OTcwMDAwLkkzNTQwYWQ2ODI2M2Y3MzlmOGNjYmNkOTE5YmYyZjk2MjE1YWIzNWE1QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <a4cc6132dc26544a2673f49038bf55c12ccd09cb-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xdXR4-000000006z2-2oQ6
Subject: [Openvpn-devel] [S] Change in openvpn[master]: options: warn if
 --hand-window is not larger than --tls-timeout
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
Content-Type: multipart/mixed; boundary="===============4926261137012075623=="
X-Spam-Status: No, score=-14.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4926261137012075623==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="VipdNXq/ytQ="; charset=UTF-8

--VipdNXq/ytQ=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2433?usp=3Demail

to review the following change=2E
=


Change subject: options: warn if --hand-window is not larger than --tls-t=
imeout
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

opti=
ons: warn if --hand-window is not larger than --tls-timeout

With --hand-wi=
ndow not larger than --tls-timeout, the handshake
expires before the first =
control packet is retransmitted, so a
single lost packet fails it=2E

Chang=
e-Id: I3540ad68263f739f8ccbcd919bf2f96215ab35a5
Signed-off-by: Razvan Cojoc=
aru <razvanc@mailbox=2Eorg>
---
M doc/man-sections/tls-options=2Erst
M src/=
openvpn/options=2Ec
2 files changed, 10 insertions(+), 1 deletion(-)



  g=
it pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/33/2433/1

=
diff --git a/doc/man-sections/tls-options=2Erst b/doc/man-sections/tls-opti=
ons=2Erst
index de4d324=2E=2E3aa710c 100644
--- a/doc/man-sections/tls-opti=
ons=2Erst
+++ b/doc/man-sections/tls-options=2Erst
@@ -211,7 +211,8 @@
   s=
econds)=2E If the handshake fails we will attempt to reset our connection
 =
  with our peer and try again=2E Even in the event of handshake failure we
=
   will still use our expiring key for up to ``--tran-window`` seconds to
-=
  maintain continuity of transmission of tunnel data=2E
+  maintain continu=
ity of transmission of tunnel data=2E Should be larger than
+  ``--tls-time=
out``=2E
 
   The ``--hand-window`` parameter also controls the amount of t=
ime that
   the OpenVPN client repeats the pull request until it times out=
=2E
diff --git a/src/openvpn/options=2Ec b/src/openvpn/options=2Ec
index 05=
583c6=2E=2E86d3c38 100644
--- a/src/openvpn/options=2Ec
+++ b/src/openvpn/o=
ptions=2Ec
@@ -2551,6 +2551,14 @@
 
     dns_options_verify(M_FATAL, &o->dn=
s_options);
 
+    if (o->handshake_window <=3D o->tls_timeout)
+    {
+   =
     msg(M_WARN,
+            "WARNING: --hand-window (%d) is not larger th=
an --tls-timeout (%d), "
+            "a lost control packet will fail the =
handshake",
+            o->handshake_window, o->tls_timeout);
+    }
+
   =
  if (dco_enabled(o))
     {
         if (o->enable_c2c)

-- 
To view, visi=
t https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2433?usp=3Demail
To unsubscrib=
e, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/s=
ettings?usp=3Demail

Gerrit-MessageType: newchange
Gerrit-Project: openvpn
=
Gerrit-Branch: master
Gerrit-Change-Id: I3540ad68263f739f8ccbcd919bf2f96215=
ab35a5
Gerrit-Change-Number: 2433
Gerrit-PatchSet: 1
Gerrit-Owner: R=C4=83z=
van Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: Arne Schwabe <arne-op=
envpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esource=
forge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>

--VipdNXq/ytQ=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>R=C4=83zvan Cojocaru would li=
ke Arne Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2433?usp=3Demail">View Change</=
a></p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; whit=
e-space: pre-wrap;">options: warn if --hand-window is not larger than --tls=
-timeout<br><br>With --hand-window not larger than --tls-timeout, the hands=
hake<br>expires before the first control packet is retransmitted, so a<br>s=
ingle lost packet fails it=2E<br><br>Change-Id: I3540ad68263f739f8ccbcd919b=
f2f96215ab35a5<br>Signed-off-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&=
gt;<br>---<br>M doc/man-sections/tls-options=2Erst<br>M src/openvpn/options=
=2Ec<br>2 files changed, 10 insertions(+), 1 deletion(-)<br><br></pre><pre =
class=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pr=
e-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/3=
3/2433/1</pre><pre style=3D"font-family: monospace,monospace; white-space: =
pre-wrap;"><span>diff --git a/doc/man-sections/tls-options=2Erst b/doc/man-=
sections/tls-options=2Erst</span><br><span>index de4d324=2E=2E3aa710c 10064=
4</span><br><span>--- a/doc/man-sections/tls-options=2Erst</span><br><span>=
+++ b/doc/man-sections/tls-options=2Erst</span><br><span>@@ -211,7 +211,8 @=
@</span><br><span>   seconds)=2E If the handshake fails we will attempt to =
reset our connection</span><br><span>   with our peer and try again=2E Even=
 in the event of handshake failure we</span><br><span>   will still use our=
 expiring key for up to ``--tran-window`` seconds to</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-  maintain continuity of transmission of tu=
nnel data=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  maint=
ain continuity of transmission of tunnel data=2E Should be larger than</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+  ``--tls-timeout``=2E</=
span><br><span> </span><br><span>   The ``--hand-window`` parameter also co=
ntrols the amount of time that</span><br><span>   the OpenVPN client repeat=
s the pull request until it times out=2E</span><br><span>diff --git a/src/o=
penvpn/options=2Ec b/src/openvpn/options=2Ec</span><br><span>index 05583c6=
=2E=2E86d3c38 100644</span><br><span>--- a/src/openvpn/options=2Ec</span><b=
r><span>+++ b/src/openvpn/options=2Ec</span><br><span>@@ -2551,6 +2551,14 @=
@</span><br><span> </span><br><span>     dns_options_verify(M_FATAL, &amp;o=
-&gt;dns_options);</span><br><span> </span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    if (o-&gt;handshake_window &lt;=3D o-&gt;tls_timeout)<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+        msg(M_WARN,</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+            &quot;WARNING: --hand-=
window (%d) is not larger than --tls-timeout (%d), &quot;</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+            &quot;a lost control pack=
et will fail the handshake&quot;,</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+            o-&gt;handshake_window, o-&gt;tls_timeout);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+</span><br><span>     if (dco_enabled(o=
))</span><br><span>     {</span><br><span>         if (o-&gt;enable_c2c)</s=
pan><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c=
/openvpn/+/2433?usp=3Demail">change 2433</a>=2E To unsubscribe, or for help=
 writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/sett=
ings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://sche=
ma=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http:=
//schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2E=
openvpn=2Enet/c/openvpn/+/2433?usp=3Demail"/><meta itemprop=3D"name" conten=
t=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Messag=
eType: newchange </div>
<div style=3D"display:none"> Gerrit-Project: openvp=
n </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div sty=
le=3D"display:none"> Gerrit-Change-Id: I3540ad68263f739f8ccbcd919bf2f96215a=
b35a5 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2433 </div>=

<div style=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"displ=
ay:none"> Gerrit-Owner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; =
</div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-=
openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: op=
envpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div sty=
le=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc254=
9=2Eorg&gt; </div>

</body></html>
--VipdNXq/ytQ=--


--===============4926261137012075623==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4926261137012075623==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4926261137012075623==--

