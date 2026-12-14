Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08A54606A31D
	for <openvpn-devel@archiver.kernel.org>; Mon, 14 Dec 2026 18:14:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=JdOh0+Mx;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=ZJfQ6uEP;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=TgOfAauQ;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=SN1x6r5S
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fSp/afjsFnZpf1x0zMb8ws8B7ky4tub9oWKm9/XFHL8=; b=JdOh0+MxqrIu5uqXKyv3OLoY4D
	3Dpg5kkKqa3V9iOLLk4GdQqyRew44mL5CeQm1zuEP9rPbKAenA/t+CMwr6nwhtQQnR8GoHMBkgomh
	TA/tY30IO07RHzLIcjo5K0649LXAoRy5an42Q9A9PXQYY8k37lH+EHYE/ZqJTGkFbTV4=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdAYr-000000005S6-32Z4;
	Mon, 14 Dec 2026 18:14:09 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xdAYp-000000005Rq-3Z56
 for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 18:14:07 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=NqayQLEDoJylr5hJ36HdGYqE3nwK58Oinpc9OE15K+A=; b=ZJfQ6uEPi16RjfVcBRH59ocOX/
 mh7O/q+XfEwlIEpYCt5EBW52feo6g7holXSwa8lWx6fR1BreB91JI9NWrW69Aizq2p7ibN9mSHHZh
 LIk+TE5soV8TXnwGd0fyNIntCGCux+Omfl4+vXWsq3zdrnAW6IP8mbte1YWBkAtiQFGk=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=NqayQLEDoJylr5hJ36HdGYqE3nwK58Oinpc9OE15K+A=; b=TgOfAauQ/p56W3Q019LcucLING
 7MWvki6BUyS1xG4yWiGtQp+mz9ng/rhIIBHYIxkN9GtVWh8q5tkdUL73NHJhRnV+8/2WJxXBgY5Q+
 8re4aGqWPEbXfQdGdJHP+D07WMQyb3x8sT611iD9uYveB0qrG1SX+bJfYv6Ep1/NMazY=;
Received: from mail-wr1-f48.google.com ([209.85.221.48])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xdAYo-000000004lO-1jrP for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 18:14:07 +0000
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-4c84abcb549so2722726f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 14 Dec 2026 10:14:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797272040; x=1797876840; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=NqayQLEDoJylr5hJ36HdGYqE3nwK58Oinpc9OE15K+A=;
 b=SN1x6r5ScMNFHgyDvYFGx7HYdlQIX80RjiWpRNNjLbtpdTMCDelGDbMS6sGRCVz9tz
 avbZ3Tok35bZFJ25xw6ZMkI5e35HrvzewTGm9eqC6ibk4/6yArtI05A/tdCg+RaJT0/2
 p6yNAd0TW1mHKRzqp41l7lX0iq6CKrqRjFpny3cMxHYJzoCC26XIw9ORhsddR2XBrqrn
 L7p3ewYuqCWwgGo50wN5nPQUNp1clZejtGoJA0YnhDWVuQ8603C6IvWDr4K6CEHFRS69
 FwgypOUEnwuBxrvO9oy475Oo70OWdVxoIVmg32dA/nHuEuwZ14Zm/EqyHRcilx6FmzKb
 fOiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797272040; x=1797876840;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=NqayQLEDoJylr5hJ36HdGYqE3nwK58Oinpc9OE15K+A=;
 b=T5zVA4YTo46yv8aac+n5BJhN+0+M5PoNVxn/jvTdArBkHnbsS9oN/375TmezHtLt6x
 fUpUAfJPB2xGWQZspkXxb+PbSUeGQYBz7f0rqCCYCoDxyt8crzpejniC56GoCFu5IXta
 jZ5pXxlJEQ25wFcI5dsYrMi+eS4Mjhqgjy06hJSkcso8mtnNh4uiRs9DsW8C9PeMJJ+V
 a4Ez96t93q7myJXgLw1C53MDJn0vXwwXXalvVYirWCRDdL/Yt2v9FDca3Tt5IC7iEFoJ
 IW9iDnkPmpjwquNX7cgcgfz85H9vaqgi1BU4OKwDWUDjPGeDcWDCRwZ6ntnnoN+K7dCB
 GrVA==
X-Forwarded-Encrypted: i=1;
 AL+hErG9qk6MdL3vklUrGYcLBGdIjnomKL1ncZ6MHyFtQvyj9hyv2p4YH5MQ4ov1ECHlF44yK90J5IdZ9ZICK0mw@lists.sourceforge.net
X-Gm-Message-State: AB4q+uGyfASPWtmmshteClF+sl409Iw1Fl3rd1mGDLJWYXtG+OY6jJAy
 h7uci6xr78TeLiamllED6or7XUMT8ona78HrRUmvLZ/bJQznvxGDo9Rj86cU65dY30l2q2iPE8s
 M+vDbKP/tCcJi0jrZthtAWojOlNLBhRtry3imQ5qMZHA3fpMmBqw0MXy25qqNTWP3BYyOmv/5UW
 zZiQrZxg==
X-Gm-Gg: AZFdTZcU37vPmcqDrACpIA339/wHT1XusQoX0XLzl4HXYROiUE7wO4JLjQdVsJhqTH9
 ICFUKl5kB9C+n762L00WzhZWO8L92iHMWm0ngszVnx8b1go+o4g/8kssGksrQIRRj98R2VebbU6
 9OH3AbCwIaQu5TdygcCPIyBs54o7EYUqvA8GRApraD+hkacifV5jTXpC4jK11z6WTrSWdvjXmz4
 4wqFQcn2rDcBUuJpjFHQwa+xlue6RePuYHmmwrYbPokS3Ng3TvhMh7bhJ8aNeGDvRwwlMyYmlVf
 JN8FarMrqLiHt+/1AGfsZNvJrW2amiUoPYjcmC3i2uqyRax+m87cmvAPhcJl2j7NnwStHyaZBRa
 3MNZmHM6muML6DEJ73BaGwCH5wty3Q+rg0zGGNS/yaEqRGNcmJ8KNU7TzibADee1lzmfsLsGWeI
 qNiLD+YrkcslzMjMUkM3l83DyYnJ6q2ub1BUNFcHWHIPKgzm/XtX1V9/O+c+h/KPDtqo7nquX6t
 dd9cYQKCNx+RNZUGF4H4ROM6VGwMIn89TzspAYUqmyc9n2CbDYo/NA/a5gT7URo3tnOkP3tISo7
 3NXxdbpdeKkYKMYkKcNJDa9avXK/NJQkx8hFHppyThZ/49R/kngQHazfh029r/FqQEUoYxNF0EP
 lszv874j5TeiIVIdB+jyZC4ZciDXnO7YEG0PYhGM/7BmoyAp10q/kF7lZows0wud98Jtzn7m4zh
 sueJ8NUXIQJRM/ARYbhnIScjmPNsooGgdce0x3HGc=
X-Received: by 2002:a05:6000:2408:b0:48f:d7cd:a5af with SMTP id
 ffacd0b85a97d-4e4df4d0d61mr13575789f8f.0.1797272039565; 
 Mon, 14 Dec 2026 10:13:59 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64c20941asm11697274f8f.12.2026.12.14.10.13.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 10:13:59 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 14 Dec 2026 18:13:58 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I5d5781c81fbea73833a9bd6196c583fa18973a57
X-Gerrit-Change-Number: 2397
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2397?usp=email>
X-Gerrit-Commit: b75291f093591eb709e55d7b6e722e2eb0ea8e26
X-Gerrit-Comment-Date: Mon, 14 Dec 2026 18:13:58 +0000
In-Reply-To: <gerrit.1796240098000.I5d5781c81fbea73833a9bd6196c583fa18973a57@gerrit.openvpn.net>
References: <gerrit.1796240098000.I5d5781c81fbea73833a9bd6196c583fa18973a57@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MjQwMDk4MDAwLkk1ZDU3ODFjODFmYmVhNzM4MzNhOWJkNjE5NmM1ODNmYTE4OTczYTU3QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <ba6e507e23fb553a4517b9dd81b88c82e69d2a15-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xdAYo-000000004lO-1jrP
Subject: [Openvpn-devel] [S] Change in openvpn[master]: ssl: don't report a
 missing string length as success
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
Content-Type: multipart/mixed; boundary="===============3613873801949908522=="
X-Spam-Status: No, score=-3.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3613873801949908522==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="lc5nk1ORRao="; charset=UTF-8

--lc5nk1ORRao=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld=2E

R=
=C4=83zvan Cojocaru has posted comments on this change by R=C4=83zvan Cojoc=
aru=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2397?usp=3Demail )

Cha=
nge subject: ssl: don't report a missing string length as success
=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 2:

(2 comm=
ents)

File src/openvpn/ssl=2Ec:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2397/comment/3649c6ff_9db45b1d?usp=3Demail :
PS1, Line 1901:  * buf will =
stay at the current position or position + 2=2E If the header
> I would cla=
rify this whole paragraph a bit=2E [=E2=80=A6]
Done


https://gerrit=2Eopen=
vpn=2Enet/c/openvpn/+/2397/comment/f25c9ddb_c2010a4e?usp=3Demail :
PS1, Lin=
e 1912:     if (len < 1 || len > (int)capacity)
> I would create a own case=
 for `len =3D=3D 0`=2E [=E2=80=A6]
Done



-- 
To view, visit https://gerri=
t=2Eopenvpn=2Enet/c/openvpn/+/2397?usp=3Demail
To unsubscribe, or for help =
writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3De=
mail

Gerrit-MessageType: comment
Gerrit-Project: openvpn
Gerrit-Branch: ma=
ster
Gerrit-Change-Id: I5d5781c81fbea73833a9bd6196c583fa18973a57
Gerrit-Cha=
nge-Number: 2397
Gerrit-PatchSet: 2
Gerrit-Owner: R=C4=83zvan Cojocaru <raz=
vanc@mailbox=2Eorg>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eo=
rg>
Gerrit-Reviewer: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-CC:=
 openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: =
Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Attention: Frank Lichtenhe=
ld <frank@lichtenheld=2Ecom>
Gerrit-Comment-Date: Mon, 14 Dec 2026 18:13:58=
 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: No
Comment-In-Reply-To: F=
rank Lichtenheld <frank@lichtenheld=2Ecom>

--lc5nk1ORRao=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld=2E </p>
<p>R=C4=83zva=
n Cojocaru has posted comments on this change by R=C4=83zvan Cojocaru=2E</p=
><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2397?usp=3Demail"=
>View Change</a></p><p>2 comments:</p><ul style=3D"list-style: none; paddin=
g: 0;"><li style=3D"margin: 0; padding: 0;"><p>File src/openvpn/ssl=2Ec:</p=
><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; paddin=
g: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2397/comment/3649c6ff_9db45b1d?usp=3Demail">Pa=
tch Set #1, Line 1901:</a> <code style=3D"font-family:monospace,monospace">=
 * buf will stay at the current position or position + 2=2E If the header</=
code></p><p><blockquote style=3D"border-left: 1px solid #aaa; margin: 10px =
0; padding: 0 10px;">I would clarify this whole paragraph a bit=2E [=E2=80=
=A6]</blockquote></p><p class=3D"blocks" style=3D"white-space: pre-wrap; wo=
rd-wrap: break-word;">Done</p></li><li style=3D"margin: 0; padding: 0 0 0 1=
6px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2397/comment/f25c9ddb_c2010a4e?usp=3Demail">Patch Set #1=
, Line 1912:</a> <code style=3D"font-family:monospace,monospace">    if (le=
n &lt; 1 || len &gt; (int)capacity)</code></p><p><blockquote style=3D"borde=
r-left: 1px solid #aaa; margin: 10px 0; padding: 0 10px;">I would create a =
own case for `len =3D=3D 0`=2E [=E2=80=A6]</blockquote></p><p class=3D"bloc=
ks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Done</p></li></=
ul></li></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/2397?usp=3Demail">change 2397</a>=2E To unsubscribe, or for help =
writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/setti=
ngs?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schem=
a=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http:/=
/schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eo=
penvpn=2Enet/c/openvpn/+/2397?usp=3Demail"/><meta itemprop=3D"name" content=
=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Message=
Type: comment </div>
<div style=3D"display:none"> Gerrit-Project: openvpn <=
/div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=
=3D"display:none"> Gerrit-Change-Id: I5d5781c81fbea73833a9bd6196c583fa18973=
a57 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2397 </div>
<=
div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"display=
:none"> Gerrit-Owner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </=
div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-op=
envpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer=
: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"di=
splay:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=
=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwa=
be &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> G=
errit-Attention: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<=
div style=3D"display:none"> Gerrit-Comment-Date: Mon, 14 Dec 2026 18:13:58 =
+0000 </div>
<div style=3D"display:none"> Gerrit-HasComments: Yes </div>
<d=
iv style=3D"display:none"> Gerrit-Has-Labels: No </div>
<div style=3D"displ=
ay:none"> Comment-In-Reply-To: Frank Lichtenheld &lt;frank@lichtenheld=2Eco=
m&gt; </div>

</body></html>
--lc5nk1ORRao=--


--===============3613873801949908522==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3613873801949908522==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3613873801949908522==--

