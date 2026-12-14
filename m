Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 586A6606A31D
	for <openvpn-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:16:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=i9UWtDvK;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=U0BqM8wY;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=IG5FKayr;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=RaXc9s4j
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8LZQMBcjgrYgPWaA4yZBrtBN+zdwJ/e6p/TK3eqdK8s=; b=i9UWtDvKm2j4H8em/rI1dMCUg9
	qycRTuOcd/axk/dzIwzZHoNgDJB/kpyrSDamm/ZuQsSgYkWvjdAhdOmnzMTxixpwICyTI4SczZiG3
	uRSDNGCyXqUJRWGvtlgIEEY1LgjeMJRibY2CrEKG8pgTAjzGqqinp/T9s59wV1iOjHPE=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xd9ew-000000008QQ-0COR;
	Mon, 14 Dec 2026 17:16:22 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xd9eu-000000008QC-1j1m
 for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 17:16:20 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=61L4BIjzEHqk2kYiXEXYHiWaecFvI4J13S3Ujj24wRk=; b=U0BqM8wYKaiabXv10pEFtfIcEU
 WUlILLRurycR51VVENa8K3s7DORZxxYTEav3IvPR5i1u2Gm60Uy7lHIWgpwrSEp39GgdqYhcY5wP4
 0C5crQHoLToAqx+xmLgPAVvK2nLjholejovLgtLgmbVtMBo0Y+TZkobDsJEIQxtNd1tA=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=61L4BIjzEHqk2kYiXEXYHiWaecFvI4J13S3Ujj24wRk=; b=IG5FKayrb6/puGwuj0vWeCKbgM
 DGr336Z56cUmSnwqGFu37fG7HeonwG60rU1HV1/aTZkr3abghrl683Xk+M0yplb94wqrdV8Fwfdn0
 EZWvoVTFojHsJeMMm8SFwsEStc7NfGV7tjE4NBOgfNe/JUv6j9ZlefdeHF7M+U30J4Gg=;
Received: from mail-wr1-f48.google.com ([209.85.221.48])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xd9et-000000008VL-3Dkq for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 17:16:20 +0000
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-4c84abcb7bdso2377968f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 14 Dec 2026 09:16:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797268573; x=1797873373; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=61L4BIjzEHqk2kYiXEXYHiWaecFvI4J13S3Ujj24wRk=;
 b=RaXc9s4jl6yxX+oon4JxNO3ob2LID69h/BcKeil3p/mKmPCJANJeihfZ6QF6prfjvc
 qtsXC8tPqMErEFDb5ecLGh9AlqhB0ZsP8HlWMc6IxGIqwqsk77N31picRYCejmVLqO7/
 18skIPQoafc90+MnLzygtisoCNXrCA/TKhCzVBwUOeosaaqZ88Tje++01Adtp3MAEGmA
 5ztzv1Jz2RjDrshYQLTq+TTvNJn2rKaak+zSQksaLIeo83i//HztHhIwRTW6x/CMYkDs
 zQHZYkzOYTooUgSxQanVo0ENa7kT8kJU6infxkgyCZVe9GcxN3p3YsPDSWnsXTxamLQp
 vPfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797268573; x=1797873373;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=61L4BIjzEHqk2kYiXEXYHiWaecFvI4J13S3Ujj24wRk=;
 b=jv5TZq8BzutfpPJ3GP2gu9cyy8ptxLJhAWdngErsdD0YjAGElpjuMdMzTmbtJuHxwy
 vzqAdAKKyo8xYrBq06FYhWmuptIUzIvqjHARXjh+gVk+CYAGvBgt4Uuo9sw13/aOBX8O
 Z5I1PfaDx5Mor82xzCgqoS0ybjREhuDuU4919oCJ5oTJkz+HuozG2xIYKr/Iw+As+fxP
 efzvOdjthD7CgdXgtt4YFKThpw4xgMo+S/Qo5LT/MOtmWOrP2neP6KKMKSwZT/cf6RLv
 KfwZlNwH7Wg3tj7o9cZ0hJwXALlz5OC1TRZz+vVbMG5OAUUCzSrAaHmLYa4+xxoj6E75
 GYCQ==
X-Forwarded-Encrypted: i=1;
 AL+hErH4fgd2jVLhCIHFFnEIZxJv/r+cgp0mhL4DVCuJaH2GqDJKAMf2iv5TRV/oIZEFM65YYZRMK+7eJGJX1Jrv@lists.sourceforge.net
X-Gm-Message-State: AB4q+uFz93+i2/WCK0A2X00FV0lLrMybzYX3MjEAATfVRiYmrk3kp78q
 WM7LbkgQ1A/lZSGwQegyr0uMZCBTvBLJ+RfNJvW7lNZ95K6U9DnXE8exHgE1dJyJGUXgl/pd2wM
 k7sEVGIX5xR8YLRVEJFmJtEUQBH2G43/hyYAjAhx5NL1T7rw0tdYc6Q9ASalUPMKTOcxc
X-Gm-Gg: AZFdTZeAOHxpiqv1jaeZLCEAwa10sjVYDJGyfsFDelkGevI3ag+68REqhtH31fdU0kR
 2CY7vA+iF58iZxAewUOzn8cw8xng+zuNQyP5+jqj7jHiK1qOMJwo+uMwflYAN0ncjVfOwFRlhSH
 Je6rsVCKedTVew4CT/N+PLcdcrNu+UCYINS8Fqv18c0nAjY12d58r/lwshXxGkdn8Vf3acTqk3i
 nWu6UodZuyjRRIm/01DsIonjDjvVQJafY1yGuiaURlWTIXcTnzlIBEiRaMs5m2YXg3cKa8SsKEU
 x8hjcKeQGsX4/gJaCFcLwIvxcugbLtvjscydUrTOr6dU3z+N/TX7Id9iH0XDkvW/aLNTcXQAngH
 JGVuLqPayf3rGT0kVTzsCUiyjgFKvIsEyZWfJVRnnRjwwAB61git+g8z3XtxB5/qa6tSldxpnmu
 JBGqxeBzOTKULIAzqn0PTWOwbFEN/51mgjZpKtkCF4tFIktf7h1o1UsaE+zgHILJk96g+CzMO7R
 c8An+jOBiFSgXLyNns7XZ3yKa0dsnlR6i0YUJp1pv8bJdFLgNV4VQowC7vl3jQmhOg2GjFYHu8w
 D84NVuSb+Rp0IVUIFUJ9HRtpgWPqtMAXyGXLnA2QZonDtk0T1De+CH2mRygUc52vkmjy0ZdDw+B
 /kRgNIuZoyrx9qsbHKtdv8AlKwdzufWnRBcUz84viRkqE3TbZ/411ttbKLU9trhPEiDse7KgYN/
 YXiz03wcWpsSZvOMrJrQlMEiv6hmPYQ7vpvYDEAg==
X-Received: by 2002:a5d:64c3:0:b0:4ce:4963:cbe3 with SMTP id
 ffacd0b85a97d-4e557c7fd09mr11681509f8f.17.1797268572805; 
 Mon, 14 Dec 2026 09:16:12 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64d16cf51sm10779546f8f.45.2026.12.14.09.16.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 09:16:12 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 14 Dec 2026 17:16:12 +0000
To: Pouria Mousavizadeh Tehrani <pouria@freebsd.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I6ec47cdccada46e7886632fdd5ae23d0bab0fb34
X-Gerrit-Change-Number: 2411
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2411?usp=email>
X-Gerrit-Commit: 6bb67953d1e2c60f216bc54778aee6b15e2cd47c
In-Reply-To: <gerrit.1796581540000.I6ec47cdccada46e7886632fdd5ae23d0bab0fb34@gerrit.openvpn.net>
References: <gerrit.1796581540000.I6ec47cdccada46e7886632fdd5ae23d0bab0fb34@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2NTgxNTQwMDAwLkk2ZWM0N2NkY2NhZGE0NmU3ODg2NjMyZmRkNWFlMjNkMGJhYjBmYjM0QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <4be18afdb1c9d51d2b1fb0a69ee85911bba9c053-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xd9et-000000008VL-3Dkq
Subject: [Openvpn-devel] [S] Change in openvpn[master]: metric: Enable
 support for route metric on FreeBSD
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
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org, pouria@freebsd.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============7946161455274699409=="
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7946161455274699409==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="NPu9Uz9IQuc="; charset=UTF-8

--NPu9Uz9IQuc=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2411?usp=3Demail )

Change subject: metric: Enable support for =
route metric on FreeBSD
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E

metric: Enable support for route metric on FreeBSD

The route me=
tric has been available since FreeBSD version 1600019=2E

Change-Id: I6ec47=
cdccada46e7886632fdd5ae23d0bab0fb34
Signed-off-by: Pouria Mousavizadeh Tehr=
ani <pouria@freebsd=2Eorg>
Acked-by: Gert Doering <gert@greenie=2Emuc=2Ede>=

Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2411
Message-Id: <2=
0261214142651=2E23304-1-gert@greenie=2Emuc=2Ede>
URL: https://lore=2Ekernel=
=2Eorg/openvpn-devel/20261214142651=2E23304-1-gert@greenie=2Emuc=2Ede
Signe=
d-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M src/openvpn/networki=
ng_freebsd=2Ec
1 file changed, 12 insertions(+), 0 deletions(-)




diff --=
git a/src/openvpn/networking_freebsd=2Ec b/src/openvpn/networking_freebsd=
=2Ec
index 1727bb5=2E=2E4224b6e 100644
--- a/src/openvpn/networking_freebsd=
=2Ec
+++ b/src/openvpn/networking_freebsd=2Ec
@@ -6,6 +6,11 @@
 #include "r=
un_command=2Eh"
 #include "networking=2Eh"
 
+#ifdef TARGET_FREEBSD
+#inclu=
de <sys/param=2Eh>
+#include <net/route=2Eh>
+#endif
+
 #if defined(TARGET_=
FREEBSD) || defined(TARGET_DRAGONFLY)
 
 static int
@@ -39,6 +44,10 @@
    =
 {
         argv_printf_cat(&argv, "-fib %d", table);
     }
+#if __FreeBSD=
_version >=3D 1600019
+    /* Without a metric, route delete matches with a=
ny metric=2E */
+    argv_printf_cat(&argv, "-metric %d", metric > 0 ? metr=
ic : RT_DEFAULT_METRIC);
+#endif
 #endif
 
     argv_msg(D_ROUTE, &argv);
@=
@ -82,6 +91,9 @@
     {
         argv_printf_cat(&argv, "-fib %d", table);
=
     }
+#if __FreeBSD_version >=3D 1600019
+    argv_printf_cat(&argv, "-me=
tric %d", metric > 0 ? metric : RT_DEFAULT_METRIC);
+#endif
 #endif
 
     =
argv_msg(D_ROUTE, &argv);

-- 
To view, visit https://gerrit=2Eopenvpn=2Ene=
t/c/openvpn/+/2411?usp=3Demail
To unsubscribe, or for help writing mail fil=
ters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-Mes=
sageType: merged
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Chang=
e-Id: I6ec47cdccada46e7886632fdd5ae23d0bab0fb34
Gerrit-Change-Number: 2411
=
Gerrit-PatchSet: 2
Gerrit-Owner: Pouria Mousavizadeh Tehrani <pouria@freebs=
d=2Eorg>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-=
Reviewer: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-CC: openvpn-devel <=
openvpn-devel@lists=2Esourceforge=2Enet>

--NPu9Uz9IQuc=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2411?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">metric: Enable support for route m=
etric on FreeBSD<br><br>The route metric has been available since FreeBSD v=
ersion 1600019=2E<br><br>Change-Id: I6ec47cdccada46e7886632fdd5ae23d0bab0fb=
34<br>Signed-off-by: Pouria Mousavizadeh Tehrani &lt;pouria@freebsd=2Eorg&g=
t;<br>Acked-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>Gerrit URL:=
 https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2411<br>Message-Id: &lt;2026121=
4142651=2E23304-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://lore=2Ekernel=
=2Eorg/openvpn-devel/20261214142651=2E23304-1-gert@greenie=2Emuc=2Ede<br>Si=
gned-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M src/o=
penvpn/networking_freebsd=2Ec<br>1 file changed, 12 insertions(+), 0 deleti=
ons(-)<br><br></pre>
<pre style=3D"font-family: monospace,monospace; white-=
space: pre-wrap;"><span>diff --git a/src/openvpn/networking_freebsd=2Ec b/s=
rc/openvpn/networking_freebsd=2Ec</span><br><span>index 1727bb5=2E=2E4224b6=
e 100644</span><br><span>--- a/src/openvpn/networking_freebsd=2Ec</span><br=
><span>+++ b/src/openvpn/networking_freebsd=2Ec</span><br><span>@@ -6,6 +6,=
11 @@</span><br><span> #include &quot;run_command=2Eh&quot;</span><br><span=
> #include &quot;networking=2Eh&quot;</span><br><span> </span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+#ifdef TARGET_FREEBSD</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+#include &lt;sys/param=2Eh&gt;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+#include &lt;net/route=2Eh=
&gt;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> #if define=
d(TARGET_FREEBSD) || defined(TARGET_DRAGONFLY)</span><br><span> </span><br>=
<span> static int</span><br><span>@@ -39,6 +44,10 @@</span><br><span>     {=
</span><br><span>         argv_printf_cat(&amp;argv, &quot;-fib %d&quot;, t=
able);</span><br><span>     }</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+#if __FreeBSD_version &gt;=3D 1600019</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    /* Without a metric, route delete matches w=
ith any metric=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    argv_printf_cat(&amp;argv, &quot;-metric %d&quot;, metric &gt; 0 ? met=
ric : RT_DEFAULT_METRIC);</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+#endif</span><br><span> #endif</span><br><span> </span><br><span>    =
 argv_msg(D_ROUTE, &amp;argv);</span><br><span>@@ -82,6 +91,9 @@</span><br>=
<span>     {</span><br><span>         argv_printf_cat(&amp;argv, &quot;-fib=
 %d&quot;, table);</span><br><span>     }</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+#if __FreeBSD_version &gt;=3D 1600019</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    argv_printf_cat(&amp;argv, &quo=
t;-metric %d&quot;, metric &gt; 0 ? metric : RT_DEFAULT_METRIC);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span> #endif=
</span><br><span> </span><br><span>     argv_msg(D_ROUTE, &amp;argv);</span=
><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/op=
envpn/+/2411?usp=3Demail">change 2411</a>=2E To unsubscribe, or for help wr=
iting mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/setting=
s?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=
=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://=
schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/2411?usp=3Demail"/><meta itemprop=3D"name" content=
=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Message=
Type: merged </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </=
div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=
=3D"display:none"> Gerrit-Change-Id: I6ec47cdccada46e7886632fdd5ae23d0bab0f=
b34 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2411 </div>
<=
div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"display=
:none"> Gerrit-Owner: Pouria Mousavizadeh Tehrani &lt;pouria@freebsd=2Eorg&=
gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;a=
rne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Re=
viewer: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"d=
isplay:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforg=
e=2Enet&gt; </div>

</body></html>
--NPu9Uz9IQuc=--


--===============7946161455274699409==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7946161455274699409==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7946161455274699409==--

