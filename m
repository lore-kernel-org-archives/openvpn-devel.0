Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EE9B606A31F
	for <openvpn-devel@archiver.kernel.org>; Mon,  7 Dec 2026 16:35:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=YKbx36JI;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=feymdsyp;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=fkRT0g1A;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=NaTdNWuK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=i9P7wWXV8zE9gmBz3RIa3qsSjQN2UeXyV8Kdztr5anA=; b=YKbx36JIfq1+isw8uHKt105yAS
	7J62gEid2pOuMcyZeNPCU+2PZN6WXCswdf0RBAsccONDTtvSvg89Pv9RB7ddBWfI/fuJiIZhezJ15
	Q0Sc5fEPlSNnyUJcw9CV8eRmBcI0PnZLDOKtAZxnqRNdjIAXNcvh+LZ3TL8P0FQx/rFw=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xabgk-000000008Ra-1Kvl;
	Mon, 07 Dec 2026 16:35:42 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xabgj-000000008RP-135X
 for openvpn-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 16:35:41 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=hHSt63CEKfDEE24e8lvVHGf3AGB0fExooWuKWjD4Ofo=; b=feymdsyp8I4MgQg1olOp4Mndv/
 YVTbgCCOUZ0Lu+mKxpq7dya/KjgRH2fZ5iae3EnyeqgTIJkJfYnWFvLoWsLnAcc3smywb0Kwuqtiu
 U8iiiodTDFjbHIIyDfq4vGtjYj6mTHrhCAC5gNU0kxK65GAeHYCGSSV3XUsfyd6DZhR8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=hHSt63CEKfDEE24e8lvVHGf3AGB0fExooWuKWjD4Ofo=; b=fkRT0g1AMFaS+QfQETwFSX6TDN
 M/d04JLR5gr66Rwnj0jsr/3rxVkcjNimF5+Hz0YOYkazXluuqMnCxd5pDu0BE32hWipCEpTYLHcsc
 V5AbiO8CiaojiMMon5y516REn9QI3uU8sT/5vVz7M5e8+1X+7Vqa18gU99ILWpNEQdoo=;
Received: from mail-wr1-f53.google.com ([209.85.221.53])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xabgg-000000005lV-1sUG for openvpn-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 16:35:41 +0000
Received: by mail-wr1-f53.google.com with SMTP id
 ffacd0b85a97d-4a5024b3c28so11608f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 07 Dec 2026 08:35:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796661332; x=1797266132; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=hHSt63CEKfDEE24e8lvVHGf3AGB0fExooWuKWjD4Ofo=;
 b=NaTdNWuKqOqnZgxJZEuQyfkxveWOogffCCjlnmPjbFTRzHWaTdjmVE7nRkgSLwi4C5
 Z3+QWyEzCdg8WqQfyT3RqLN6Ne7THD/zA6aqdntdyOcDEiojnSlWij892Yz/TPy7yBN4
 wrRz544KG663rrLt+rfk5tBHq9P6SoJ0jqEpnMFDb2dqLqdsX46wfWTxQLKdfVhVw7Ze
 Is4G12Mhs8S5lktWJNwY3+OLUlyYKqV57JdhWRGKSmtJmuGpPDO9b1eIlq8kq5X53yBB
 TH3+xBk5CXq9cSDu4DKCAkZPGHQYIV8Xl71vootoYR86QVOpQOx2hwSdkBbHVetZ1sRJ
 m2cQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796661332; x=1797266132;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=hHSt63CEKfDEE24e8lvVHGf3AGB0fExooWuKWjD4Ofo=;
 b=MF4CrSjJ5ec2nsMVHMvArL50ZzhcPWCXCBT2l7Q9g7oEGanszZ2NEAgSuT6deQWXeH
 0pCB7nnEviaJuE899hBk4BJSqa9/c9aeS21OYnD4wsPEVafjht0eJS+kgEU6DU9QA+RO
 xhpDsQMuKXWgj/O36mifRoOUY4CFQu2dsCIlIHdHW+J+D+NejEgWH7bMvBhAjuY6d//q
 zw81nb25V+SK1Z/Ngmp7b7Q6NAP3Tx3o014f6uidbZ9h+mhUNokeWQ6fCp/NLXbzh3eY
 uRFbGYSxRfAtHidHRDwCczfV4CSv36+09SOYCNQPQfmxkMjrCwZDhq79SkP/EwACcaBd
 BwUQ==
X-Forwarded-Encrypted: i=1;
 AL+hErH0d1Fd9V6Du4git3tqK3hXUMxdwyj+aGxPntxggm1CWMsQRjHfTbZnwvkJq5e2NwQ9mO9zKNJn6P2krBU+@lists.sourceforge.net
X-Gm-Message-State: APuU4Z9D4VpAXJs+Dl7E01/V1a5xiazrPZQibGeFAt5bRKDiTyrF93sl
 pkpEz898OsOSpmM2hdQnC2/tcCxQnt1jrN0++m3RWTjAsEy8bjEdxFYiiVhOnewMQLws0Iz6q6j
 3Ci6jdJhi30S1AfD0vYiU6cemwFN7b6K3y1ifmkM79PupKcasuTFklSkRB8pQB/AYFWLGGdmLka
 trWEcPAA==
X-Gm-Gg: AZFdTZdfE/bjqrKC9n7LnLioOiFTn6NQiYPd6jpze5iXmillu83ylqSZKXwZUP9rkYW
 2ejmtBq4auGMyxDUDmXCAAjfzrkHxdRBnVB9zuFrjtMkpqWFbg/NrzREnCg7eYnxBIEiREMyQle
 Kvo20KHbBRGMTp/wizvGjNG5DMgSm0bd9OHXy30hUV1XMU42lLDk+uuGtQu/rEfF8jNdtrqF9DE
 6WF32tkpqB1jfIdx74zbp5ER/PVGUY2Sya86TjctxueU6Ipzl5SYvKEARYiGo8zH+nrir73hxEQ
 oug5/wnKQrLuOzK5kDjH5CayTiXiV1OOsDMcHjH/QuiUMIHqxVGTHwjhG2eKtYtRgxHupQ1HSAj
 h5E9h0Zv9hc8ntbXsCSf6uJV6/V4KK7DnPYW5i3I8PV0e47b1E4nV6YbOPn4j/0l9K0OKf11kcX
 ioX362GG+cECEiAUILn5nS5nbpD0tF7/6piyJ7wreNOU09NuHxJKPuCKq75ppQtWoHm15drMqq/
 tiEAjgzNJNy20GJ+iRyv4gjnvZqssQSKxNDnugHU2EaBuFq8tUgBqbI3LpAHfAwY55Xr7oD8+6S
 wywZpy8XvnTQeiE45fGvhdBGa1st2uNZVc7DAP+1uWtJZtXgcn56a8VktbVndEWhIuic1UGV8hA
 On/gdmNnUSmgTqInQ3Q4PeB2jcVYhJAJKhFCg6xAmHPnIXFZg+pPgx/2EqC+iUddSAapdopo1oO
 KAV1/pqxsDwXO5sQ==
X-Received: by 2002:a05:600c:4311:b0:4a0:20b4:ba93 with SMTP id
 5b1f17b1804b1-4bc06bf0434mr313165e9.16.1796661331730; 
 Mon, 07 Dec 2026 08:35:31 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc06be8ae7sm282165e9.9.2026.12.07.08.35.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 08:35:31 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 7 Dec 2026 16:35:30 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I237e59c490fb50003f207b56c743429f78fc4b8e
X-Gerrit-Change-Number: 2390
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2390?usp=email>
X-Gerrit-Commit: 88c8af654e3d36dae5b8f40c80c47834e77883a7
X-Gerrit-Comment-Date: Mon, 7 Dec 2026 16:35:30 +0000
In-Reply-To: <gerrit.1796223614000.I237e59c490fb50003f207b56c743429f78fc4b8e@gerrit.openvpn.net>
References: <gerrit.1796223614000.I237e59c490fb50003f207b56c743429f78fc4b8e@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MjIzNjE0MDAwLkkyMzdlNTljNDkwZmI1MDAwM2YyMDdiNTZjNzQzNDI5Zjc4ZmM0YjhlQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <51d17bec8394fe5d36ce730eff1f858e4ef10886-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xabgg-000000005lV-1sUG
Subject: [Openvpn-devel] [S] Change in openvpn[master]: Avoid sign
 conversion warnings related to FD_* in musl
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
Content-Type: multipart/mixed; boundary="===============0880851181763211027=="
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0880851181763211027==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="X7d/AWwFTFQ="; charset=UTF-8

--X7d/AWwFTFQ=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld=2E

R=
=C4=83zvan Cojocaru has posted comments on this change by Frank Lichtenheld=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2390?usp=3Demail )

Change=
 subject: Avoid sign conversion warnings related to FD_* in musl
=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1: Code-Rev=
iew+2


-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2390?=
usp=3Demail
To unsubscribe, or for help writing mail filters, visit https:/=
/gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
G=
errit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I237e59c490f=
b50003f207b56c743429f78fc4b8e
Gerrit-Change-Number: 2390
Gerrit-PatchSet: 1=

Gerrit-Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer:=
 Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Coj=
ocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=
=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=
=2Eorg>
Gerrit-Attention: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerri=
t-Comment-Date: Mon, 07 Dec 2026 16:35:30 +0000
Gerrit-HasComments: No
Gerr=
it-Has-Labels: Yes

--X7d/AWwFTFQ=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld=2E </p>
<p>R=C4=83zva=
n Cojocaru has posted comments on this change by Frank Lichtenheld=2E</p><p=
>Patch set 1:<span style=3D"border-radius: 3px; display: inline-block; marg=
in: 0 2px; padding: 4px;background-color: #d4ffd4;">Code-Review +2</span></=
p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2390?usp=3Demail=
">View Change</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p>To=
 view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2390?usp=
=3Demail">change 2390</a>=2E To unsubscribe, or for help writing mail filte=
rs, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">s=
ettings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessa=
ge"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/View=
Action"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2390?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/>=
</div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment </di=
v>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=
=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"=
> Gerrit-Change-Id: I237e59c490fb50003f207b56c743429f78fc4b8e </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Number: 2390 </div>
<div style=3D"disp=
lay:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Ow=
ner: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D=
"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eor=
g&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojo=
caru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerr=
it-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>=

<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openv=
pn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: =
Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-Comment-Date: Mon, 07 Dec 2026 16:35:30 +0000 </div>
<div=
 style=3D"display:none"> Gerrit-HasComments: No </div>
<div style=3D"displa=
y:none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--X7d/AWwFTFQ=--


--===============0880851181763211027==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0880851181763211027==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0880851181763211027==--

