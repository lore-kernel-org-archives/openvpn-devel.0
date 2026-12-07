Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F1D7606A31F
	for <openvpn-devel@archiver.kernel.org>; Mon,  7 Dec 2026 08:13:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=DavghSFA;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=j5pMwDZk;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=UdMionxT;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=JEpq9wc6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=t3xdzxBfXFvkFXNT7Z/33MMHFe6mS2FOzPfkm39TlrI=; b=DavghSFA/bufZyfhrNPE19S8hR
	3DcyRLC92rtwqLYHabVwBJXyIAXnMZ7eF/ivSVGs19ycwy5AZVxWuH/XzkT2F2cQATeMzmfr9TfQm
	UmVKlUCk6Iqd7XC/xjgHZ1gDjWyEJdvErMBnSClxQINHhJJoUD/U1oDVvSewMmE1bQ20=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xaTqk-000000004OJ-0mVg;
	Mon, 07 Dec 2026 08:13:30 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xaTqj-000000004OC-2tfG
 for openvpn-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 08:13:29 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=VDNQTd0rN82jmm1Cgy9jfTOwNN7xQKl/2zo0Oy8ABXM=; b=j5pMwDZkLaY7hgbyMwM1ns5vK/
 IHJ8nNFdnsxSrbMymX6ev0xF9RIMkfoQsYwDuAAneLiYb/WHtacRzFo7rJ1BuuCdUV6SIQscexjpd
 ju1roDdLhXGIfXrctoOOlo+R5XhjvpPyW8HcX/+kdyxwS4OGxwQmN6rQUFfyOaa4KFWA=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=VDNQTd0rN82jmm1Cgy9jfTOwNN7xQKl/2zo0Oy8ABXM=; b=UdMionxT8AuB7EJ0//q1ZjsCuQ
 8CzkmddJcl8Rb/CFxSNeb9fQujwiUyXPoPup66lhYfhOXyUA/s2POPcwjscF7kAicJscPHpYxVGjK
 2XI7D/Smu0/fOIGPPFPBDIQP4h5YkTuFgQDJJl/2LocvBd1Ur/y1+YKHd3iqlYVoLeBI=;
Received: from mail-wm1-f51.google.com ([209.85.128.51])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xaTqf-000000002SV-0yM7 for openvpn-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 08:13:29 +0000
Received: by mail-wm1-f51.google.com with SMTP id
 5b1f17b1804b1-4a214c5c4c0so30670085e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 07 Dec 2026 00:13:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796631198; x=1797235998; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=VDNQTd0rN82jmm1Cgy9jfTOwNN7xQKl/2zo0Oy8ABXM=;
 b=JEpq9wc6eufgzV7F7RampK/eb6E4b2NKaYmycm777VCGwrgCzLFOdBGWfwkKX7Ex7R
 pi2srJ9/z4xf9YiVoku/pkwleI/kK/dHgO8Ehk8hYnucUlvL9lqadjyiwPkn4+2/aZ7A
 sfpjO8OG/JYljsELupEi9l2Pyz14FX4VnjIMKay6z9VqBgtiSJ4EP1ZnEDKgiz1BOrG9
 YmRv+/xZQUzDreT0pNjWRTt5/b4ic7ETUSX1JMMSEf8pqXtIlo00402Eu58iD1yWxnnb
 FGG8lVaigyJTdxvQoWM6MJSnB1skjFsmAVqQ2lmdD597s0csis5dxaQIsPdObAOhudFK
 PkRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796631198; x=1797235998;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=VDNQTd0rN82jmm1Cgy9jfTOwNN7xQKl/2zo0Oy8ABXM=;
 b=lCFTLpZzN+zwfF27WWDVxeEgZ6dM5q0gkgPdjpYk0hoacCfj6BUG+sDPU0zkIC3dmH
 j8WPssz8sygEvyxExt8dS5WPbd46yTai3IuZ8VStqbGhBsd6SiuW6k6bHaCixxY/qZqd
 OkCRsBkIT6oxHJkawbgECSgp/grSPjkjZHjSNQAqzaGdN5IHxPk6XnJgH+3YNsIoODnF
 U5QY8rtq1mFhWXZf05mYbg1BfskXruwvXE5bj8JiP9lAdzqO77dCapIjQiJ0w4U1HqF2
 5c4HUTqorGmIAkWgZekXxQAdYrTyYFT+j7M//yflQgXPou+EF2Un213sceH43EK/Hl4H
 55+w==
X-Forwarded-Encrypted: i=1;
 AL+hErEW1pYjl2MezfP1n3UDVe6X3sD7Anbzyl7ZCQ3SJaiRqydmyhkF5lGjztgJx+76bBmVJXlwkUj6CuOYZWWm@lists.sourceforge.net
X-Gm-Message-State: APuU4Z9gcrrYh5OjstaCljRUjaFtut275dMdvPxUamEtIb8b86A2OMys
 0WuRLJXhycnr8BqgIjg+JxDFZ13ztzMq03wzv7uUtghTpFO/f7srtSHPE8m9nsMzlp9SMz+oNr7
 l8bfAySKCLf9NXYX0uYG2+6Onh/XMVG5UResgmtXSI2ju4wkggZ+g9L2PQYy6c6+6IyIj
X-Gm-Gg: AZFdTZdr5NG17zRCsJCsIw4GDX4YYx8PRNRWsq7qYutZD5csfJ/g7SewMJS1plJ6/Hf
 mEM8aJVeO6/xz3foXg3OLnKq7J2XvibVgrvDBDgEEmq85rBvnKVh0tIvvk/SCukhYpi948un16Q
 /CYMSuERnzH1/ckEjcC/dEI+f0P3Y7HiSId9ANQ8DGT+OrY8RLmxeJUwyDnyTXcDU+Sh1dg/6BT
 2QrNOkghCG+PLF9LemJLXMJy4+NlEWcR5k8rJhX9OY4G5EWO4KxM2wDE7dveibbsFndlBzyrJIb
 NqPaA91+Ce4t3DBLzCr5yUt09jXmgflUybsIa4P9IdIHQF3hc1Gf7rIPsAKDP6SmKYUgQwVxlV7
 gek+mtQbggyeWbWS9eAphRfrXmDnEGm0wqIyLjTzrVFqobVSrqIz7LUCKQutKrH++pZgo4D9Szp
 ybbzA2chx1VA1MT6c/ksX6w40KaBbcy3RsWCoKrQLGH+LjUOg2a2r1d9fu1gUGvAd0bmLtseG0g
 CauX2l/0X8WG6MQnZdD/hR+rRvnSGZxPM9Ybb5B3QrlwTD8wzkOEc8soixbgjZSJxBU9yA+0BIE
 BvNmhx+2PI8CLdJ6MWjGRXu2YcR8MlfeIao3O1AxNx/ElwVhCshst0oaoXpdxhlyj/FmTnegDv4
 6ByhcOba8VetQg/zicJmul6qSv8DJ2m5fEzgKandAO8ay3E5+dyjBrnlmSE7TtsQYrQQenzI5gx
 xuV4JnKboUX5I3Yw==
X-Received: by 2002:a05:600c:8b11:b0:4a1:83f0:7c91 with SMTP id
 5b1f17b1804b1-4bbeb8d0fbamr181899935e9.18.1796631198419; 
 Mon, 07 Dec 2026 00:13:18 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbea285a26sm253250715e9.7.2026.12.07.00.13.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 00:13:17 -0800 (PST)
X-Google-Original-From: "Steffan Karger (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 7 Dec 2026 08:13:13 +0000
To: Lev Stipakov <lstipakov@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 33
X-Gerrit-Change-Id: I930d3789e0313aa0c3bc51ee5fd1d108343d59f0
X-Gerrit-Change-Number: 1744
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1744?usp=email>
X-Gerrit-Commit: 7da56043324dd216f273fd4668efcbdaf2324cb9
X-Gerrit-Comment-Date: Mon, 7 Dec 2026 08:13:13 +0000
In-Reply-To: <gerrit.1782719911000.I930d3789e0313aa0c3bc51ee5fd1d108343d59f0@gerrit.openvpn.net>
References: <gerrit.1782719911000.I930d3789e0313aa0c3bc51ee5fd1d108343d59f0@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyNzE5OTExMDAwLkk5MzBkMzc4OWUwMzEzYWEwYzNiYzUxZWU1ZmQxZDEwODM0M2Q1OWYwQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <4b61933487d37f3e4a4ff4473876c44b1b79c1cc-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xaTqf-000000002SV-0yM7
Subject: [Openvpn-devel] [L] Change in openvpn[master]: probe: Answer probe
 requests on the server (P_CONTROL_V2)
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Steffan Karger \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: steffan@karger.me, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, ralf@mandelbit.com, frank@lichtenheld.com,
 lstipakov@gmail.com
Cc: "Steffan Karger \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============5684365020854743865=="
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5684365020854743865==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="c8db1S19xh8="; charset=UTF-8

--c8db1S19xh8=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld, Lev =
Stipakov, Ralf Lici, R=C4=83zvan Cojocaru=2E

Steffan Karger has posted com=
ments on this change by Lev Stipakov=2E ( https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/1744?usp=3Demail )

Change subject: probe: Answer probe requests =
on the server (P_CONTROL_V2)
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E


Patch Set 33: Code-Review+2

(2 comments)

Patchset:

PS3=
3: 
Based on stare-at-code, basic testing, the green buildbots and the rath=
er small changes wrt earlier +1's, I think this is good to go in now=2E

Pl=
ease do keep in mind my last nit for future patches=2E


File src/openvpn/s=
sl_pkt=2Eh:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1744/comment/e0cafc=
5a_08a6b6d5?usp=3Demail :
PS31, Line 267:  * not have=2E It is to a probe r=
eply what tls_reset_standalone() is to a reset=2E
> Reworded as a P_CONTROL=
_V2 function, with the probe reply named only as its first caller=2E
Why is=
 it relevant in the comment of a generic function what it's first caller is=
? This seems more something for a commit message=2E

(I'm not going to hold=
 progress for this, but these comments will probably stick around for a lon=
g time=2E So it would be good if we could write future ones with that in mi=
nd=2E)



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/174=
4?usp=3Demail
To unsubscribe, or for help writing mail filters, visit https=
://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment=

Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I930d3789e=
0313aa0c3bc51ee5fd1d108343d59f0
Gerrit-Change-Number: 1744
Gerrit-PatchSet:=
 33
Gerrit-Owner: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-Reviewer: Arn=
e Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Ralf Lici <ralf@man=
delbit=2Ecom>
Gerrit-Reviewer: Steffan Karger <steffan@karger=2Eme>
Gerrit-=
CC: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-CC: R=C4=83zvan Cojo=
caru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=
=2Esourceforge=2Enet>
Gerrit-Attention: Ralf Lici <ralf@mandelbit=2Ecom>
Ge=
rrit-Attention: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-Attention: R=C4=
=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Attention: Arne Schwabe <ar=
ne-openvpn@rfc2549=2Eorg>
Gerrit-Attention: Frank Lichtenheld <frank@lichte=
nheld=2Ecom>
Gerrit-Comment-Date: Mon, 07 Dec 2026 08:13:13 +0000
Gerrit-Ha=
sComments: Yes
Gerrit-Has-Labels: Yes
Comment-In-Reply-To: Lev Stipakov <ls=
tipakov@gmail=2Ecom>
Comment-In-Reply-To: Steffan Karger <steffan@karger=2E=
me>

--c8db1S19xh8=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld, Lev Stipakov, Ralf L=
ici, R=C4=83zvan Cojocaru=2E </p>
<p>Steffan Karger has posted comments on =
this change by Lev Stipakov=2E</p><p>Patch set 33:<span style=3D"border-rad=
ius: 3px; display: inline-block; margin: 0 2px; padding: 4px;background-col=
or: #d4ffd4;">Code-Review +2</span></p><p><a href=3D"https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/1744?usp=3Demail">View Change</a></p><p>2 comments:</p=
><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; paddin=
g: 0;"><p>Patchset:</p><ul style=3D"list-style: none; padding: 0;"><li styl=
e=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a h=
ref=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1744?tab=3Dcomments&amp;u=
sp=3Demail">Patch Set #33:</a> </p><p class=3D"blocks" style=3D"white-space=
: pre-wrap; word-wrap: break-word;">Based on stare-at-code, basic testing, =
the green buildbots and the rather small changes wrt earlier +1&#39;s, I th=
ink this is good to go in now=2E</p><p class=3D"blocks" style=3D"white-spac=
e: pre-wrap; word-wrap: break-word;">Please do keep in mind my last nit for=
 future patches=2E</p></li></ul></li><li style=3D"margin: 0; padding: 0;"><=
p>File src/openvpn/ssl_pkt=2Eh:</p><ul style=3D"list-style: none; padding: =
0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom=
: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1744/comment/=
e0cafc5a_08a6b6d5?usp=3Demail">Patch Set #31, Line 267:</a> <code style=3D"=
font-family:monospace,monospace"> * not have=2E It is to a probe reply what=
 tls_reset_standalone() is to a reset=2E</code></p><p><blockquote style=3D"=
border-left: 1px solid #aaa; margin: 10px 0; padding: 0 10px;">Reworded as =
a P_CONTROL_V2 function, with the probe reply named only as its first calle=
r=2E</blockquote></p><p class=3D"blocks" style=3D"white-space: pre-wrap; wo=
rd-wrap: break-word;">Why is it relevant in the comment of a generic functi=
on what it&#39;s first caller is? This seems more something for a commit me=
ssage=2E</p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: =
break-word;">(I&#39;m not going to hold progress for this, but these commen=
ts will probably stick around for a long time=2E So it would be good if we =
could write future ones with that in mind=2E)</p></li></ul></li></ul><p>To =
view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1744?usp=
=3Demail">change 1744</a>=2E To unsubscribe, or for help writing mail filte=
rs, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">s=
ettings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessa=
ge"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/View=
Action"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/1744?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/>=
</div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment </di=
v>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=
=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"=
> Gerrit-Change-Id: I930d3789e0313aa0c3bc51ee5fd1d108343d59f0 </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Number: 1744 </div>
<div style=3D"disp=
lay:none"> Gerrit-PatchSet: 33 </div>
<div style=3D"display:none"> Gerrit-O=
wner: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div>
<div style=3D"displ=
ay:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; =
</div>
<div style=3D"display:none"> Gerrit-Reviewer: Ralf Lici &lt;ralf@man=
delbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Steff=
an Karger &lt;steffan@karger=2Eme&gt; </div>
<div style=3D"display:none"> G=
errit-CC: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div sty=
le=3D"display:none"> Gerrit-CC: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2E=
org&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;op=
envpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none=
"> Gerrit-Attention: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<div sty=
le=3D"display:none"> Gerrit-Attention: Lev Stipakov &lt;lstipakov@gmail=2Ec=
om&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: R=C4=83zvan Co=
jocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Ge=
rrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div=
 style=3D"display:none"> Gerrit-Attention: Frank Lichtenheld &lt;frank@lich=
tenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: =
Mon, 07 Dec 2026 08:13:13 +0000 </div>
<div style=3D"display:none"> Gerrit-=
HasComments: Yes </div>
<div style=3D"display:none"> Gerrit-Has-Labels: Yes=
 </div>
<div style=3D"display:none"> Comment-In-Reply-To: Lev Stipakov &lt;=
lstipakov@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Comment-In-Re=
ply-To: Steffan Karger &lt;steffan@karger=2Eme&gt; </div>

</body></html>
--c8db1S19xh8=--


--===============5684365020854743865==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5684365020854743865==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5684365020854743865==--

