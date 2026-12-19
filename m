Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A470606A32F
	for <openvpn-devel@archiver.kernel.org>; Sat, 19 Dec 2026 21:17:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=QhNmS/tf;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Jc3ugSq5;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=EqXGASFg;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=ZaBV7VCi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4iCQyyKVTSbqlTn73pDHdt08aa576y4xSJi2eKwfZk0=; b=QhNmS/tfReOEp300LnJ0Qch2/Z
	qVbIdf2oLK9zVToPN1WHN3+dAHM3YMoFbWLQBaG7apRBLL+upP0+9s4mZe7cXxxXgQVYh2MUiWfGZ
	A6hsyMv9JdXPcvdJ8vUlGTCH8sVrVHdq7Xi2XljPMAq9Xad9tl9suU6ScGf0t+kAxefM=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xf1nY-000000004VR-3LiL;
	Sat, 19 Dec 2026 21:17:00 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xf1nW-000000004VL-3Y6d
 for openvpn-devel@lists.sourceforge.net;
 Sat, 19 Dec 2026 21:16:58 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=J85jOpWBTokfuCfUwF094+feKHvah4LmgFPWlaZyoXk=; b=Jc3ugSq5XVQHmzyQRyFnkqDQ8p
 DEUuxndgNKuKXeMwI3EwU4bCYH8MD3GloAQEFiJUIliVrwqugEMghpA+57qb2Fh75Ujhgnu/8Pu78
 l1a+4PsV4mWb11Zpyu7OMKKyMdqpFVvR97NiWmxLTxIJkcAs9NgWWIEdazPodn99wBRc=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=J85jOpWBTokfuCfUwF094+feKHvah4LmgFPWlaZyoXk=; b=EqXGASFgw5ppRlIfjm+3yCQ5kn
 KKZsRpb1CIOnzHx2w6ZO3xSV3zyI9cAZlcjHvcNrqvFsv50zGrlLB6fVjr41Kk5RREQv/iaZDhOuE
 g4OBP3kF786kZ+adzNND6NZrFS8d3QIE/1+qsiyynJNSwzeSBYCLoo+CCkKARck9NZBE=;
Received: from mail-wr1-f48.google.com ([209.85.221.48])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xf1nW-00000000367-09Nz for openvpn-devel@lists.sourceforge.net;
 Sat, 19 Dec 2026 21:16:58 +0000
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-4ec860521d9so2468128f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Sat, 19 Dec 2026 13:16:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797715011; x=1798319811; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=J85jOpWBTokfuCfUwF094+feKHvah4LmgFPWlaZyoXk=;
 b=ZaBV7VCi0gWSjtusOByMGbcAM7U2LJyXePp/tWM/BXMZz8TQ1VYBe9UbT/MD74UOah
 ojhLJLT8Nh0WYK6hg3IIm0kwvKF/fbArY9VqaWKWNnfN++E6p8JGryLVZM1rPjoeLDN5
 waiENXB3RD7x3ob2tqe/gCHdoPWRGi5KyaCyVJV9VK/Kg6TX6VBsMB0CH/yByQgQ3Jqw
 mS90VG8uaWeVETE7pakPHUZ7WQve/KXAFbogjl9Ze76PsxwConbMKZnAGldc50Y4SgAs
 98MI2/uVb6YERJVBMT5lbKkLMk6IdIBGSfe5mkWTbeZGoBMoa3OXrESF2CLR8A+W4oQ4
 tlsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797715011; x=1798319811;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=J85jOpWBTokfuCfUwF094+feKHvah4LmgFPWlaZyoXk=;
 b=DeVyDLOTEwV3jZwpUiBHkb1GKzQNFm+Ucgmjyi7mdsMHiEcRE0enfMIPY/TXdFPP1q
 sV7ReYPb36V8/+vhJvsnqbV2zgS1xo9YrWqy+7ipF/8myccJp2UawUhw8ynzvT1QFCFJ
 Da+76TdrTvwFEKMNoJ5d6mTJb3B7NXh9jOMnAohYmiUhqy5h8dR6RTsVAM4GUyDVNLWw
 9l4ESR7nGNr7n3+Iw4IcedoEtk50Ksh3j6TemnXZdaohN1B4vvVc970n7RTwX1S12L9a
 rzETuExOP2Xmz47xsLOjelr2drzUaPxH6XIwZqFj7lHOoQdEWNLLqnpzaSJa4+lvTgqc
 ExzA==
X-Forwarded-Encrypted: i=1;
 AL+hErGMHLXAyxcn7l3iz9yn6OX+edskH3mpAw0nfHn0I6zkn0jTWVHFtRfrYfxMiLq/MoyBroARGV9rLV8DP90p@lists.sourceforge.net
X-Gm-Message-State: AB4q+uHEst0oYt3to6/mM9H8nwkgGYdcAYn7kgwQhscxHw3G21iwymzN
 G51NCxIoWnyLF/mgsPBPAuaBBxtGUoaLNvFxJLaJ+YRr34i82hDbLiv6kUIedSq/QKvb9kqaijZ
 kJbKnFoaykxnSYVXCxELuHUSfgV+fxxVCwvBuyorG+7ANvo7W/uQ5c5CSQhAo1pfAMrD3
X-Gm-Gg: AZFdTZdyeTw2yzJsXKv2bIbGzaN5CqT2Jnjm++J3JEUY1lsDreRLEwBlEP+Rn8vaegn
 4xvRPbP5BVSCHCRTMgNsAXGrQSEJEDUZfpj1WpayRRrRBBceDInHaY+uHiXptDaiXZOlPk2hxYo
 g35p7xypBpDOyqEkQ5LngVO821RMRcfy6m0yEWUoT/xfQ215C3bNr/Kkozpj61gVOsvc4nkAPxl
 X+VfcldWbhWO2VZiC8X2IVauzbyVrru9GXcdurYHR1BPQJaUaimYbltczETGEoZalXXNQNxa8v4
 d8Or2hWVwpG/GztzEpJP5ViUSlAKi0Ol/c45aCD5vgYu+dN6QHFrI5ibE0HE5lQore606Lvttyx
 U8QV4iPNPnW/UYeNzdPjSSaQjChbCgqirVHbHWbYlV7hzauR2wROGKbkU+wxg1mf8gFe633tnK2
 M6OrDHVe0DMa8hVG4zDUE/mdoRiyPT3qW6oZMXjarVfDB2fJxTk+8o4QlvoVO8Yirz6dxTZPzTW
 OalQ5gcJ8BLKc/PhGIdz0sb0JS0HXf7wGrUBwMWJzpHPF14xcULi1ElGKye/A6oItEgVVbUKWMW
 EnQHCeBIKZkikLL/3sFL3HTVxcO0bKE1stPKZm2RzXFmneW4g6Zb45FB5dXtRjrHXKnPYUjpsb1
 GE7Q5KVnvwoZkK1C+EuygXnKF7BTFaOB3meKmx8FKFEIBp74KQsQEBQX0dQaPLod6dJSXZwxA7m
 +DaI2tf2LlXnr0BZ7XWew1tdHUAofK+nKAhslNBA==
X-Received: by 2002:adf:fec5:0:b0:4a6:4ac6:d950 with SMTP id
 ffacd0b85a97d-4eee1ec213amr3981793f8f.39.1797715011332; 
 Sat, 19 Dec 2026 13:16:51 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef09175d3asm6082976f8f.40.2026.12.19.13.16.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 13:16:51 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sat, 19 Dec 2026 21:16:50 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: I3540ad68263f739f8ccbcd919bf2f96215ab35a5
X-Gerrit-Change-Number: 2433
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2433?usp=email>
X-Gerrit-Commit: 4b8263ea800db7d09953aadc2b84792d2d1d7593
In-Reply-To: <gerrit.1797359970000.I3540ad68263f739f8ccbcd919bf2f96215ab35a5@gerrit.openvpn.net>
References: <gerrit.1797359970000.I3540ad68263f739f8ccbcd919bf2f96215ab35a5@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MzU5OTcwMDAwLkkzNTQwYWQ2ODI2M2Y3MzlmOGNjYmNkOTE5YmYyZjk2MjE1YWIzNWE1QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <6c340425d93d901e1c3357fff3e687e993161313-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xf1nW-00000000367-09Nz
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
From: "Gert Doering \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============2785764621756256269=="
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2785764621756256269==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="L5nHrdmglaQ="; charset=UTF-8

--L5nHrdmglaQ=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2433?usp=3Demail )

Change subject: options: warn if --hand-win=
dow is not larger than --tls-timeout
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E

options: warn if --hand-window is not larger than=
 --tls-timeout

With --hand-window not larger than --tls-timeout, the hands=
hake
expires before the first control packet is retransmitted, so a
single =
lost packet fails it=2E

Change-Id: I3540ad68263f739f8ccbcd919bf2f96215ab35=
a5
Signed-off-by: Razvan Cojocaru <razvanc@mailbox=2Eorg>
Acked-by: Arne Sc=
hwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit URL: https://gerrit=2Eopenvpn=2En=
et/c/openvpn/+/2433
Message-Id: <20261219125729=2E6273-1-gert@greenie=2Emuc=
=2Ede>
URL: https://www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourcefo=
rge=2Enet/msg42805=2Ehtml
Signed-off-by: Gert Doering <gert@greenie=2Emuc=
=2Ede>
---
M doc/man-sections/tls-options=2Erst
M src/openvpn/options=2Ec
2=
 files changed, 10 insertions(+), 1 deletion(-)




diff --git a/doc/man-se=
ctions/tls-options=2Erst b/doc/man-sections/tls-options=2Erst
index de4d324=
=2E=2E3aa710c 100644
--- a/doc/man-sections/tls-options=2Erst
+++ b/doc/man=
-sections/tls-options=2Erst
@@ -211,7 +211,8 @@
   seconds)=2E If the hands=
hake fails we will attempt to reset our connection
   with our peer and try=
 again=2E Even in the event of handshake failure we
   will still use our e=
xpiring key for up to ``--tran-window`` seconds to
-  maintain continuity o=
f transmission of tunnel data=2E
+  maintain continuity of transmission of =
tunnel data=2E Should be larger than
+  ``--tls-timeout``=2E
 
   The ``--h=
and-window`` parameter also controls the amount of time that
   the OpenVPN=
 client repeats the pull request until it times out=2E
diff --git a/src/ope=
nvpn/options=2Ec b/src/openvpn/options=2Ec
index 8d0169d=2E=2E68d8062 10064=
4
--- a/src/openvpn/options=2Ec
+++ b/src/openvpn/options=2Ec
@@ -2551,6 +2=
551,14 @@
 
     dns_options_verify(M_FATAL, &o->dns_options);
 
+    if (o=
->handshake_window <=3D o->tls_timeout)
+    {
+        msg(M_WARN,
+      =
      "WARNING: --hand-window (%d) is not larger than --tls-timeout (%d), "=

+            "a single lost control packet will cause the handshake to fai=
l",
+            o->handshake_window, o->tls_timeout);
+    }
+
     if (dc=
o_enabled(o))
     {
         if (o->enable_c2c)

-- 
To view, visit https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/2433?usp=3Demail
To unsubscribe, or fo=
r help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?=
usp=3Demail

Gerrit-MessageType: merged
Gerrit-Project: openvpn
Gerrit-Bran=
ch: master
Gerrit-Change-Id: I3540ad68263f739f8ccbcd919bf2f96215ab35a5
Gerr=
it-Change-Number: 2433
Gerrit-PatchSet: 3
Gerrit-Owner: R=C4=83zvan Cojocar=
u <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc25=
49=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet=
>

--L5nHrdmglaQ=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2433?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">options: warn if --hand-window is =
not larger than --tls-timeout<br><br>With --hand-window not larger than --t=
ls-timeout, the handshake<br>expires before the first control packet is ret=
ransmitted, so a<br>single lost packet fails it=2E<br><br>Change-Id: I3540a=
d68263f739f8ccbcd919bf2f96215ab35a5<br>Signed-off-by: Razvan Cojocaru &lt;r=
azvanc@mailbox=2Eorg&gt;<br>Acked-by: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2433<b=
r>Message-Id: &lt;20261219125729=2E6273-1-gert@greenie=2Emuc=2Ede&gt;<br>UR=
L: https://www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet=
/msg42805=2Ehtml<br>Signed-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede=
&gt;<br>---<br>M doc/man-sections/tls-options=2Erst<br>M src/openvpn/option=
s=2Ec<br>2 files changed, 10 insertions(+), 1 deletion(-)<br><br></pre>
<pr=
e style=3D"font-family: monospace,monospace; white-space: pre-wrap;"><span>=
diff --git a/doc/man-sections/tls-options=2Erst b/doc/man-sections/tls-opti=
ons=2Erst</span><br><span>index de4d324=2E=2E3aa710c 100644</span><br><span=
>--- a/doc/man-sections/tls-options=2Erst</span><br><span>+++ b/doc/man-sec=
tions/tls-options=2Erst</span><br><span>@@ -211,7 +211,8 @@</span><br><span=
>   seconds)=2E If the handshake fails we will attempt to reset our connect=
ion</span><br><span>   with our peer and try again=2E Even in the event of =
handshake failure we</span><br><span>   will still use our expiring key for=
 up to ``--tran-window`` seconds to</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-  maintain continuity of transmission of tunnel data=2E</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+  maintain continuity of =
transmission of tunnel data=2E Should be larger than</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+  ``--tls-timeout``=2E</span><br><span> <=
/span><br><span>   The ``--hand-window`` parameter also controls the amount=
 of time that</span><br><span>   the OpenVPN client repeats the pull reques=
t until it times out=2E</span><br><span>diff --git a/src/openvpn/options=2E=
c b/src/openvpn/options=2Ec</span><br><span>index 8d0169d=2E=2E68d8062 1006=
44</span><br><span>--- a/src/openvpn/options=2Ec</span><br><span>+++ b/src/=
openvpn/options=2Ec</span><br><span>@@ -2551,6 +2551,14 @@</span><br><span>=
 </span><br><span>     dns_options_verify(M_FATAL, &amp;o-&gt;dns_options);=
</span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   if (o-&gt;handshake_window &lt;=3D o-&gt;tls_timeout)</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        msg(M_WARN,</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+            &quot;WARNING: --hand-window (%d) is not=
 larger than --tls-timeout (%d), &quot;</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+            &quot;a single lost control packet will cau=
se the handshake to fail&quot;,</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+            o-&gt;handshake_window, o-&gt;tls_timeout);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span>     if (dco_enabled(o))=
</span><br><span>     {</span><br><span>         if (o-&gt;enable_c2c)</spa=
n><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/o=
penvpn/+/2433?usp=3Demail">change 2433</a>=2E To unsubscribe, or for help w=
riting mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settin=
gs?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=
=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://=
schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/2433?usp=3Demail"/><meta itemprop=3D"name" content=
=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Message=
Type: merged </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </=
div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=
=3D"display:none"> Gerrit-Change-Id: I3540ad68263f739f8ccbcd919bf2f96215ab3=
5a5 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2433 </div>
<=
div style=3D"display:none"> Gerrit-PatchSet: 3 </div>
<div style=3D"display=
:none"> Gerrit-Owner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </=
div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-op=
envpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: open=
vpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>

</body></=
html>
--L5nHrdmglaQ=--


--===============2785764621756256269==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2785764621756256269==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2785764621756256269==--

