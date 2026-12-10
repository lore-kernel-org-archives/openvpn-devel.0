Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF549606A31A
	for <openvpn-devel@archiver.kernel.org>; Thu, 10 Dec 2026 10:57:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=HGW1hkpa;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=FR10Y6vO;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=XGvHd1J1;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=QKA7JtBT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fK2wZDmizWZycbEH8fFnQZUqhKVLuyZl5juj3PDgrp0=; b=HGW1hkpaMHexan1uoR9TpTrLYI
	C88IM7Brj9VflpQbTGKENoOLL9lCas9VHQz6n+hxyyWhNg7T1HBdxfZEkWlI8VHfC/mOUeIWH+/uZ
	jFuEiW3etGgclgDkkRq+mRLKJaystU3fA68EWeD4+3MVUkZJSB6s506nJB5jA7psT+8E=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xbbq2-000000001n2-2yrQ;
	Thu, 10 Dec 2026 10:57:26 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xbbq1-000000001mv-2jeN
 for openvpn-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 10:57:25 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=q2MVQkI9119u2AD/Dmz9NfEcKB+vEdqxzlyXHOUPpvk=; b=FR10Y6vOIfPZhNr1KrTWZtA9HW
 3ZzKNTR1slraqxQi1xwVSKSvKhR3YFi/QQ1J2mmjSC3OxMtqOGvYTfbwBHaLZuApcMRy/l61CTVfs
 K4Hz9fcyh2UAc63l9fmAkAlDvmTyqB0KGNhNDy2pyzDYHwugDKZf5Bj5Lv4N3bRwFqcc=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=q2MVQkI9119u2AD/Dmz9NfEcKB+vEdqxzlyXHOUPpvk=; b=XGvHd1J1xfAAVt3Hw22pjki3k7
 DNXKUWB0scZdm85e0ROPciN3p0tzHvNMXLdL3jNSwt4FuMJ97swlXMTHRptAGKDc5IMQDszQ2znMb
 wEd0bEENlJss4Y2PGTWkELit+mQIPXkvE8oEZb666k505stVYYRvPen7yBWZdxNbiz5Q=;
Received: from mail-wr1-f51.google.com ([209.85.221.51])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xbbpz-000000003lK-0EtL for openvpn-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 10:57:25 +0000
Received: by mail-wr1-f51.google.com with SMTP id
 ffacd0b85a97d-49412eb1474so1360156f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 10 Dec 2026 02:57:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796900236; x=1797505036; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=q2MVQkI9119u2AD/Dmz9NfEcKB+vEdqxzlyXHOUPpvk=;
 b=QKA7JtBTIV9g23pJRTwyijapgeX2j+x+JbJjUeyd0Z+ZEnkHhv0IEmy0CoHCmtF+wZ
 uEGx5ba0Jxk9N+TBslV+8UvQsppYElQZXYErEsU9/al2U06QEZDlOBDS3WkMAEi5CHRH
 VWCa4eNjdAj4CrcsH4SqsxTDu94oyStIaWdGnUsALekujxdHfJ8PFw6/42R+H6p+PW30
 Q9yHZK8jWy8X4lS/JN1aW8y3UqpcUYD3HCN4AjNNTg+Qz0yJdL/wLM2+Bju3KJQNlneJ
 uBgvfE1Un6XDHPM79sYlPsSW2g9OakPIfTxNrvvFMyrhaEBpRT8Em00p443f2A07gLYL
 7R5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796900236; x=1797505036;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=q2MVQkI9119u2AD/Dmz9NfEcKB+vEdqxzlyXHOUPpvk=;
 b=0PkjbtDE3LRqFUUP+0TlqE2wmFWG+z6dHpG/q2zbhGQ1438ZGh6oM++8pTfd5pdZuL
 UluUV/n96QahpS6ZrOvoTvbBe8z73HAqqtfWpFurSwvOl49Z7A51lS5QAk/NEtG0Oejk
 9JQ0wyryzVhAZ6N3u3J6SLc3MD0W+itAUVvDmf/rc4evCAGvUbRhB/rMevCbL0+0tOqL
 /l+qOtm8kziL0scY98/U2WaROsNMOjub6MOk1gqTgXF2h9/ef/KjhIiQgvKw56KxghkA
 vlI2+/0bXT7s/cTyQ1QqRtlwwzaab0lp5+CCyyt5FlW31O8i9XabK6xsD9MyxI0pGHtp
 XT7A==
X-Forwarded-Encrypted: i=1;
 AL+hErFZxgW+6EdxtnvQ7cLNmIbSgQmYHz4gPrSBnA/JmyeCzWzzROg0rx7tCgjhIUhHpbyciii/CKHshOxWNK9E@lists.sourceforge.net
X-Gm-Message-State: APuU4Z8bDHiFpljx3xup53KDanNJhiVnbGiTkJ6rrhElY4TdJaTKIVV9
 8CSFo/ZTLR53oJHpxo1iB+AB0sMiaM3oXEiT/AecJjM9AuHJJ15uPfWftvDhhCZ5dgHzTsVmwEA
 FTqNUSDgO8uW7pTOMv4ymhTUtBEu0bUxBHwNnH2HbO/cI1biVTj4PjDQ5ADBgMUAIabDY
X-Gm-Gg: AZFdTZf6uJ4yQfp5N7y1MsZut+3HFiv1G1OyYbgZOV93BzwF7QM/6A9GNXDdn+y/o6q
 DCk6x2Zxp25YDmpwSh1xRHJUcfmWqSo6jB6+3RtWzxgUXo8fIjtUD1b1MhmdzH+GI4HLw378Cg/
 u4tl8gfPvKvXyLii7cHipLX4NvjtvD0eqmppxNwOmP2m3Wba19MULEOXPIGDruvsBLngc1yk7SR
 NshGmEW2C+UwjPF/16KkZdwcCAfduN3WuWEjuzFoyJcIiNCNhCOYtEP+gPeMl2vOSY32Fzacydg
 qRCF+nJZeQAuqRVhnv+CRgChDiP9qyRgJLzwZwMsw8GsObEEh3AD47+x82keinq5AhHa2ysKC+t
 eBEaGf+crIRP+9F7v4kCvzQdxHMN9SoX3Xv3W1bluQu49n+g6hB27NgJdiXmSjVjdP5QjUxzHSJ
 NcDjs7+NqhcQG4YnfB/PCjUZ+mE0FYgncOAPWOS3x0jxCvb7TcmJUU4EFrWlG3G9zDQVrJ8ZARf
 R4B/RxzRcAWCo6A7Qn1Vaj6NE/NpAQnm1+7j5BehDkury8jJPSPrTqJNjtYt/lqyxPFbk6RXKKh
 hOVAZxU7M57dFwnbMSz1JizjwjSkRQAfDmfSw8u3mnkb/jVpB37LWfyfbiJP1LXyyoKomRWm7YE
 yMunfl9LyHbrSMk3Ywtee1WkjbYJZhQPyL2G645RFD/+mmg4wAvoRPYm5B1Q7oqM8bTDb3jGShc
 V/qJ+05fq1GPbSYMs=
X-Received: by 2002:a05:600c:c167:b0:4bc:4de:39bf with SMTP id
 5b1f17b1804b1-4bc0ed48430mr95962875e9.14.1796900236226; 
 Thu, 10 Dec 2026 02:57:16 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e0298aa84fsm12270447f8f.45.2026.12.10.02.57.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 02:57:15 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 10 Dec 2026 10:57:14 +0000
To: Max Fillinger <max@max-fillinger.net>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Ia780b2e1d33d72fe2ff38bca6561198d29c8f53d
X-Gerrit-Change-Number: 2416
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2416?usp=email>
X-Gerrit-Commit: 1ad4ac106c22b450f798b9accf7909ed84b243ac
X-Gerrit-Comment-Date: Thu, 10 Dec 2026 10:57:14 +0000
In-Reply-To: <gerrit.1796856616000.Ia780b2e1d33d72fe2ff38bca6561198d29c8f53d@gerrit.openvpn.net>
References: <gerrit.1796856616000.Ia780b2e1d33d72fe2ff38bca6561198d29c8f53d@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2ODU2NjE2MDAwLklhNzgwYjJlMWQzM2Q3MmZlMmZmMzhiY2E2NTYxMTk4ZDI5YzhmNTNkQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <0fbb1984ee43183a05a24db6999caa9735f57484-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xbbpz-000000003lK-0EtL
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: Check sscanf return
 values for remote-cert-ku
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
 openvpn-devel@lists.sourceforge.net, max@max-fillinger.net
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============3343476484854736074=="
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3343476484854736074==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="oouAzrb7wI4="; charset=UTF-8

--oouAzrb7wI4=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Max Fillinger=2E

R=C4=
=83zvan Cojocaru has posted comments on this change by Max Fillinger=2E ( h=
ttps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416?usp=3Demail )

Change subjec=
t: Check sscanf return values for remote-cert-ku
=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1:

(1 comment)

File src/=
openvpn/options=2Ec:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416/comme=
nt/d69093ca_fe5c439c?usp=3Demail :
PS1, Line 7401:             int ret =3D =
sscanf(p[j], "%x", &(options->remote_cert_ku[j - 1]));
> Is sscanf undefine=
d behavior if the hexadecimal value doesn't fit into an unsigned int? That'=
s horri [=E2=80=A6]
Not just the input size undefined behavior, something l=
ike `a0,88` parses as `a0`, with no error=2E

One alternative might be to u=
se `strtoul` and check that `*endptr =3D=3D '\0'`, but again, this is not t=
his patch's fault so maybe this is dwelling too much on it=2E



-- 
To vie=
w, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416?usp=3Demail
To uns=
ubscribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=
=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: op=
envpn
Gerrit-Branch: master
Gerrit-Change-Id: Ia780b2e1d33d72fe2ff38bca6561=
198d29c8f53d
Gerrit-Change-Number: 2416
Gerrit-PatchSet: 1
Gerrit-Owner: Ma=
x Fillinger <max@max-fillinger=2Enet>
Gerrit-Reviewer: Arne Schwabe <arne-o=
penvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbo=
x=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>=

Gerrit-Attention: Max Fillinger <max@max-fillinger=2Enet>
Gerrit-Attention=
: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Thu, 10 De=
c 2026 10:57:14 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: No
Comment=
-In-Reply-To: Max Fillinger <max@max-fillinger=2Enet>
Comment-In-Reply-To: =
R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>

--oouAzrb7wI4=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Max Fillinger=2E </p>
<p>R=C4=83zvan Co=
jocaru has posted comments on this change by Max Fillinger=2E</p><p><a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416?usp=3Demail">View Chang=
e</a></p><p>1 comment:</p><ul style=3D"list-style: none; padding: 0;"><li s=
tyle=3D"margin: 0; padding: 0;"><p>File src/openvpn/options=2Ec:</p><ul sty=
le=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0=
 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvp=
n=2Enet/c/openvpn/+/2416/comment/d69093ca_fe5c439c?usp=3Demail">Patch Set #=
1, Line 7401:</a> <code style=3D"font-family:monospace,monospace">         =
   int ret =3D sscanf(p[j], &quot;%x&quot;, &amp;(options-&gt;remote_cert_k=
u[j - 1]));</code></p><p><blockquote style=3D"border-left: 1px solid #aaa; =
margin: 10px 0; padding: 0 10px;">Is sscanf undefined behavior if the hexad=
ecimal value doesn&#39;t fit into an unsigned int? That&#39;s horri [=E2=80=
=A6]</blockquote></p><p class=3D"blocks" style=3D"white-space: pre-wrap; wo=
rd-wrap: break-word;">Not just the input size undefined behavior, something=
 like `a0,88` parses as `a0`, with no error=2E</p><p class=3D"blocks" style=
=3D"white-space: pre-wrap; word-wrap: break-word;">One alternative might be=
 to use `strtoul` and check that `*endptr =3D=3D &#39;\0&#39;`, but again, =
this is not this patch&#39;s fault so maybe this is dwelling too much on it=
=2E</p></li></ul></li></ul><p>To view, visit <a href=3D"https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/2416?usp=3Demail">change 2416</a>=2E To unsubscribe=
, or for help writing mail filters, visit <a href=3D"https://gerrit=2Eopenv=
pn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=
=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" it=
emtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416?usp=3Demail"/><meta itemprop=
=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display:none=
"> Gerrit-MessageType: comment </div>
<div style=3D"display:none"> Gerrit-P=
roject: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master <=
/div>
<div style=3D"display:none"> Gerrit-Change-Id: Ia780b2e1d33d72fe2ff38=
bca6561198d29c8f53d </div>
<div style=3D"display:none"> Gerrit-Change-Numbe=
r: 2416 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div =
style=3D"display:none"> Gerrit-Owner: Max Fillinger &lt;max@max-fillinger=
=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwab=
e &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Ge=
rrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<d=
iv style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=
=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attenti=
on: Max Fillinger &lt;max@max-fillinger=2Enet&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt=
; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: Thu, 10 Dec 2026=
 10:57:14 +0000 </div>
<div style=3D"display:none"> Gerrit-HasComments: Yes=
 </div>
<div style=3D"display:none"> Gerrit-Has-Labels: No </div>
<div styl=
e=3D"display:none"> Comment-In-Reply-To: Max Fillinger &lt;max@max-fillinge=
r=2Enet&gt; </div>
<div style=3D"display:none"> Comment-In-Reply-To: R=C4=
=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>

</body></html>
--oouAzrb7wI4=--


--===============3343476484854736074==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3343476484854736074==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3343476484854736074==--

