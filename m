Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F06A5606A321
	for <openvpn-devel@archiver.kernel.org>; Sun,  6 Dec 2026 19:38:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=IYnp8lna;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=d2Uv55ad;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=RIHbsFK9;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=ZF/xyxv0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=eZk1SGaY4aVwJ84WvlxNFcA4pG0eRBIAR/grFNB987w=; b=IYnp8lnaDiQc9Xcp161hDA47z6
	5K9dD/mZYNvaD6MK0UQNqor9BqJlE1czC5wOwWS/lsbOE6PgX6xq5HUsAQX3aIL7J+JdYLEPnKt/l
	+U5OT5UdQVFC0mXeYSELUG4rCarwz27rSH1+XD0OSXd6RHDYfVHRFsSZ4eXQbgNWI6ls=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xaI3d-000000003yh-2hy6;
	Sun, 06 Dec 2026 19:38:01 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xaI3b-000000003yK-0ctv
 for openvpn-devel@lists.sourceforge.net;
 Sun, 06 Dec 2026 19:37:59 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=MLxaBCtds+eYrDlVFrgs7YVe0RYKnMrWzFhqDvy1+iw=; b=d2Uv55adNbVp0khovFS8RDWWHl
 92sH31qQI/BFX26tCEjF0jx3p5GcSZdPhbrAa33qFyXyDu1zuLolo937uoyz0YQ3NwemzkD+cT/oQ
 ZIpMEWD9ocBVZGV/HD5eX1dpxfrZsyAvlz9pHNdgouF4vPXew0kTeJh6kCJ2IyYMquXE=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=MLxaBCtds+eYrDlVFrgs7YVe0RYKnMrWzFhqDvy1+iw=; b=RIHbsFK96DBqpU6k6a2La/Xwp7
 8tNDLj6Bl9/CuTaR1KdHHeX644IB6G3I7iVFlv1aQeSXSPTvpJQUuplZ6CJBk18qlBVzA8KxoVr/U
 AZ2XJzqlocid5SSwA41PG+dgbM3m1OnYbARgNkJHw6ITaJHAVQz9SQVxMvT6HcSmDPcM=;
Received: from mail-wm1-f48.google.com ([209.85.128.48])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xaI3a-000000005Vu-1uFi for openvpn-devel@lists.sourceforge.net;
 Sun, 06 Dec 2026 19:37:59 +0000
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4a5b2be99a8so17116725e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 06 Dec 2026 11:37:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796585872; x=1797190672; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=MLxaBCtds+eYrDlVFrgs7YVe0RYKnMrWzFhqDvy1+iw=;
 b=ZF/xyxv0uhFST6NSOQ5VLuvBGMZPasQFf4vj2Unk5BjqxzwODGcW1dmkKabLKcSWnc
 qnlsF/4CsH/WS46JakvBdk8b4NFpS4NoPTYR7bUhNEbWNnunWB8xHM5LpZu1QbQum++9
 0X+3Uwb1MOozrP7x1GVrF3DPkuxEHchiQEU+olRzVtdT2UUR6WMg9wvLc1mnUfM9Sea7
 i7We+eUmBv8ICSd9U7/GRTl2g4Dup9gYjGZL/4m2iTeNCLIgKYDabRV9DVMeaf5r9ahZ
 Je7szdAPcdZ6rG1ovcl/FdVe/ZcWCLHlzQJmYh6c2/AxtwSLko2kKgBn80O8TNaXG2ez
 wtjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796585872; x=1797190672;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=MLxaBCtds+eYrDlVFrgs7YVe0RYKnMrWzFhqDvy1+iw=;
 b=saPVF16sK3NGYQOZJKmoXP+bZBQTP+FUs6el+8LpzsCDwFgUJ8jbWg/fy3RKXvBl/I
 jkfiA6ZB/j3nBR0e0s2VnuVsI9+dgwX6xf1MSMEhGxMdJ2BtTif0sZs37n/9JIgIByuY
 PkHypw5yKd/JNX2CCfSDB9Hkjs+ltr6Mx4T0XLXjXwdvTLQDuaAHyCzq1Bh3jaN/7fgO
 SzZEvUOAUKX2uUChNe0JQ54/rRTl20GBkVkYnH6qBYoPiJuo2aBWswkieh9PNTAW1QFA
 dqBQT3faYsw8VPW0h/4h42yt4DahoWN81qpVP3k8crG+wIMxosWO/IH4cpxAm9F3WcuZ
 3LfA==
X-Forwarded-Encrypted: i=1;
 AL+hErHO3v4eMzG9shMWD7ZTjgxIaADRYrbIF81JVxiRT/eL1YZz6/EwinCr8qjI9Tq79yQZoFo5ry7DsUBBa/iF@lists.sourceforge.net
X-Gm-Message-State: APuU4Z+IO2+9U1H2/Rwlw4vXf+F9pw3HSas+Ze102VvOAdqIXJbM50/s
 jqz+RdfMXZXDvt7E4aFtI9EaWYSmQpTUVhxifLaal7OGSbvbZYdu9UNDDQ77LPT3nMrJH/L/3Zv
 FuwI84bVjLMm538Z1ttYjADAUDIcl2xhQ3lTkD/G2O7nOo7D34EiImE0mxmHv60RumoE0
X-Gm-Gg: AZFdTZfou/hij0O2GRzvHr2hUirDyHsPLAhLtjMqVO1X2bS1fYoNIgTTMsNSuXhrgdt
 G0hG80qKz4old8BDgFJB5HdtBiYIi/Ie7EtGzgN7YBzVYK+RE8VDN+bV3UfkJcDg3YmBAnnLKlm
 w8FACLPtVjz88PhK4vogi8v9zyuubpyAGJTWFAckE3l680WwR9vm+e96zPr7FzxTzR9U6Kj8j1z
 FC8FNsq8Ri9R/8/e+0T/vmmZ7yYHpiGSPjeYJjkSwdfVu6gkFMs3aoOxyPnbnb4XJqAuDjggfmn
 xWbENNz14JxZyw5nd0Ocz3XnwBqK9Lh5J9tLVaglb1FNVD0Gjc5AszvalAPtBCroLRAxpcD6Fj2
 K9YUkkSYwI5P7JgRKYyzVu0KmNQfAbOyf872aYwWRZ3ze1sHrXzKD+ZmQdYfVfe6H2CjydNpmOj
 eCgfElUyibmjAn3WFTpuJKKyvQtrcSKJgslJzKKwCuEikdY3vSEVOWVJBgmyqhTJ6PRiZnMOaSS
 kzHH29kWSBL8CbWd27HRgNeItlTbV6ZgjBkPMN8myU9FFTk00dmNWoYJfRVsamwPjfUbbj+GtmV
 qAl5FuLY1qUPeAzpzgulnHN9DR+5SzxbTJxYRC8vxqWrX7SfvfLiEuw32Zd+eB5XVrWdV1YtGMr
 KigMpVSEAi5FMEHzDb03Ih5E+JMS3yjPJlUfvd8YVQRf/0Uie8a0ZH5plEnWp33wttj4nwWLs5O
 6qRm923mebdUHGQQ==
X-Received: by 2002:a05:600c:4f4d:b0:4a5:e6fd:65e5 with SMTP id
 5b1f17b1804b1-4bbeb8f5d66mr199989445e9.31.1796585871753; 
 Sun, 06 Dec 2026 11:37:51 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbea2ac245sm201891055e9.13.2026.12.06.11.37.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 11:37:51 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 6 Dec 2026 19:37:51 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Ie84c6ab01fa7a8b812b2c785b8f6bba1af2ecb45
X-Gerrit-Change-Number: 2412
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2412?usp=email>
X-Gerrit-Commit: a43ffa9ad10a26be9a4a66184ca556898408c87b
In-Reply-To: <gerrit.1796583877000.Ie84c6ab01fa7a8b812b2c785b8f6bba1af2ecb45@gerrit.openvpn.net>
References: <gerrit.1796583877000.Ie84c6ab01fa7a8b812b2c785b8f6bba1af2ecb45@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2NTgzODc3MDAwLkllODRjNmFiMDFmYTdhOGI4MTJiMmM3ODViOGY2YmJhMWFmMmVjYjQ1QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <0cc073dac59824fa5cb60b902eae57f041670f5a-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xaI3a-000000005Vu-1uFi
Subject: [Openvpn-devel] [XS] Change in openvpn[release/2.7]: auth-pam: fix
 build of searchandreplace() trailing text copy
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
Content-Type: multipart/mixed; boundary="===============7932577996748220320=="
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7932577996748220320==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="YmNvHR84q0Y="; charset=UTF-8

--YmNvHR84q0Y=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2412?usp=3Demail )

Change subject: auth-pam: fix build of sear=
chandreplace() trailing text copy
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E

auth-pam: fix build of searchandreplace() trailing t=
ext copy

The cherry-pick of a79fd623 used the master-only target pointer=
=2E Append
the trailing text with strcat() instead=2E

Change-Id: Ie84c6ab0=
1fa7a8b812b2c785b8f6bba1af2ecb45
Signed-off-by: Razvan Cojocaru <razvanc@ma=
ilbox=2Eorg>
Acked-by: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit URL: h=
ttps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2412
Message-Id: <20261206191917=
=2E26574-1-gert@greenie=2Emuc=2Ede>
URL: https://www=2Email-archive=2Ecom/o=
penvpn-devel@lists=2Esourceforge=2Enet/msg42514=2Ehtml
Signed-off-by: Gert =
Doering <gert@greenie=2Emuc=2Ede>
---
M src/plugins/auth-pam/utils=2Ec
1 fi=
le changed, 1 insertion(+), 1 deletion(-)




diff --git a/src/plugins/auth=
-pam/utils=2Ec b/src/plugins/auth-pam/utils=2Ec
index 073f47d=2E=2Eb1e3df1 =
100644
--- a/src/plugins/auth-pam/utils=2Ec
+++ b/src/plugins/auth-pam/util=
s=2Ec
@@ -84,7 +84,7 @@
         searching =3D scratch + strlen(searchfor);=

         scratch =3D strstr(searching, searchfor);
     }
-    memcpy(targ=
et, searching, strlen(searching));
+    strcat(temp, searching);
     retur=
n strdup(temp);
 }
 

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/o=
penvpn/+/2412?usp=3Demail
To unsubscribe, or for help writing mail filters,=
 visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageT=
ype: merged
Gerrit-Project: openvpn
Gerrit-Branch: release/2=2E7
Gerrit-Cha=
nge-Id: Ie84c6ab01fa7a8b812b2c785b8f6bba1af2ecb45
Gerrit-Change-Number: 241=
2
Gerrit-PatchSet: 2
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2E=
org>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Revi=
ewer: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-CC: openvpn-devel <open=
vpn-devel@lists=2Esourceforge=2Enet>

--YmNvHR84q0Y=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2412?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">auth-pam: fix build of searchandre=
place() trailing text copy<br><br>The cherry-pick of a79fd623 used the mast=
er-only target pointer=2E Append<br>the trailing text with strcat() instead=
=2E<br><br>Change-Id: Ie84c6ab01fa7a8b812b2c785b8f6bba1af2ecb45<br>Signed-o=
ff-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>Acked-by: Gert Doer=
ing &lt;gert@greenie=2Emuc=2Ede&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2412<br>Message-Id: &lt;20261206191917=2E26574-1-gert@gr=
eenie=2Emuc=2Ede&gt;<br>URL: https://www=2Email-archive=2Ecom/openvpn-devel=
@lists=2Esourceforge=2Enet/msg42514=2Ehtml<br>Signed-off-by: Gert Doering &=
lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M src/plugins/auth-pam/utils=2Ec<b=
r>1 file changed, 1 insertion(+), 1 deletion(-)<br><br></pre>
<pre style=3D=
"font-family: monospace,monospace; white-space: pre-wrap;"><span>diff --git=
 a/src/plugins/auth-pam/utils=2Ec b/src/plugins/auth-pam/utils=2Ec</span><b=
r><span>index 073f47d=2E=2Eb1e3df1 100644</span><br><span>--- a/src/plugins=
/auth-pam/utils=2Ec</span><br><span>+++ b/src/plugins/auth-pam/utils=2Ec</s=
pan><br><span>@@ -84,7 +84,7 @@</span><br><span>         searching =3D scra=
tch + strlen(searchfor);</span><br><span>         scratch =3D strstr(search=
ing, searchfor);</span><br><span>     }</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-    memcpy(target, searching, strlen(searching));</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    strcat(temp, searching)=
;</span><br><span>     return strdup(temp);</span><br><span> }</span><br></=
pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+=
/2412?usp=3Demail">change 2412</a>=2E To unsubscribe, or for help writing m=
ail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=
=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg=
/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=
=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2412?usp=3Demail"/><meta itemprop=3D"name" content=3D"Vi=
ew Change"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: =
merged </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<=
div style=3D"display:none"> Gerrit-Branch: release/2=2E7 </div>
<div style=
=3D"display:none"> Gerrit-Change-Id: Ie84c6ab01fa7a8b812b2c785b8f6bba1af2ec=
b45 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2412 </div>
<=
div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"display=
:none"> Gerrit-Owner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </=
div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-op=
envpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer=
: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display=
:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Ene=
t&gt; </div>

</body></html>
--YmNvHR84q0Y=--


--===============7932577996748220320==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7932577996748220320==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7932577996748220320==--

