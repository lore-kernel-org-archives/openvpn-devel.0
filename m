Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A128606A322
	for <openvpn-devel@archiver.kernel.org>; Sun, 27 Dec 2026 06:30:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=dse2sVoA;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=cKbCyTeq;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Tee3niVk;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=HpCOsbKU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zthbFPt7tzU6l8eu60R1Yuea0Ec66Fc5DLbEXRBpwRI=; b=dse2sVoAxp/yrPCS0vfsyr93DJ
	Vqf9Zz3Z5x5vg7m8fRnrQ3zrKZ3INjd0JARgj9rfSXhoPsMhlhSzPncfvbDsDB3k+5ULS6ORIOM40
	aVB44endHpAlR8ISkaJ0V4NSKj6dgryfAVvFwENmYIVnt6vx7nXF+Mq/NkS26b6BNFdg=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xhhle-000000005Pz-1WTw;
	Sun, 27 Dec 2026 06:30:06 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xhhld-000000005Pr-1vW0
 for openvpn-devel@lists.sourceforge.net;
 Sun, 27 Dec 2026 06:30:05 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Ea2vFd+205v+ymBefpjGcHBwt1H3OBYC0irtCMYe8H8=; b=cKbCyTeqnAhnjzmxBt64xm8YXu
 0+JRNLXWKRzRocAydHQf2Xb8W/JVhjRA0fa50J9krKagZLKOuYyKCh7THoFo57wJM1JuJUf8KUNUg
 1K/ZJih0TjfQGEURMz1272dj1H7EcUSKd4UmJKD7bpI6zruVYx6aLTMaeoxniTA7Kobc=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Ea2vFd+205v+ymBefpjGcHBwt1H3OBYC0irtCMYe8H8=; b=Tee3niVktoWNlqoyAq+kSE+nqM
 n7Vyn0eJB+oc6d6t0JknZqrno4ZJqWYw3otGmaxqp8yl3yoFK9/vr4fq7zJpFuhmJJqO7Dd340nOE
 6LrNJAo7YDOTIl4HLrKKl1yE4NycgKU8WeKfFkhsMbDcyFtnyw8sVZNQn9A+440alvwE=;
Received: from mail-wm1-f48.google.com ([209.85.128.48])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xhhlc-0000000028P-0pJL for openvpn-devel@lists.sourceforge.net;
 Sun, 27 Dec 2026 06:30:05 +0000
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4bd85564de9so31337465e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Sat, 26 Dec 2026 22:30:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798352998; x=1798957798; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Ea2vFd+205v+ymBefpjGcHBwt1H3OBYC0irtCMYe8H8=;
 b=HpCOsbKUMAfPKICo5E0VSTwkU3WrpXwO+DlIM981tFbjOGyFUtL+jIe2EPoAYUmMXY
 LUs4YZs0hZyPqzRkyqrsGG+56WFZTIPDp0oXcQzmpsDPmt4qJ1GzOFtYGOtrK8zdMJr+
 NU3NPXalueSXgGv/KIgSwtgnCrtprlVYlENb010RgeMcO5665o24FDnmvvNAdQKdXKBv
 hQw007N2pSHaH/ybfL9rDU/h0HLNuB5BgxRQTwuMgWKvEH61d+bCQ2NHDO7T79H9RB3V
 WKTpbr5M092uqjq8zSMxBeun/sKqLCzk6C5R0bReMe8KfmzyZYAd1qte8iGJiItOWvL7
 CP9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798352998; x=1798957798;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=Ea2vFd+205v+ymBefpjGcHBwt1H3OBYC0irtCMYe8H8=;
 b=OngqhAjEMysCMzs318IspObnA8liL0SbRiXYzxUy0SKH8tRGNreVbQ9mSDgL+NTwre
 8KSEwYlmIkGa4nxNdeP/XO/CA3q3CyGx8fXyPlyVAUHhadqZSMbf02h4yFGRUH5VKMJ+
 nlYBrMH1ZVpBzjBk0yR6pMR0p15ottG5ZhUcb45bM0UW2xFhCI9K/7mZJE2RyXWF1lEg
 84PgFtcJGwfvEz0tXoAfm+cbcImeKhgcyidDPyj1YWQVg/Z18H9MxJh/uR4hT6Ai26yF
 prUqjtezpliNbH+p5JURNcT1PHj/9i9vTIYjCf2yWLF6WggOPuaItgE+Ii9zOUguWT2N
 /qSw==
X-Gm-Message-State: AB4q+uGaRu3GksE8imLYKMq5/prdQX0v2EH7ldawxu4Mh57lbPnzB3jN
 E94+iPOHbysMxtSRWRI/zBtpAXHWUx6aFE0iGjRExqDQVsqKhhK6HCipY7+FNF3csoehtntWTpu
 xfQU9+XImz69OVW/Cp8SIBcxI0v97LsgxC7ZDj2vwOUw5VDaR7SLedLKkiVClH7RBgguKSArKqJ
 bomELVkQ==
X-Gm-Gg: AZFdTZdMzJ6XJXUGKOERJUm+JMgJfevBFGrMFWvvbknRp1O4Ym2IWqTC++hW63iJXno
 IgLNfmCOwo6ZM6F3ek7M/UH/Ks3NIqpNEIf73L9obZhp5SWIyX7lgfn3OgUYTsZwVVdi3/Y3BAk
 tJPOXb+/k/GOExfKsGHZZHjqt6dKGr978si7U8mc1R8H3pqk/xPJo6ItZYreGJaBL1D2M+pPjR6
 DUoyOh4/DS9CPY8N8xoANUmlEzqrbMRe68tCkha+t3qi5jmunI+TM68v5RrQpaLCuT5l+qjYB6j
 tfSeTWJ8AurnWIahkXncdHnpctK6dnntEbYk3fWp9t86x10tUSIfOXHB+xYIVGB76yChYS9x5Pa
 xhOW13pWk6tS6FCCXWBxzuC133kAQmuYnFBMtOw3eDe4SwDMId6zDedhQvMm7JBGxFfXIxLvs3A
 2NHPIl/7IDFlxWx0FrGl4OkDTnhyokS6t6XN2ZxUZWBM7Gdxs/TmqvE24A3nw3BZTD8uEAfRneR
 2bnBldENr9MB+hwQDhnvXhW/UdMR9E78f8JzdPlC+Fvh4HhOduVwwRxlxhLIEJGQdGIkNQmjFBL
 xxJVv9z2pg5xlgw6jmP9jQwI7G7DP6e6AEPMvtspOf3PjSA3/eJTRga3RQwnd1ZK556uexgxfw7
 5c3MSjYDaNZeN+XvAZERY/5nqoJTdaDKdyUvXgQ9N/IlkjAPzp2HE5hde+BB3xUAKNB6MCnSBtx
 JBfbyUqmPLwyxrJShM/M1ROWGTI0n6+3Acq1EvfQ==
X-Received: by 2002:a05:600c:3e0b:b0:4bd:d16d:70c0 with SMTP id
 5b1f17b1804b1-4bdd16d74d2mr261732285e9.1.1798352996946; 
 Sat, 26 Dec 2026 22:29:56 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f01653ea71sm33564175f8f.13.2026.12.26.22.29.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 22:29:56 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 27 Dec 2026 06:29:55 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I1c2e2a9cfe13ae7b32d1ed27a5faad00e60345fd
X-Gerrit-Change-Number: 2497
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2497?usp=email>
X-Gerrit-Commit: a2b4b21c210e0b62858d334a95d25774f55e0f06
X-Gerrit-Comment-Date: Sun, 27 Dec 2026 06:29:55 +0000
In-Reply-To: <gerrit.1798324426000.I1c2e2a9cfe13ae7b32d1ed27a5faad00e60345fd@gerrit.openvpn.net>
References: <gerrit.1798324426000.I1c2e2a9cfe13ae7b32d1ed27a5faad00e60345fd@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4MzI0NDI2MDAwLkkxYzJlMmE5Y2ZlMTNhZTdiMzJkMWVkMjdhNWZhYWQwMGU2MDM0NWZkQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <fa5c5ee4c99ab5dcbb083aec1f445be9a19e1093-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xhhlc-0000000028P-0pJL
Subject: [Openvpn-devel] [S] Change in openvpn[master]: ACC: ensure that
 base64 encoded ACC do not contain special characeters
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
Content-Type: multipart/mixed; boundary="===============1529930845479459053=="
X-Spam-Status: No, score=-4.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1529930845479459053==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="a4G/5hayOzA="; charset=UTF-8

--a4G/5hayOzA=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

R=C4=83zvan Cojocaru=
 has posted comments on this change by Arne Schwabe=2E ( https://gerrit=2Eo=
penvpn=2Enet/c/openvpn/+/2497?usp=3Demail )

Change subject: ACC: ensure th=
at base64 encoded ACC do not contain special characeters
=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 2: -Code-Review

(2 =
comments)

Patchset:

PS2: 
> I feel doing full base64 decode here is just =
not something that we really need when the receiver on  [=E2=80=A6]
Acknowl=
edged


PS2: 
Can the newline case actually happen? `extract_command_buffer=
()` already rejects CR/LF before we get to `receive_acc_message()`=2E

Also=
, typo in the subject: "characeters"=2E



-- 
To view, visit https://gerri=
t=2Eopenvpn=2Enet/c/openvpn/+/2497?usp=3Demail
To unsubscribe, or for help =
writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3De=
mail

Gerrit-MessageType: comment
Gerrit-Project: openvpn
Gerrit-Branch: ma=
ster
Gerrit-Change-Id: I1c2e2a9cfe13ae7b32d1ed27a5faad00e60345fd
Gerrit-Cha=
nge-Number: 2497
Gerrit-PatchSet: 2
Gerrit-Owner: Arne Schwabe <arne-openvp=
n@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eo=
rg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerr=
it-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date=
: Sun, 27 Dec 2026 06:29:55 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels=
: Yes
Comment-In-Reply-To: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Com=
ment-In-Reply-To: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>

--a4G/5hayOzA=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>R=C4=83zvan Cojocaru has post=
ed comments on this change by Arne Schwabe=2E</p><p>Patch set 2:<span style=
=3D"border-radius: 3px; display: inline-block; margin: 0 2px; padding: 4px;=
background-color: #ddd;">-Code-Review</span></p><p><a href=3D"https://gerri=
t=2Eopenvpn=2Enet/c/openvpn/+/2497?usp=3Demail">View Change</a></p><p>2 com=
ments:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: =
0; padding: 0;"><p>Patchset:</p><ul style=3D"list-style: none; padding: 0;"=
><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4=
px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2497?tab=3Dcomme=
nts&amp;usp=3Demail">Patch Set #2:</a> </p><p><blockquote style=3D"border-l=
eft: 1px solid #aaa; margin: 10px 0; padding: 0 10px;">I feel doing full ba=
se64 decode here is just not something that we really need when the receive=
r on  [=E2=80=A6]</blockquote></p><p class=3D"blocks" style=3D"white-space:=
 pre-wrap; word-wrap: break-word;">Acknowledged</p></li><li style=3D"margin=
: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"http=
s://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2497?tab=3Dcomments&amp;usp=3Demail"=
>Patch Set #2:</a> </p><p class=3D"blocks" style=3D"white-space: pre-wrap; =
word-wrap: break-word;">Can the newline case actually happen? `extract_comm=
and_buffer()` already rejects CR/LF before we get to `receive_acc_message()=
`=2E</p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: brea=
k-word;">Also, typo in the subject: &quot;characeters&quot;=2E</p></li></ul=
></li></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/op=
envpn/+/2497?usp=3Demail">change 2497</a>=2E To unsubscribe, or for help wr=
iting mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/setting=
s?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=
=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://=
schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/2497?usp=3Demail"/><meta itemprop=3D"name" content=
=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Message=
Type: comment </div>
<div style=3D"display:none"> Gerrit-Project: openvpn <=
/div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=
=3D"display:none"> Gerrit-Change-Id: I1c2e2a9cfe13ae7b32d1ed27a5faad00e6034=
5fd </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2497 </div>
<=
div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"display=
:none"> Gerrit-Owner: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div=
>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;ra=
zvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: open=
vpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=
=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: Sun, 27=
 Dec 2026 06:29:55 +0000 </div>
<div style=3D"display:none"> Gerrit-HasComm=
ents: Yes </div>
<div style=3D"display:none"> Gerrit-Has-Labels: Yes </div>=

<div style=3D"display:none"> Comment-In-Reply-To: R=C4=83zvan Cojocaru &lt=
;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Comment-In-R=
eply-To: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></h=
tml>
--a4G/5hayOzA=--


--===============1529930845479459053==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1529930845479459053==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1529930845479459053==--

