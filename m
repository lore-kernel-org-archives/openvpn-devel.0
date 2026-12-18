Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E0F5606A32D
	for <openvpn-devel@archiver.kernel.org>; Fri, 18 Dec 2026 14:42:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=KPe8AVND;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=IaR1JKct;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=GRAyhfpp;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=aGkp093I
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JUFGZJw8UiMJzX9q/zh4ot6x7lW3shsf19hz2BKoRns=; b=KPe8AVNDC3EPaUxbc34nD2q+q4
	6HUDr01U9wbBmR6v2Dp9cXD1XPay9TP9/+1BPwbticG/lYJNL+zSd+j9nfPcJLlveNDiYre6Ydxva
	SKElkYwZbCrR/nuWUUI9/4F7lLJV8Bng3tcG5GSlrIkOTly/83nyP+lZPU2uEodYDHTA=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xeZAg-000000002zN-2qyN;
	Fri, 18 Dec 2026 14:42:58 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xeZAf-000000002zC-3EZt
 for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 14:42:57 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Cpctzuse2m/stvLPxOwGwEBQ2/vhiO1YZ9wqhFj17PI=; b=IaR1JKctAHfGvslmAypF0Yw8Cn
 LaDaS0nNHFp8Zxs5FmHc+R2qdY51/kES3ozT6oG8C51dKOlXp0lKvErn3PA2X/3Gaz2fBUKp1ijca
 sUmpcRKuW/lgnqmGkjjMRxgEZF4sG6Tc/kQ3g1tLTB7r1iXVj80mVUur5rFp9ltQ09JI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Cpctzuse2m/stvLPxOwGwEBQ2/vhiO1YZ9wqhFj17PI=; b=GRAyhfppzMUgE7vVj9DaCVS6b1
 n+LwtXnXUmsFVPoODLVj453ZfKYUsXRdcJBKEmVU50bGkPsAuzDsespKzTvKt7eU8uEaT49DviMr/
 eTChAUfIOaNeHsGp+lxryZcs2W84L+FbjHFJj91PrD3YH9lyHxT3iL9moQtuwAL1fenw=;
Received: from mail-wm1-f45.google.com ([209.85.128.45])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xeZAe-000000000Uf-0is2 for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 14:42:57 +0000
Received: by mail-wm1-f45.google.com with SMTP id
 5b1f17b1804b1-4bba5e17cbeso18941115e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 18 Dec 2026 06:42:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797604969; x=1798209769; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Cpctzuse2m/stvLPxOwGwEBQ2/vhiO1YZ9wqhFj17PI=;
 b=aGkp093IDdtzWbgXuVxQ1VyDU3V5yh69ShjOH18ndYGflogvKKeY1hNCLXwY43SUcR
 zGEUA+j+yrJwiYRvpNHCqcWFrYS08qtTDj4iBVoMWlTzM48DMtp978XGg8n8c6uNMIzS
 vcObcfUYdliCw4+QyhvbZqgMdRBi1Jt4P7pkkSVPUoaooXJYELwoBEXKuIx+IuFX+MW8
 zJejChxlEQuBawZNzVH0ManShjUaO0hFp2Sv+lWmqzqgIARD0U26hIXTUi3Y1gHsKGbd
 XZDs1VapcD0y7yoXrPpOZdRIjbCjtTtjH3aLys5iM6nsy0D876iKswpv5NYcSkqFgTOF
 5QPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797604969; x=1798209769;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=Cpctzuse2m/stvLPxOwGwEBQ2/vhiO1YZ9wqhFj17PI=;
 b=cl4/3hXNFKuaqML5WZorbXhxKWsAFdhN5dhYMscuTlBOxKwP0nhHz/ex/9eabjkI3+
 dJikkds5/6ikYvo1BqkhZ9EutsUFHla9lSlNdbdNuB6yyqu19ryearAWGRORU1P4bLxP
 19YpqF5mCHIjJAWbifudfVd2KfCIQsztWmkUw9inGotRA/TCDAUJR6PNvb7mO99wiBVb
 Ckf1nxb8WbTdkHCNgotZDj4sriXjfGDJR+LoMZiDREKCuQYeVAuztsVQw5WDljXW1qNx
 /N+hC/kvNglbH7WAU8DBDfa9zIMDhV43Xlwjvmr7TmLWiVl+dKY//bFlkB99+lnseV70
 bqFA==
X-Gm-Message-State: AB4q+uFOR0/l35ozBaIaVQmmZLBWDMUUsniPMMGeCs1MvVULQB5GtKiA
 ghmkRjWwst+uc/Om8D+3tE4KOhK3BYv7E+nOF/1guHW+Cs/lFOcSg8Nzue/vXk0MTd5WjbM6O+m
 D1KJArXBfO5XjX/8tqWn53ofZZwtujlqiViOEo91EvXcN88kyKOMEM8E835XhezkTuWth
X-Gm-Gg: AZFdTZcJQfjUw90Ix3EZMvSAhhR9/7b9LZvflLyJxHZzxiTDRiFveJbkN+VW/cyfYw4
 XmmKq39eKvtFpE8+q6a3WTXgYYGKpcWSeOTYpxu+3AMUwgQOqV1scF0LntfBSWXih9zdIjKZDJN
 9KdD9ji2l5tv0wwEjWLybqsyFoXkawbVkU3CMRlnBxaCYkeMqj1HAo6ghk6CFYL2u1TDZso8eyY
 /Hje/1fUppq7lxLFmEepjlxf5ODbFew5LPE2uK94wD0HkOViqFmS2GFxM+5CbJKm5wlasXvfPbP
 09auXaRAt59zCgyJkHcxdRYWB/tfIlK7jKP+EAWH6eQA7EN05mR1OheJRBUo0nzIExYYvDp/4/u
 HLmHU5dewxLdGBgWo/zDFta4ns0TsBZuYXv17sa3SIWT07aa5QxmaC5cK7a2r243ny7hrE6JAzf
 4+4hX/w5Gw2pSM/Yf57CqJiO1uSkzU1Q73CB+N3GKrWNmEpWGbt/spjdZH2kSHc3E3ML5rdTkRn
 cMuhjU+b3gCg6Q/qf3QmcA6UWOz1LZ/IBal1J4cuJ/E/fEvmyj5PAAW1k73vZG4x8XlvSkgSy6y
 bnjO1IFIF+van+kAghmqpJf/kkXDuc5sggXCxHFsZ42Ic47wR5cGysjoij0CdxQbwU7ht3S3n33
 iGbgGrMo5WMz7RWDpsrvlysqgJjaT5MiDXeciJcCADSLn+tez9esUGjvyDWWXYwX+2PAfvzmRTO
 4Bp7eetrlvvSukAO33mf/NDD2W1M4R69ppbCrpIA==
X-Received: by 2002:a05:600c:3e12:b0:4bd:9135:5a95 with SMTP id
 5b1f17b1804b1-4bda5ee38eemr46801465e9.2.1797604969258; 
 Fri, 18 Dec 2026 06:42:49 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5848ab0csm21528633f8f.7.2026.12.18.06.42.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 06:42:48 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 18 Dec 2026 14:42:48 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I3540ad68263f739f8ccbcd919bf2f96215ab35a5
X-Gerrit-Change-Number: 2433
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2433?usp=email>
X-Gerrit-Commit: 0b84d5174dc370cd1f6d9aa548d9e17f2367ac5e
In-Reply-To: <gerrit.1797359970000.I3540ad68263f739f8ccbcd919bf2f96215ab35a5@gerrit.openvpn.net>
References: <gerrit.1797359970000.I3540ad68263f739f8ccbcd919bf2f96215ab35a5@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MzU5OTcwMDAwLkkzNTQwYWQ2ODI2M2Y3MzlmOGNjYmNkOTE5YmYyZjk2MjE1YWIzNWE1QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <4e97b16717e6d95561abed275f3ca0b865542ca2-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xeZAe-000000000Uf-0is2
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
Content-Type: multipart/mixed; boundary="===============0952031120526410701=="
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0952031120526410701==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="She640vlUKI="; charset=UTF-8

--She640vlUKI=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E=


Hello Arne Schwabe, 

I'd like you to reexamine a change=2E Please visit
=

    https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2433?usp=3Demail

to look a=
t the new patch set (#2)=2E

The following approvals got outdated and were =
removed:
Code-Review+2 by Arne Schwabe

The change is no longer submittable=
: Code-Review and checks~ChecksSubmitRule are unsatisfied now=2E


Change s=
ubject: options: warn if --hand-window is not larger than --tls-timeout
=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

options: warn if=
 --hand-window is not larger than --tls-timeout

With --hand-window not lar=
ger than --tls-timeout, the handshake
expires before the first control pack=
et is retransmitted, so a
single lost packet fails it=2E

Change-Id: I3540a=
d68263f739f8ccbcd919bf2f96215ab35a5
Signed-off-by: Razvan Cojocaru <razvanc=
@mailbox=2Eorg>
---
M doc/man-sections/tls-options=2Erst
M src/openvpn/opti=
ons=2Ec
2 files changed, 10 insertions(+), 1 deletion(-)


  git pull ssh:/=
/gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/33/2433/2

diff --git a/=
doc/man-sections/tls-options=2Erst b/doc/man-sections/tls-options=2Erst
ind=
ex de4d324=2E=2E3aa710c 100644
--- a/doc/man-sections/tls-options=2Erst
+++=
 b/doc/man-sections/tls-options=2Erst
@@ -211,7 +211,8 @@
   seconds)=2E If=
 the handshake fails we will attempt to reset our connection
   with our pe=
er and try again=2E Even in the event of handshake failure we
   will still=
 use our expiring key for up to ``--tran-window`` seconds to
-  maintain co=
ntinuity of transmission of tunnel data=2E
+  maintain continuity of transm=
ission of tunnel data=2E Should be larger than
+  ``--tls-timeout``=2E
 
  =
 The ``--hand-window`` parameter also controls the amount of time that
   t=
he OpenVPN client repeats the pull request until it times out=2E
diff --git=
 a/src/openvpn/options=2Ec b/src/openvpn/options=2Ec
index 05583c6=2E=2E748=
d781 100644
--- a/src/openvpn/options=2Ec
+++ b/src/openvpn/options=2Ec
@@ =
-2551,6 +2551,14 @@
 
     dns_options_verify(M_FATAL, &o->dns_options);
 
=
+    if (o->handshake_window <=3D o->tls_timeout)
+    {
+        msg(M_WAR=
N,
+            "WARNING: --hand-window (%d) is not larger than --tls-timeo=
ut (%d), "
+            "a single lost control packet will cause the handsh=
ake to fail",
+            o->handshake_window, o->tls_timeout);
+    }
+
 =
    if (dco_enabled(o))
     {
         if (o->enable_c2c)

-- 
To view, vi=
sit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2433?usp=3Demail
To unsubscr=
ibe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet=
/settings?usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Project: open=
vpn
Gerrit-Branch: master
Gerrit-Change-Id: I3540ad68263f739f8ccbcd919bf2f9=
6215ab35a5
Gerrit-Change-Number: 2433
Gerrit-PatchSet: 2
Gerrit-Owner: R=C4=
=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: Arne Schwabe <arn=
e-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Eso=
urceforge=2Enet>
Gerrit-Attention: R=C4=83zvan Cojocaru <razvanc@mailbox=2E=
org>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>

--She640vlUKI=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E </p>
<p>R=C4=83=
zvan Cojocaru <strong>uploaded patch set #2</strong> to this change=2E</p><=
p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2433?usp=3Demail">V=
iew Change</a></p><p>The following approvals got outdated and were removed:=

Code-Review+2 by Arne Schwabe</p><p>The change is no longer submittable: C=
ode-Review and checks~ChecksSubmitRule are unsatisfied now=2E</p><pre class=
=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-wra=
p;">options: warn if --hand-window is not larger than --tls-timeout<br><br>=
With --hand-window not larger than --tls-timeout, the handshake<br>expires =
before the first control packet is retransmitted, so a<br>single lost packe=
t fails it=2E<br><br>Change-Id: I3540ad68263f739f8ccbcd919bf2f96215ab35a5<b=
r>Signed-off-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>---<br>M =
doc/man-sections/tls-options=2Erst<br>M src/openvpn/options=2Ec<br>2 files =
changed, 10 insertions(+), 1 deletion(-)<br><br></pre><pre class=3D"blocks"=
 style=3D"font-family: monospace,monospace; white-space: pre-wrap;">git pul=
l ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/33/2433/2</pre><p=
re style=3D"font-family: monospace,monospace; white-space: pre-wrap;"><span=
>diff --git a/doc/man-sections/tls-options=2Erst b/doc/man-sections/tls-opt=
ions=2Erst</span><br><span>index de4d324=2E=2E3aa710c 100644</span><br><spa=
n>--- a/doc/man-sections/tls-options=2Erst</span><br><span>+++ b/doc/man-se=
ctions/tls-options=2Erst</span><br><span>@@ -211,7 +211,8 @@</span><br><spa=
n>   seconds)=2E If the handshake fails we will attempt to reset our connec=
tion</span><br><span>   with our peer and try again=2E Even in the event of=
 handshake failure we</span><br><span>   will still use our expiring key fo=
r up to ``--tran-window`` seconds to</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-  maintain continuity of transmission of tunnel data=2E</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+  maintain continuity of=
 transmission of tunnel data=2E Should be larger than</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+  ``--tls-timeout``=2E</span><br><span> <=
/span><br><span>   The ``--hand-window`` parameter also controls the amount=
 of time that</span><br><span>   the OpenVPN client repeats the pull reques=
t until it times out=2E</span><br><span>diff --git a/src/openvpn/options=2E=
c b/src/openvpn/options=2Ec</span><br><span>index 05583c6=2E=2E748d781 1006=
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
Type: newpatchset </div>
<div style=3D"display:none"> Gerrit-Project: openv=
pn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div st=
yle=3D"display:none"> Gerrit-Change-Id: I3540ad68263f739f8ccbcd919bf2f96215=
ab35a5 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2433 </div=
>
<div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"disp=
lay:none"> Gerrit-Owner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;=
 </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne=
-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: o=
penvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div st=
yle=3D"display:none"> Gerrit-Attention: R=C4=83zvan Cojocaru &lt;razvanc@ma=
ilbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne =
Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--She640vlUKI=--


--===============0952031120526410701==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0952031120526410701==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0952031120526410701==--

