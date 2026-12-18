Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26921606A32D
	for <openvpn-devel@archiver.kernel.org>; Fri, 18 Dec 2026 10:07:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=QQl1Y9+r;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Qh5JfjEr;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=bujf7KMu;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=FG+pWfjH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2aFB3ez3iKGcMvJk77jSyIqMx65gMjYPWj8S57apQ6A=; b=QQl1Y9+r4LDuMCtviwMLXC17yX
	2XTR/HBPhkelkHKiiXLhceXdBHaqC1WpS8TsWNDf3sP8iZd/HXQopHMdfXOFEzE5OW7nVz4enMKjJ
	1+Nw7zodcLPvVrWjdMl4uHGyR8lh/87sTLzJ+meFcLmIXAfDnRWoJZn0JZ2hmh2VtH1w=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xeUsP-000000000nk-3Z2z;
	Fri, 18 Dec 2026 10:07:49 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xeUsO-000000000ne-2Vkj
 for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 10:07:48 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=g5GQsziJkEGbyiEcjZGRrkdZa1VhnfLvJCacOS0a9mo=; b=Qh5JfjErot16J8my/jJCRbni78
 /ShUfnIewTqh0nne5es2mPnVScdnSTq4MIJVDGK91DaqHYH+0qI7tjavljNUVWH6wSIQxoNm6EFci
 su7qSSiSCb/IF7F3YOukCOWTrZXNDUmPpQuGq6PgF6RgWou3dod7lK6+r+KqPuZmKL1M=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=g5GQsziJkEGbyiEcjZGRrkdZa1VhnfLvJCacOS0a9mo=; b=bujf7KMutvE5A2QOAQ40asloL0
 JWCoLAKmSEKn3lO6IBIXt2tJfL5F0EttJn1ar4OKC0T/y9cshw97Ns0vqHiV4Wno8+osSDb4Rz45j
 sU4Neab6RwhYLIRTRXpxWGcRp043o2htsjoe4l+0hJoNC8dZq48Fe2MD3Gpa8tXZFSVQ=;
Received: from mail-wm1-f54.google.com ([209.85.128.54])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xeUsN-000000002kO-3VpQ for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 10:07:48 +0000
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4bd999df950so13056965e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 18 Dec 2026 02:07:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797588461; x=1798193261; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=g5GQsziJkEGbyiEcjZGRrkdZa1VhnfLvJCacOS0a9mo=;
 b=FG+pWfjHD7etiCvzQtxCguD59Hpr3r2IdOx2Iz2Q2AHqqsApIbNqL0Fu5foJFbTPvn
 527ydAxpDbQ5p0OcBl7Ru+rO6t3ts3RVJ43ds7gdIc7miXkOEL6mn3k9d+WfHTHUhcaC
 f8Wc9Y+vJDGu8AEWAGtEc92pXzQ43ju8evn+yby9zQY/g593NPMJUEdlU0UdUlTzF9Bo
 4nXLPb66lCtFLUW+3GC7Bs8RvHYD0iemec4Mm+MTkIEJTxt+EBnTaF0KPr33Xf0KO1e0
 ihyvf8cYUqbXdeCRB7PPekgZVAt5UszDThG1S5uSIJqowTb7OxV5wpvjF8x0KBvM8Al/
 UuWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797588461; x=1798193261;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=g5GQsziJkEGbyiEcjZGRrkdZa1VhnfLvJCacOS0a9mo=;
 b=NjGXwkAFEU0Kg2atszA8IRUEHF3LpBOpv2NMedZJsyJxshhJNtYUPWSDawsHKiZwFU
 ltDaS829S0SmxMOE46QOa3xul0GeIbFFg7sTKSI1aZIZPWa0xdQ70xnQiFjdzISZKljq
 bd8cYB1rcLbg4nU3+HXeF00lB2LV6SeHL0FRkdNlAybK5cZnM4CgPzNn/kWKWE7lUqza
 MVfpuia63FMWqUTrxGKIt59zYRtDSpOEJlalWWrcTMnUZugMp5HYdK+/6Q6rfD+wlGs5
 RoGj9X8SST4zfm0u9HU3QYWur1rZC5IlgoQhJ8h8MAC9gl/g0nDD+5kqR8NwGgxx6za+
 JjEw==
X-Forwarded-Encrypted: i=1;
 AL+hErERhEzZZdp3L4cRjBMCj1NajF6H9yxfXxEEf4STnwELaklAGSdLDUQkcCDRqU2vEUxHnSdcYbXW7SCvPCHN@lists.sourceforge.net
X-Gm-Message-State: AB4q+uG1ZsXHVZSUXgIwqaBQN6tTGb1Fq58mVmjHqwNl1zZMbMkrLRej
 NFyttNSpBYhzrohaI3/2M65roAXfHUsuK7AHxl0LWLqrnqDDzhmL1Pvx7V009KdFSPPd0x3YtEZ
 zOsE0WwU6k+B1GLwZM0kKdNc3zejC0V8vMcvmfLgSa5eP3qSfWn4qgO4/F0/EcdLkHAn/
X-Gm-Gg: AZFdTZfsBdnEaouvVXtpyVbtVW/PYCOBzOVKL8tIaTlLUn76vkJ0hA+XKczii9bcYMF
 dRISVgQ8fhkUOlO4db3iWfxgSfqaqzBDucf3jtIzsBwITPOGsGPuTToINezNKLWDd557FQ4ItH7
 bdIIwtRhpvaISR4v9auqKW40G18Zs6ScxJ0UbwJy0EexsQCv3dll1rGrirpiooG8K2X3nEQiGxd
 FcVwysbxKu9jF5Ova1dBDXr9UHkrFEChzp/d+18ioGvtC1j/bWXAqCsQ35AUMhoxOWOF5hL2wP9
 9JNw2SGPVNXpWcpFTGhpPR+QmHuFmt+zEkINgWiUGYwVTb4P+c3BkimYXeIWTVxbpID6R8jaFCn
 JRrQH+OlDPJqfLjlSMQfvDsErLE8DYP48yr7g26LOMslsP8a5ahqP65QH9UceH69yraejvSD9TV
 deWqzWUCP+JjHYmweFMHIeR/L2+4x/bhlPIDxSzH72tMyJd7dhuJYP9aqiUb7giNlbuqurz2tsD
 i1dtfWaNuLNKByrzEl55XsGhSMiRD2UaE4nUmtEdfv1RQsJMOSpQ/mmclSxRjhBvkLJb01n8sMi
 BI1T5IA8oxRoHd2TWcfZESV0LcN8E1W0l5X1XX8QndkFD8PfffpOJASXObHYW3HLxbJyiJVtBjD
 Yq1ZL+FrbETK5PS6UnSJ0BJTfJR2YUNK8K3Jd5fYUzAKoYl6YRGMgxeR4+u3WJwisOwU3AXyIki
 7gmjTmxQ1uSv1wuXPt62bcSlcFv88jAUCUcj3NrgnOQpb11is6r7lKXrfoe1Q=
X-Received: by 2002:a05:600c:a09:b0:4bd:90cb:d5b6 with SMTP id
 5b1f17b1804b1-4bd9e0db92bmr85370585e9.26.1797588461012; 
 Fri, 18 Dec 2026 02:07:41 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda4aecf5dsm35714995e9.5.2026.12.18.02.07.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 02:07:40 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 18 Dec 2026 10:07:40 +0000
To: Max Fillinger <max@max-fillinger.net>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 6
X-Gerrit-Change-Id: Ia780b2e1d33d72fe2ff38bca6561198d29c8f53d
X-Gerrit-Change-Number: 2416
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2416?usp=email>
X-Gerrit-Commit: cdc1b5b24ee691b9a78f45d288fd62a383d6dd47
In-Reply-To: <gerrit.1796856616000.Ia780b2e1d33d72fe2ff38bca6561198d29c8f53d@gerrit.openvpn.net>
References: <gerrit.1796856616000.Ia780b2e1d33d72fe2ff38bca6561198d29c8f53d@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2ODU2NjE2MDAwLklhNzgwYjJlMWQzM2Q3MmZlMmZmMzhiY2E2NTYxMTk4ZDI5YzhmNTNkQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <4a5195914aa6ded92506cad029196e3b8ea60328-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xeUsN-000000002kO-3VpQ
Subject: [Openvpn-devel] [S] Change in openvpn[master]: Check that
 remote-cert-ku is parsed correctly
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
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com,
 max@max-fillinger.net
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============0695106851515483104=="
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0695106851515483104==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="G26U/QBeelo="; charset=UTF-8

--G26U/QBeelo=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2416?usp=3Demail )

Change subject: Check that remote-cert-ku i=
s parsed correctly
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E

Check that remote-cert-ku is parsed correctly

If an invalid remote=
-cert-ku was specified in the configuration, it
could lead to OpenVPN silen=
tly ignoring the option and accepting
remote certificates with any (or no) =
key usage bits=2E Replace the sscanf
call with strtoul and verify that the =
value makes sense=2E

Github: OpenVPN/openvpn/issues/1172
Reported-by: Lihe=
ng Ji <jiliheng0123@gmail=2Ecom>
Change-Id: Ia780b2e1d33d72fe2ff38bca656119=
8d29c8f53d
Signed-off-by: Max Fillinger <max@max-fillinger=2Enet>
Acked-by:=
 Razvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit URL: https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/2416
Message-Id: <20261216065746=2E12487-1-gert@greeni=
e=2Emuc=2Ede>
URL: https://lore=2Ekernel=2Eorg/openvpn-devel/20261216065746=
=2E12487-1-gert@greenie=2Emuc=2Ede
Signed-off-by: Gert Doering <gert@greeni=
e=2Emuc=2Ede>
---
M src/openvpn/options=2Ec
1 file changed, 10 insertions(+=
), 1 deletion(-)




diff --git a/src/openvpn/options=2Ec b/src/openvpn/opt=
ions=2Ec
index 05583c6=2E=2Ec8441f1 100644
--- a/src/openvpn/options=2Ec
++=
+ b/src/openvpn/options=2Ec
@@ -7399,7 +7399,16 @@
         size_t j;
     =
    for (j =3D 1; j < MAX_PARMS && p[j] !=3D NULL; ++j)
         {
-       =
     sscanf(p[j], "%x", &(options->remote_cert_ku[j - 1]));
+            ch=
ar *endptr =3D NULL;
+            unsigned long val =3D strtoul(p[j], &endp=
tr, 16);
+
+            /* The value should be one byte in hexadecimal=2E *=
/
+            if (val =3D=3D 0 || val > 255 || *endptr !=3D '\0')
+       =
     {
+                msg(msglevel, "Invalid remote-cert-ku: \"%s\"", p[j=
]);
+                goto err;
+            }
+            options->remote_=
cert_ku[j - 1] =3D (unsigned int)val;
         }
         if (j =3D=3D 1)
 =
        {

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/24=
16?usp=3Demail
To unsubscribe, or for help writing mail filters, visit http=
s://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: merged=

Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ia780b2e1d=
33d72fe2ff38bca6561198d29c8f53d
Gerrit-Change-Number: 2416
Gerrit-PatchSet:=
 6
Gerrit-Owner: Max Fillinger <max@max-fillinger=2Enet>
Gerrit-Reviewer: A=
rne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld=
 <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@m=
ailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=
=2Enet>

--G26U/QBeelo=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2416?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">Check that remote-cert-ku is parse=
d correctly<br><br>If an invalid remote-cert-ku was specified in the config=
uration, it<br>could lead to OpenVPN silently ignoring the option and accep=
ting<br>remote certificates with any (or no) key usage bits=2E Replace the =
sscanf<br>call with strtoul and verify that the value makes sense=2E<br><br=
>Github: OpenVPN/openvpn/issues/1172<br>Reported-by: Liheng Ji &lt;jiliheng=
0123@gmail=2Ecom&gt;<br>Change-Id: Ia780b2e1d33d72fe2ff38bca6561198d29c8f53=
d<br>Signed-off-by: Max Fillinger &lt;max@max-fillinger=2Enet&gt;<br>Acked-=
by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>Gerrit URL: https://ge=
rrit=2Eopenvpn=2Enet/c/openvpn/+/2416<br>Message-Id: &lt;20261216065746=2E1=
2487-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://lore=2Ekernel=2Eorg/open=
vpn-devel/20261216065746=2E12487-1-gert@greenie=2Emuc=2Ede<br>Signed-off-by=
: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M src/openvpn/opti=
ons=2Ec<br>1 file changed, 10 insertions(+), 1 deletion(-)<br><br></pre>
<p=
re style=3D"font-family: monospace,monospace; white-space: pre-wrap;"><span=
>diff --git a/src/openvpn/options=2Ec b/src/openvpn/options=2Ec</span><br><=
span>index 05583c6=2E=2Ec8441f1 100644</span><br><span>--- a/src/openvpn/op=
tions=2Ec</span><br><span>+++ b/src/openvpn/options=2Ec</span><br><span>@@ =
-7399,7 +7399,16 @@</span><br><span>         size_t j;</span><br><span>    =
     for (j =3D 1; j &lt; MAX_PARMS &amp;&amp; p[j] !=3D NULL; ++j)</span><=
br><span>         {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
          sscanf(p[j], &quot;%x&quot;, &amp;(options-&gt;remote_cert_ku[j -=
 1]));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            c=
har *endptr =3D NULL;</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+            unsigned long val =3D strtoul(p[j], &amp;endptr, 16);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+            /* The value should be one byte in=
 hexadecimal=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
           if (val =3D=3D 0 || val &gt; 255 || *endptr !=3D &#39;\0&#39;)</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+            {</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+                msg(msgleve=
l, &quot;Invalid remote-cert-ku: \&quot;%s\&quot;&quot;, p[j]);</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+                goto err;</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+            }</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+            options-&gt;remote_=
cert_ku[j - 1] =3D (unsigned int)val;</span><br><span>         }</span><br>=
<span>         if (j =3D=3D 1)</span><br><span>         {</span><br></pre><=
p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416=
?usp=3Demail">change 2416</a>=2E To unsubscribe, or for help writing mail f=
ilters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demai=
l">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailM=
essage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/=
ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c=
/openvpn/+/2416?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Chang=
e"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: merged <=
/div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div styl=
e=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none=
"> Gerrit-Change-Id: Ia780b2e1d33d72fe2ff38bca6561198d29c8f53d </div>
<div =
style=3D"display:none"> Gerrit-Change-Number: 2416 </div>
<div style=3D"dis=
play:none"> Gerrit-PatchSet: 6 </div>
<div style=3D"display:none"> Gerrit-O=
wner: Max Fillinger &lt;max@max-fillinger=2Enet&gt; </div>
<div style=3D"di=
splay:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&g=
t; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Frank Lichtenheld &=
lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-R=
eviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div sty=
le=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esou=
rceforge=2Enet&gt; </div>

</body></html>
--G26U/QBeelo=--


--===============0695106851515483104==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0695106851515483104==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0695106851515483104==--

