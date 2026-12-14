Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37202606A321
	for <openvpn-devel@archiver.kernel.org>; Mon, 14 Dec 2026 18:27:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Ov/RTn8g;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=UvdxK6C0;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=iDOqFvLh;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=PsH3t3Mq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=E/WM8lPWHmFrlV/CxWVxyBsC6ZP6tiePtjcujphfzSc=; b=Ov/RTn8gU4CYoEHQqSNeQWKEek
	6p4DzuQsZh+zgqTqGUo0BEGIKeNFiRCm3Ugln1xQeJtFzliJG+8ST5tJiofM0sK+AqrtB55ocOHcF
	w22ZPaB+jh6sIbUly15AJ5B8PWY1QZCJxdKgJDveTRlSMMNkHH5kHt21VwyHB+5nUgdw=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdAls-0000000051O-2kDM;
	Mon, 14 Dec 2026 18:27:36 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xdAls-0000000051I-0Bks
 for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 18:27:36 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=0GZJs8XWN+84QnAXd6ouTdLr0QWTJ5Km3bLTW062LEY=; b=UvdxK6C0eTeTIFhMvpqM5yaPQ8
 fPE7ahgZ51X1ZInST5T2Cxd+wmSiDOk0RYr1OVPHmwfIScAHNLMXPCNm019R+l2glJtpPpisks99f
 ONvxAr1tMJk8mrro5c2JD45/Bn20uRzDxjSKg+nO7bnC35nhf5Etm1c1yGVuau3nVekY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=0GZJs8XWN+84QnAXd6ouTdLr0QWTJ5Km3bLTW062LEY=; b=iDOqFvLhcxcAqYVhaZ4GJs0S9f
 a1nrvzO2oT0bO9CFYZvMI6ee76cct1fzUdnLRxFsZeaNBwsAu47ILeknAxr5hilF+HUI9lsUEAsaX
 bwMQbdl2TpI8JzAb6+N3wHgE+FovJWFCxuQQ3EJeUwz77w/UVuyfjBq5oLl2eswgUl8s=;
Received: from mail-wr1-f44.google.com ([209.85.221.44])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xdAlr-000000006D2-1Pcp for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 18:27:35 +0000
Received: by mail-wr1-f44.google.com with SMTP id
 ffacd0b85a97d-4c84abcb7bdso2426982f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 14 Dec 2026 10:27:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797272849; x=1797877649; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=0GZJs8XWN+84QnAXd6ouTdLr0QWTJ5Km3bLTW062LEY=;
 b=PsH3t3MqYwNCvlRLn/kusXEPS20QOdST2TVNIRXRHluql1vucGQDBI7F/HXJFhLlvm
 sv/MZh+5wW/aX/K0+S0H45ixPC5XeEhCJ5kSv1uPebu6uuEqCNuH9oA9aOtpPaTF9aKP
 vS5+wakReG3+AN6QDbf+Bv47ORfR/sHRDAnAkwcqqIcqUPAAA5IMGOstHOQW2F/yRSu4
 vmtnto5yaazNB1E6hngmrL1GEhXnug9s/V+Rf9IXlETAu52J80ZFWzhHVOrZiX0AH4ns
 0evBBQOyxTLwI8xgUhgcI8TIPI+BxABsz2qSraMSALDWNxXkqUM1v0GV5Rgs78keefZ9
 isFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797272849; x=1797877649;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=0GZJs8XWN+84QnAXd6ouTdLr0QWTJ5Km3bLTW062LEY=;
 b=AbfUMi5aiy1AVarXhjYQIOnl8t9QaDgDRqcLlhgTsxBq8l0akr6l/+4Jpuv/HxuGSe
 3n9eJB7pHEEVPQTfZCCr8ckEjPwucAcQ8mUZYALhAlZUeCuftT6z6NtyMm1cgnsH2SGW
 P8pHK4qn4yFa+HyFEna6YYB6z95VrU3axalo0ufjyeI3AfvlJUET1qQs6m08d/DNIgIj
 bD6EBMPMrLYlEX+gcZ8QkdD9dBnlg11aFwVJOdMoQ6Rr8FIKcG0FpSELK5HvqBNQYm/t
 4v065p/l1351zqd71kTHghecGWuiUh0ECTAqnd3M5efB0ANMDjRK14EpJdWHY0Kb4MWv
 gAog==
X-Forwarded-Encrypted: i=1;
 AL+hErGjKz4CWNKxiDecPjMPcQ2WRhsMsPbZ3+L9hDF158v80H6j7ru7h+YygYZyZSRGbvkGN39VTFnNbyZwvmNi@lists.sourceforge.net
X-Gm-Message-State: AB4q+uEW1fpp+bfo0EaGlzIKjQuj6KsqNR+owlPmHq1A9rjRjlbfKxhW
 8+BotEQmhc5722t6GgJz+S1F0GneAEA/xHpxdBIOnXWuT9qk3Kmu+Ze/RnPeo8s4DCJ0mAnT1sk
 kMxqmsUCU+WthG8QYxmVk2XYrYqB+oJ8o8lHabturTlM1BKFaEL4NeAbajxnd1oKXL57i
X-Gm-Gg: AZFdTZcLepVRVecQR2QBL115p6SlOY3Wgj+QiD+gJ+tWJG0UmyyB62F+wbs9mtn82dL
 vCjD8YFLsPDNplpeftkQPI7vSPKDSlgCcEdC2fnjhcwzcmuybefYHtIMbP3EGnA8cMtjoe1JaXH
 ft2nra0/6YmCp9E+t/tjoXcpcgoqNLE984Tc2m+JTOC5SPVGadY85bHG3dCaLRN7qwLBqYDRLmi
 ud8GGB5tc3pBO26rwXVia3ayWuWOXraJmxZa9gSl0ZCo0YAIAKLoKBWvfEDhsl1dFiP3OlBnmit
 G5DUlGe2SQTUWusRAlFnGwf1xda/KToVoevhOcSzKDFtUGAqahaGz9FIrFyzAU7VnJBsW1ZWdOs
 W2EV2P62MbN+3hRjMV1+ov7XC/QFQUnsxcsTb52ugpdYmj3gcUgcarG7QB7k8yrT4Vh5hV4lWF8
 hLrjnAoZqnkcvu2TpaJE6m84qq41m9kOU3E57xWWW4LMo4FlTWA0mYxSX4yA0VhO/w4j3vV0avC
 O0kte3y20rOwOkMmQpavOh2DciwtScvlWPOitj0i0HP1dV0XftykFXv0N980zJu/NpgD57GdbaQ
 UBmL8pNqfG3t+W0petkcGDbv3lj2qq4aEL6VZ19mBX+njiE+KjyQIxcxXXClu9lIykpj//K8JIX
 0TZmtPy43j7L2JBHVf4fjoGwLvdV4NilsYvfkrLPR/lSVrIWcp6nmBQEtZjxHuH2jnDFhbipIXG
 tY4Ji61f+KMoVuW2BadkFo0aJQWcl6uV8v2T4r1RxFyDJM6dYaVrzjKTE0/AE=
X-Received: by 2002:a05:6000:40cf:b0:4cd:f74a:cc73 with SMTP id
 ffacd0b85a97d-4e558bd5184mr12820484f8f.45.1797272848181; 
 Mon, 14 Dec 2026 10:27:28 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64c6d9477sm11625611f8f.28.2026.12.14.10.27.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 10:27:27 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 14 Dec 2026 18:27:26 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I5b552e6bd00db911163f7a82a798271ff4bb94ee
X-Gerrit-Change-Number: 2402
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2402?usp=email>
X-Gerrit-Commit: 0c21576c26c595c4417d8645da5d1e3cb0bc8fcd
X-Gerrit-Comment-Date: Mon, 14 Dec 2026 18:27:26 +0000
In-Reply-To: <gerrit.1796289145000.I5b552e6bd00db911163f7a82a798271ff4bb94ee@gerrit.openvpn.net>
References: <gerrit.1796289145000.I5b552e6bd00db911163f7a82a798271ff4bb94ee@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2Mjg5MTQ1MDAwLkk1YjU1MmU2YmQwMGRiOTExMTYzZjdhODJhNzk4MjcxZmY0YmI5NGVlQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <d494aa881aa1653e1b6762b7e313d3edf64399c0-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xdAlr-000000006D2-1Pcp
Subject: [Openvpn-devel] [S] Change in openvpn[master]: socket: use an IPv4
 data socket for UDP over SOCKS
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
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============0891327833995564461=="
X-Spam-Status: No, score=-3.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0891327833995564461==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="SxTEHtN8svE="; charset=UTF-8

--SxTEHtN8svE=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld=2E

R=
=C4=83zvan Cojocaru has posted comments on this change by R=C4=83zvan Cojoc=
aru=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2402?usp=3Demail )

Cha=
nge subject: socket: use an IPv4 data socket for UDP over SOCKS
=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 2:

(2 comm=
ents)

Patchset:

PS1: 
> Can you explain a bit more in detail what case ex=
actly is broken? In the t_client tests we already h [=E2=80=A6]
It needs `-=
-proto udp` with an IPv6 address passed to --socks-proxy=2E For UDP with a =
SOCKS proxy, options=2Ec forces `AF_INET`, so a proxy given as a name resol=
ves to IPv4=2E TCP isn't affected=2E

As a client test, maybe something lik=
e:


```
--proto udp --remote <server IPv4> --socks-proxy <proxy IPv6 addre=
ss> 1080
```

with a proxy that supports `UDP ASSOCIATE`=2E

Added more inf=
o to the commit message=2E


Commit Message:

https://gerrit=2Eopenvpn=2Ene=
t/c/openvpn/+/2402/comment/fd937de5_2dcb76e2?usp=3Demail :
PS1, Line 9: SOC=
KS over UDP only handles IPv4: the relay address and the server
> "UDP over=
 SOCKS"?
Done



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvp=
n/+/2402?usp=3Demail
To unsubscribe, or for help writing mail filters, visi=
t https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: =
comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I5b=
552e6bd00db911163f7a82a798271ff4bb94ee
Gerrit-Change-Number: 2402
Gerrit-Pa=
tchSet: 2
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit=
-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank=
 Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-de=
vel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn=
@rfc2549=2Eorg>
Gerrit-Attention: Frank Lichtenheld <frank@lichtenheld=2Eco=
m>
Gerrit-Comment-Date: Mon, 14 Dec 2026 18:27:26 +0000
Gerrit-HasComments:=
 Yes
Gerrit-Has-Labels: No
Comment-In-Reply-To: Frank Lichtenheld <frank@li=
chtenheld=2Ecom>

--SxTEHtN8svE=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld=2E </p>
<p>R=C4=83zva=
n Cojocaru has posted comments on this change by R=C4=83zvan Cojocaru=2E</p=
><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2402?usp=3Demail"=
>View Change</a></p><p>2 comments:</p><ul style=3D"list-style: none; paddin=
g: 0;"><li style=3D"margin: 0; padding: 0;"><p>Patchset:</p><ul style=3D"li=
st-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;">=
<p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2402?tab=3Dcomments&amp;usp=3Demail">Patch Set #1:</a> </p><p><=
blockquote style=3D"border-left: 1px solid #aaa; margin: 10px 0; padding: 0=
 10px;">Can you explain a bit more in detail what case exactly is broken? I=
n the t_client tests we already h [=E2=80=A6]</blockquote></p><p class=3D"b=
locks" style=3D"white-space: pre-wrap; word-wrap: break-word;">It needs `--=
proto udp` with an IPv6 address passed to --socks-proxy=2E For UDP with a S=
OCKS proxy, options=2Ec forces `AF_INET`, so a proxy given as a name resolv=
es to IPv4=2E TCP isn&#39;t affected=2E</p><p class=3D"blocks" style=3D"whi=
te-space: pre-wrap; word-wrap: break-word;">As a client test, maybe somethi=
ng like:</p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: =
break-word;"><br>```<br>--proto udp --remote &lt;server IPv4&gt; --socks-pr=
oxy &lt;proxy IPv6 address&gt; 1080<br>```</p><p class=3D"blocks" style=3D"=
white-space: pre-wrap; word-wrap: break-word;">with a proxy that supports `=
UDP ASSOCIATE`=2E</p><p class=3D"blocks" style=3D"white-space: pre-wrap; wo=
rd-wrap: break-word;">Added more info to the commit message=2E</p></li></ul=
></li><li style=3D"margin: 0; padding: 0;"><p>Commit Message:</p><ul style=
=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 1=
6px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2402/comment/fd937de5_2dcb76e2?usp=3Demail">Patch Set #1=
, Line 9:</a> <code style=3D"font-family:monospace,monospace">SOCKS over UD=
P only handles IPv4: the relay address and the server</code></p><p><blockqu=
ote style=3D"border-left: 1px solid #aaa; margin: 10px 0; padding: 0 10px;"=
>&quot;UDP over SOCKS&quot;?</blockquote></p><p class=3D"blocks" style=3D"w=
hite-space: pre-wrap; word-wrap: break-word;">Done</p></li></ul></li></ul><=
p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2402=
?usp=3Demail">change 2402</a>=2E To unsubscribe, or for help writing mail f=
ilters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demai=
l">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailM=
essage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/=
ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c=
/openvpn/+/2402?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Chang=
e"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment =
</div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div sty=
le=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:non=
e"> Gerrit-Change-Id: I5b552e6bd00db911163f7a82a798271ff4bb94ee </div>
<div=
 style=3D"display:none"> Gerrit-Change-Number: 2402 </div>
<div style=3D"di=
splay:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-=
Owner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Frank Licht=
enheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> =
Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </=
div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-o=
penvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attenti=
on: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"=
display:none"> Gerrit-Comment-Date: Mon, 14 Dec 2026 18:27:26 +0000 </div>
=
<div style=3D"display:none"> Gerrit-HasComments: Yes </div>
<div style=3D"d=
isplay:none"> Gerrit-Has-Labels: No </div>
<div style=3D"display:none"> Com=
ment-In-Reply-To: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
=

</body></html>
--SxTEHtN8svE=--


--===============0891327833995564461==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0891327833995564461==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0891327833995564461==--

