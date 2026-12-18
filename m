Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF244606A683
	for <openvpn-devel@archiver.kernel.org>; Fri, 18 Dec 2026 15:28:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=I24leCuc;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=JpWWg7rQ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=CG3SZKDK;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=UIHQURe3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=emSOAbIq07DY4CI1sCGcWB8JknulM9J6EEbyQ0fdQVA=; b=I24leCucrSdys7YlSAAzJdfiM+
	7qncFdJJYGs7NuIP/1M3LwaYKaPLPn/RgoEy84sGMQ37r0YZUNam3M/1GqO/CkxXbaK+XwWJBwT5f
	vv1PyMtBd3VTnD3c1M5/D8TgRp/CSAp/2lDy6fa/kY1ZLqtlFl5c4wayGEVi7OFc/9tk=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xeZsH-000000000nC-28uP;
	Fri, 18 Dec 2026 15:28:01 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xeZsG-000000000n3-39f6
 for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 15:28:00 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=JCo3zD/+JqRrQg3lLpBeSOwnJPqp9KY3ZX6KXjTD3zA=; b=JpWWg7rQJlvI9g0v+drFL+2gmI
 tpTVOarRkczgu1+aOUdwqSFbiHYq9Nl9ITQ6NG3P3eUtT+ZyGZiDwP1bhdLhGwhlwzHFU87VNvkDo
 BZQs0U9KnFKmmJAPt7dvMh0dtHJZ9wlacwbfivI0Gp08xgnhbM+eFJVWa5P/4BbqwetA=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=JCo3zD/+JqRrQg3lLpBeSOwnJPqp9KY3ZX6KXjTD3zA=; b=CG3SZKDKA+fuZ/XoqGW/hnVMjM
 T8LXQPEejMBp8d15yYJ8ObiaOrogJnzIsCshUUUqmM3sZ82y4eJ8lMQHa0W4yNVASl1357wIME8Lr
 EAYNDkbCq0Nt2eXJ6cwolWHkghjwlXUGpkbonomBSVPyHgLaTRM44UUEnnEtlEKzAtv0=;
Received: from mail-wm1-f42.google.com ([209.85.128.42])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xeZsG-000000007lQ-0PLv for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 15:28:00 +0000
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4bc37c1b6deso19737805e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 18 Dec 2026 07:27:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797607673; x=1798212473; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=JCo3zD/+JqRrQg3lLpBeSOwnJPqp9KY3ZX6KXjTD3zA=;
 b=UIHQURe3+dcLKMZU+CJHg+FZeEBtdS/hJkX4882vm/Up3AGBBrFlNdHOSbsTyR/0Ca
 dk+LFY4P8UxY2AGX98fYZkrz6SzZyvbwzuu4f80nREXVjGqWZcMCNB7AW4bV4hSMtr2B
 M2bGdjcFqiv4SriPrqU42158+r/t+UHYEQVS9udeR4GvrwVKtd+cjVR8TYDzGT/LZXLU
 ubYevxYjMNQk10wBQCC65pthyOAXWyeSKKc0h75VsCHir+LEsHufbpC9vfh0+sEUkKJl
 Mphn22tkMWTBqpzhyChptJpIAK2X5fqPx+UoghQV6/kDOv4Iou7e/Xkqv3BYxvHLweJR
 d2hQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797607673; x=1798212473;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=JCo3zD/+JqRrQg3lLpBeSOwnJPqp9KY3ZX6KXjTD3zA=;
 b=G3BYODF+skQzT/DDDWiJFVwBa5r0wIi7zZsn8kY8gKUT27JDAIpLYl8QXydOFQSNGA
 vHXJFEM2Xml6P+KpctPrqS8bOePwwxpOumk5WXUKIt/1Tt3V037OeYE+eF0mTOGpC7a+
 8YmDCNN3C5Ne86vkHokisy0r7T8PMYPJRPwNBUbwV9reNij5xHfZ9F6+Uy2Snf4TiETA
 EE/bgvhwKbPMA7SKOoSwB/H5blohvBYmmC7MVESi8DKko0P94wDZO1ZDw1rSEzEzXrdi
 Nxk9d0Zb4trEslxABbLM/SK2McJuZKPBiRruvkGgjpfeQXTUSnupwqJSNTSojlOnUy14
 bFKg==
X-Forwarded-Encrypted: i=1;
 AL+hErHtxXvzpeRGXh6Ix7xTl2cqXg+MgopgQbTEAhsgSGpuBykSJwqXdU2KVdcAAyC1Cfzq/DUssjfzA4BGcQQl@lists.sourceforge.net
X-Gm-Message-State: AB4q+uHr0adnaxceDMIsemlM9hadBmFVhFXEn/xLC0v8P3Wd4XpSl46Z
 QkoXoQwJmwX68md5iH905pRWdsqVhsng1A6lBONNEYdl8OQFZ6JDIIr2IMiqZgyqwZgxRMWxCgq
 BL43umJPT8Dq/u/W7NTAD0BGeloHCibtsCQZj2GzZ8KkQuzGjd/F5q3gJCJQqY1GeqmUu
X-Gm-Gg: AZFdTZfDvaz+UkKYNPu2UCDPoLU4G88xWrf9dS9/ecGitU2aLF1Hvxk3ijuVIXIHAoQ
 sxTJV7KixjYUGkD5F2SVhKm0POiYjny4/99lN6fnh+RmUWtWg576oU6KnVZxuhdOhE7c/x6mIme
 F123CQphdbhxvD3cAnraOnY9ixuR9D0TjotnraNjZlnpcCiB+7SIaCW9c0uURyDqy8hDSeo5hWH
 Ng7rxkJgbbdihCxCjgMVUnv81W16WW4LDj8Fqes+sDo7HsDsmpZPdfuiGSRT6vs6cFBvzjlVRlo
 AgM9uuKGSn2W2hMJ/NhIiFNMOsfUVy9l1VtFCwVsH0f5oQN5O2X7wjNjUuRrP9UTXngAZs8CzPY
 50YxUllbBqYnTSGOTOnRXznL5Lfpsmc++vHNPCF3SAnEFe6hmv5reDi3z7gZ0x4zsYGqiXzWKj/
 3B4IA6m0GwQbj/ZMtIIhOZnvd90Q3Uyw1mTzJ9kPS5OSSlt91noWBspI611kuDkCh2dX7QTkRI6
 sFNvlaOycVMy6eqA4NZIoedxddgaq5n80/pbXYkVUKsgRuyi0HE3ygtMoktad/ZWMAsHgNteekn
 YgcGrekPwoiU8qJdxe7zQbHRLrncSzhVN3r202IcXdgUB7J7IuGkH2d+GU/LHfDWatWlCu+Yxei
 KiSi5wp4OmXkBld2h7cDzJZo36w90XRtlxZ+uX4xPZhyANz+1tWiU9FtKpwUIGUHDDp80r+G3vV
 3MFho4/pq8hppY+jBtC8dEZVAINth2r2TSR3nUiQ==
X-Received: by 2002:a05:600c:6219:b0:4bd:9711:25e8 with SMTP id
 5b1f17b1804b1-4bda5f4d43emr42476175e9.17.1797607673281; 
 Fri, 18 Dec 2026 07:27:53 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda4aee05fsm39944245e9.4.2026.12.18.07.27.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 07:27:52 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 18 Dec 2026 15:27:52 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Id6cb6e0d365b3985f6142159b8ebf9bdaafdd408
X-Gerrit-Change-Number: 2429
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2429?usp=email>
X-Gerrit-Commit: 03b3bfab1263a8a56148b9d29aca1c6364a516ee
X-Gerrit-Comment-Date: Fri, 18 Dec 2026 15:27:52 +0000
In-Reply-To: <gerrit.1797264174000.Id6cb6e0d365b3985f6142159b8ebf9bdaafdd408@gerrit.openvpn.net>
References: <gerrit.1797264174000.Id6cb6e0d365b3985f6142159b8ebf9bdaafdd408@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MjY0MTc0MDAwLklkNmNiNmUwZDM2NWIzOTg1ZjYxNDIxNTliOGViZjliZGFhZmRkNDA4QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <148484c71d4ea1a2e1fd835cf4551172ef64d236-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xeZsG-000000007lQ-0PLv
Subject: [Openvpn-devel] [S] Change in openvpn[master]: cmake: Document that
 minimum version is at least 3.20
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Frank Lichtenheld \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: frank@lichtenheld.com, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Frank Lichtenheld \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============3584905903264903466=="
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3584905903264903466==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="6wsscQMSjXI="; charset=UTF-8

--6wsscQMSjXI=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E=


Frank Lichtenheld has posted comments on this change by Frank Lichtenheld=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2429?usp=3Demail )

Change=
 subject: cmake: Document that minimum version is at least 3=2E20
=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 2:

(2 comm=
ents)

File CMakeLists=2Etxt:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2=
429/comment/233f758a_63e86476?usp=3Demail :
PS1, Line 19: include(CheckLink=
erFlag OPTIONAL)
> `OPTIONAL` can now go=2E
Done


https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2429/comment/e352c9fc_21d342f2?usp=3Demail :
PS1, Line 7=
23:     endif()
> We can now just use `check_linker_flag(=2E=2E=2E)` direct=
ly=2E
Done



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+=
/2429?usp=3Demail
To unsubscribe, or for help writing mail filters, visit h=
ttps://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: com=
ment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Id6cb6=
e0d365b3985f6142159b8ebf9bdaafdd408
Gerrit-Change-Number: 2429
Gerrit-Patch=
Set: 2
Gerrit-Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Rev=
iewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zv=
an Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel=
@lists=2Esourceforge=2Enet>
Gerrit-Attention: R=C4=83zvan Cojocaru <razvanc=
@mailbox=2Eorg>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>=

Gerrit-Comment-Date: Fri, 18 Dec 2026 15:27:52 +0000
Gerrit-HasComments: Y=
es
Gerrit-Has-Labels: No
Comment-In-Reply-To: R=C4=83zvan Cojocaru <razvanc=
@mailbox=2Eorg>

--6wsscQMSjXI=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E </p>
<p>Frank L=
ichtenheld has posted comments on this change by Frank Lichtenheld=2E</p><p=
><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2429?usp=3Demail">Vi=
ew Change</a></p><p>2 comments:</p><ul style=3D"list-style: none; padding: =
0;"><li style=3D"margin: 0; padding: 0;"><p>File CMakeLists=2Etxt:</p><ul s=
tyle=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0=
 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopen=
vpn=2Enet/c/openvpn/+/2429/comment/233f758a_63e86476?usp=3Demail">Patch Set=
 #1, Line 19:</a> <code style=3D"font-family:monospace,monospace">include(C=
heckLinkerFlag OPTIONAL)</code></p><p><blockquote style=3D"border-left: 1px=
 solid #aaa; margin: 10px 0; padding: 0 10px;">`OPTIONAL` can now go=2E</bl=
ockquote></p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap:=
 break-word;">Done</p></li><li style=3D"margin: 0; padding: 0 0 0 16px;"><p=
 style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/2429/comment/e352c9fc_21d342f2?usp=3Demail">Patch Set #1, Line 72=
3:</a> <code style=3D"font-family:monospace,monospace">    endif()</code></=
p><p><blockquote style=3D"border-left: 1px solid #aaa; margin: 10px 0; padd=
ing: 0 10px;">We can now just use `check_linker_flag(=2E=2E=2E)` directly=
=2E</blockquote></p><p class=3D"blocks" style=3D"white-space: pre-wrap; wor=
d-wrap: break-word;">Done</p></li></ul></li></ul><p>To view, visit <a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2429?usp=3Demail">change 242=
9</a>=2E To unsubscribe, or for help writing mail filters, visit <a href=3D=
"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><d=
iv itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope i=
temprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itempr=
op=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2429?usp=3Dem=
ail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div s=
tyle=3D"display:none"> Gerrit-MessageType: comment </div>
<div style=3D"dis=
play:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Ger=
rit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: Id=
6cb6e0d365b3985f6142159b8ebf9bdaafdd408 </div>
<div style=3D"display:none">=
 Gerrit-Change-Number: 2429 </div>
<div style=3D"display:none"> Gerrit-Patc=
hSet: 2 </div>
<div style=3D"display:none"> Gerrit-Owner: Frank Lichtenheld=
 &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit=
-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div styl=
e=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailb=
ox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &=
lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display=
:none"> Gerrit-Attention: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt=
; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;ar=
ne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Com=
ment-Date: Fri, 18 Dec 2026 15:27:52 +0000 </div>
<div style=3D"display:non=
e"> Gerrit-HasComments: Yes </div>
<div style=3D"display:none"> Gerrit-Has-=
Labels: No </div>
<div style=3D"display:none"> Comment-In-Reply-To: R=C4=83=
zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>

</body></html>
--6wsscQMSjXI=--


--===============3584905903264903466==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3584905903264903466==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3584905903264903466==--

