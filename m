Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C9EA606A31A
	for <openvpn-devel@archiver.kernel.org>; Sun, 27 Dec 2026 16:57:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=YfnpH+rf;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=OQ72zBIX;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=cnTzTEIz;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=VUwpKYdl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KeK9WOSpt+BMQsjYJ25mjSN6qONsJY95+RpuZ3tH0PQ=; b=YfnpH+rfxCfBfn5oZqsyYVqsju
	1dV4Zlm/UpNDtcS6pM6Q26kK8379tDKFIKVyCbSoPQyGN86l3oWQvpccu21Wf485RQjgGRFI+fw/E
	W+DUTZSei+hsK5PMzLaCewkqcpZBJvayaV/utvJU31i/wdO2vQuCFyiiX8LuPzFKyD2o=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xhrYx-000000002UA-2pVi;
	Sun, 27 Dec 2026 16:57:39 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xhrYv-000000002U4-3Kef
 for openvpn-devel@lists.sourceforge.net;
 Sun, 27 Dec 2026 16:57:37 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=57dXRUIuCSbPG8dfCuMRtcWlBf5671acLo/uUy+7lcs=; b=OQ72zBIXjE7s3sT8BX9b3HWvvE
 OamD+LTbZqux24R7fsUbC8liMJrfpMyoC9+NUThdIvgzp4p84hUVhDaHNpQTgbUH+q+mCfCcU4TSq
 nk5TbTejPjvUIncE3IQn+S2YKtwmyNjH48HUIScXBABs6gjRGTiZ0BGrdZiv+YuUM1yQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=57dXRUIuCSbPG8dfCuMRtcWlBf5671acLo/uUy+7lcs=; b=cnTzTEIzWJ7YddDXNDnHUndWZE
 rC1ITogWfHotcwxoBY4qotz+d8mtKuZykvre41a1S8XTFXjL1OE9chhlR0GqIVUHTlHmqQlx/Fg74
 tZhYGrDQMb++ESic+gB+jnYeM5+DdRfOONnvtyw4hj6m4dngTE2r/zEA2sZnNrpiI/eI=;
Received: from mail-wm1-f44.google.com ([209.85.128.44])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xhrYu-000000000mv-2Cz3 for openvpn-devel@lists.sourceforge.net;
 Sun, 27 Dec 2026 16:57:37 +0000
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4bdb38d83adso33168655e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 27 Dec 2026 08:57:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798390650; x=1798995450; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=57dXRUIuCSbPG8dfCuMRtcWlBf5671acLo/uUy+7lcs=;
 b=VUwpKYdl4I/0fSLx4LYJJQYCvy9rzWeVqvx3kGNAO8F3oYEAHkxLxr+8fNsupCLHGr
 i9m2VK1FTpFYu982GNL/j5MBur8Y7T0oNc/siWWt5xtm/gG4d8ii3P4xx504rhN9EcHy
 AQLnMuGWFRtibcEhyxIx/Z+ly2dijysuSp5VEWr4zXxd3jN4wTISF/tchNUmON5tjJr4
 a+OpSZCszEKJKz8qor/DVAgGeUU0/jCiW3F4qxCfuo5Mq7erosXVlArrR/OZIZqesol6
 Dn+rVifLlSgHy48yhKCf45VqjDEpTHn2lQkfuliiJaDCBsOJFjdb8y3vWqZ8C4f7fj2/
 08SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798390650; x=1798995450;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=57dXRUIuCSbPG8dfCuMRtcWlBf5671acLo/uUy+7lcs=;
 b=LzSxG/ah363hvca7VRv/yha8S94sREc4CYeLiQoileNVpsOaWEEyN8QoKbCZ+VtQuW
 Rnl75rl7gkmkjJiMYoh1GXHzGxBjyhNhayMwx1NqYEAJEGbAajvjS87WOxIzVwtQhcLZ
 GMqM4oNrFs1oVBLtJjbisQbESwqcVPWfBLFeOtz43Dv/xAcAQa/26Yq8BqR8E0SZZDoZ
 b8DrngvTljRUi9SQiNMG84JMRBNlB2LQI5BsjAcaQ2bEuGpjSUvkl6XftH6fVilvVCX7
 pLDbyW6tJyKp/u6FbtB8aMziMGIIrmGoK1FoMp7HhfZ7PBXWrlT2Otb/ktgSkWfbHkvX
 Sdww==
X-Forwarded-Encrypted: i=1;
 AL+hErHXkEKs+kesCTBwPz2ZmRIvb+/bVDDIaaa37RlcDAVYeRd/NNqe6hra/zzV4QMdLhFaSy33fM7Nf5xZxGhI@lists.sourceforge.net
X-Gm-Message-State: AB4q+uGSbUWg3ieYY7hRSE7HNeTIg4l50eTZ+knQxVjvntqbVg1WzkZy
 k8T0g/+BFfuGMAd+1locXrbpdfn4xwQbCifwu2tlscR8QKdBlgDkU/egRFuFSPrV4HIZ7H8lZRZ
 GBECebdc0ZTfzQvB3BPjGj7711W8G9hlYgCuVVzWXOrUN0KAmAWwPFBj+fIgboPrF9aqo0X3/Xo
 pkjIP2qw==
X-Gm-Gg: AZFdTZfjviMwhctwrTvzj05EiyLWOdSQFjOVhDYDOSR8Xmm4odBdwmxWvKAabFSsOri
 sKMx2ibXOWJ5+fgceonUePwGqc3n9G3cnk+f72BXKPFrFZEDYTa16FFzkjdmGGlLmbOBPJ7IaFC
 cWjcsqBc/lghKtVkOIuR22wvTB0MwyFd7EjENzHoFJ0WSvnlqcN2A7FPz2FYu6kq+MTxIe9Qf5m
 +z68dVj/FFPzNr9nSuYfKgTbhWPzAvHn1kd1JXSt3mBHRIEdWqLYt5m06gm8nukAWx+Vka32txB
 3K6+CDRi7xYLlpovLvyUaf8dp3gYAafwoZSd4uwKzepA2hJKo9FcVU0bQEN7Jhtc835S60biMjk
 rJuhQ6sGdFkrGkEjoXWWdBJGVeXlNgDqLCBroPXY5NYdIqICBsbJbwDKihyjZV5+8oi3YLJKSRq
 s8n82eyJxxZqCw9AFQ3BLLqvQzfi3Pqm+w4xhWcvUYhRyjnOYdDhIHG2zoc1ZsHlVeUw2pJU3cU
 PhwggQ+dNSfs7G4SJGL3542kqpbldYygNO9X9pRRi8jEHbDnSIMDbslffosp7CZueA8M0ECFIgH
 eJGE04RGaz/9UVlJBSjgRSeKH4adrDOQ5IJpnNIJcG5O1J6xa0pvD8adyGTwDxyeRGiyDSuJ2Fu
 kXxzhRKm5uzsXz//6uPoNjWMAyYELaydoNiJygi0gbRgcgAOWSnAfb/vB04s0a6S0gSV6ubZ36H
 Xnxqw5V4DvE1dGv5T4RpNEb440kw1G2eNJT8pv6g==
X-Received: by 2002:a05:600c:3b92:b0:4bd:d10f:feee with SMTP id
 5b1f17b1804b1-4bdd10fffd6mr321681825e9.31.1798390649458; 
 Sun, 27 Dec 2026 08:57:29 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2f8c51sm655212565e9.6.2026.12.27.08.57.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 08:57:29 -0800 (PST)
X-Google-Original-From: "Marek Zarychta (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 27 Dec 2026 16:57:28 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 4
X-Gerrit-Change-Id: I28d8c43c6c343df6778236e7285826f033f103c2
X-Gerrit-Change-Number: 2474
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2474?usp=email>
X-Gerrit-Commit: 1a42ab9d9b90e32c2f658098083093577671f753
X-Gerrit-Comment-Date: Sun, 27 Dec 2026 16:57:28 +0000
In-Reply-To: <gerrit.1798135342000.I28d8c43c6c343df6778236e7285826f033f103c2@gerrit.openvpn.net>
References: <gerrit.1798135342000.I28d8c43c6c343df6778236e7285826f033f103c2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4MTM1MzQyMDAwLkkyOGQ4YzQzYzZjMzQzZGY2Nzc4MjM2ZTcyODU4MjZmMDMzZjEwM2MyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <a1cc5929069ecd8e6dab514a18f041b9bf1dc98a-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xhrYu-000000000mv-2Cz3
Subject: [Openvpn-devel] [S] Change in openvpn[master]: Add --ifconfig-table
 option
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Marek Zarychta \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: zarychtam@plan-b.pwste.edu.pl, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, gert@greenie.muc.de
Cc: "Marek Zarychta \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============7056974478087426313=="
X-Spam-Status: No, score=-3.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7056974478087426313==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="aar5afymvuA="; charset=UTF-8

--aar5afymvuA=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Gert Doering=2E

Marek =
Zarychta has posted comments on this change by Marek Zarychta=2E ( https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2474?usp=3Demail )

Change subject: Add =
--ifconfig-table option
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E


Patch Set 4:

(1 comment)

File doc/man-sections/vpn-network-op=
tions=2Erst:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2474/comment/71b01=
c43_a607f9fe?usp=3Demail :
PS4, Line 311:   FIB (0), regardless of the FIB =
OpenVPN runs in=2E
> with the new NET_ROUTE_TABLE_DEFAULT handling, I would=
 reword this slightly - it's technically corre [=E2=80=A6]
What about such =
a change to lines 310-311 ?

"If not set, the tunnel interface FIB assignme=
nt will be left to the OS"

Now, the default is FIB 0, but perhaps newborn =
interfaces should follow the parent process's current FIB? It might change =
in the future, IMHO=2E



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet=
/c/openvpn/+/2474?usp=3Demail
To unsubscribe, or for help writing mail filt=
ers, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-Mess=
ageType: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Chang=
e-Id: I28d8c43c6c343df6778236e7285826f033f103c2
Gerrit-Change-Number: 2474
=
Gerrit-PatchSet: 4
Gerrit-Owner: Marek Zarychta <zarychtam@plan-b=2Epwste=
=2Eedu=2Epl>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Ger=
rit-Reviewer: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-Reviewer: Marek=
 Zarychta <zarychtam@plan-b=2Epwste=2Eedu=2Epl>
Gerrit-CC: openvpn-devel <o=
penvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arn=
e-openvpn@rfc2549=2Eorg>
Gerrit-Attention: Gert Doering <gert@greenie=2Emuc=
=2Ede>
Gerrit-Comment-Date: Sun, 27 Dec 2026 16:57:28 +0000
Gerrit-HasComme=
nts: Yes
Gerrit-Has-Labels: No
Comment-In-Reply-To: Gert Doering <gert@gree=
nie=2Emuc=2Ede>

--aar5afymvuA=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Gert Doering=2E </p>
<p>Marek Zarychta =
has posted comments on this change by Marek Zarychta=2E</p><p><a href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2474?usp=3Demail">View Change</a><=
/p><p>1 comment:</p><ul style=3D"list-style: none; padding: 0;"><li style=
=3D"margin: 0; padding: 0;"><p>File doc/man-sections/vpn-network-options=2E=
rst:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0;=
 padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2474/comment/71b01c43_a607f9fe?usp=3Dema=
il">Patch Set #4, Line 311:</a> <code style=3D"font-family:monospace,monosp=
ace">  FIB (0), regardless of the FIB OpenVPN runs in=2E</code></p><p><bloc=
kquote style=3D"border-left: 1px solid #aaa; margin: 10px 0; padding: 0 10p=
x;">with the new NET_ROUTE_TABLE_DEFAULT handling, I would reword this slig=
htly - it&#39;s technically corre [=E2=80=A6]</blockquote></p><p class=3D"b=
locks" style=3D"white-space: pre-wrap; word-wrap: break-word;">What about s=
uch a change to lines 310-311 ?</p><p class=3D"blocks" style=3D"white-space=
: pre-wrap; word-wrap: break-word;">&quot;If not set, the tunnel interface =
FIB assignment will be left to the OS&quot;</p><p class=3D"blocks" style=3D=
"white-space: pre-wrap; word-wrap: break-word;">Now, the default is FIB 0, =
but perhaps newborn interfaces should follow the parent process&#39;s curre=
nt FIB? It might change in the future, IMHO=2E</p></li></ul></li></ul><p>To=
 view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2474?usp=
=3Demail">change 2474</a>=2E To unsubscribe, or for help writing mail filte=
rs, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">s=
ettings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessa=
ge"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/View=
Action"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2474?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/>=
</div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment </di=
v>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=
=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"=
> Gerrit-Change-Id: I28d8c43c6c343df6778236e7285826f033f103c2 </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Number: 2474 </div>
<div style=3D"disp=
lay:none"> Gerrit-PatchSet: 4 </div>
<div style=3D"display:none"> Gerrit-Ow=
ner: Marek Zarychta &lt;zarychtam@plan-b=2Epwste=2Eedu=2Epl&gt; </div>
<div=
 style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc=
2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Gert Do=
ering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> G=
errit-Reviewer: Marek Zarychta &lt;zarychtam@plan-b=2Epwste=2Eedu=2Epl&gt; =
</div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-de=
vel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerri=
t-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div st=
yle=3D"display:none"> Gerrit-Attention: Gert Doering &lt;gert@greenie=2Emuc=
=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: Sun, 27 =
Dec 2026 16:57:28 +0000 </div>
<div style=3D"display:none"> Gerrit-HasComme=
nts: Yes </div>
<div style=3D"display:none"> Gerrit-Has-Labels: No </div>
<=
div style=3D"display:none"> Comment-In-Reply-To: Gert Doering &lt;gert@gree=
nie=2Emuc=2Ede&gt; </div>

</body></html>
--aar5afymvuA=--


--===============7056974478087426313==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7056974478087426313==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7056974478087426313==--

