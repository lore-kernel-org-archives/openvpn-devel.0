Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BE87606A31D
	for <openvpn-devel@archiver.kernel.org>; Mon,  7 Dec 2026 16:28:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ITq5IalS;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=O4FgEhBI;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=k3k/bFVS;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=ProjFhFK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jzgdaZfT7GMtBIJWMSZ2MzcRpGLi6QV1ZJm2yh4A7uA=; b=ITq5IalS+nwbr1KLu0JpAD/2bm
	IQCUZtPcfIi6ebH+knY+OkSQ1DIoYhWepVncpWkS3kKXd/VlueOsgnPDg9OFz8JRdu4dyBoVyOpOJ
	/YrNeR87Vf7Wn6T3WoB34tb8Ol0MvJPVM315McACkoqzrILZNNIY++yJPFjempfWJrV4=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xabZf-000000006RG-2xKX;
	Mon, 07 Dec 2026 16:28:23 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xabZe-000000006R7-1dzK
 for openvpn-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 16:28:22 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=u97kszYHEfBJkSA81Dfa0sxp5dcm6ZRua8H+O7gm3u8=; b=O4FgEhBI/1BRY73K72SMvvl+d8
 YZybUqa4/SlPcsS6Xio+DuWRmYQZ1IlBd/eHFXlyJ12/nQ35oMqmIJntidgbinc3Mr4qekivQj85b
 Z27mOzwnfJVQYe8KGxi2Q1jttH2a71OulLpWoVDDrziWsCPJfqCRyNFiM3DBLPvkB1TQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=u97kszYHEfBJkSA81Dfa0sxp5dcm6ZRua8H+O7gm3u8=; b=k3k/bFVS+/SQ3Xwi7M3vNVZcu0
 AyE32EoAf9Xpn1857vfx8rJ8PnbdOEZh21Wh1egh6FE2RP+FlhUOzCF0vnPEOxqXQElyFtLeT2MvU
 IYzBeXGb05SMs1enhSiUAe9IK/yapteSfxqVogMbi8udloTQpGyjL8tZRjy/ZhjjBru0=;
Received: from mail-wm1-f44.google.com ([209.85.128.44])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xabZc-000000005cg-2bQ9 for openvpn-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 16:28:22 +0000
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4ba013938d7so29399125e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 07 Dec 2026 08:28:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796660894; x=1797265694; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=u97kszYHEfBJkSA81Dfa0sxp5dcm6ZRua8H+O7gm3u8=;
 b=ProjFhFKtpU9CA22XyGaU5rDYHDdvW89CS/XZlkL8aX1icTlfzOR7r/b/17Wj+MCsG
 pgosAXHY69SaeCnkLKrmqTb1Spaeusoit4R6sh2qtuV0wB8OsNsEYKOkG4jmeebzfBCS
 x1nil37yNVc5vc0d3tpWfjfEJKYQM9JXtsCWTuZbRb0AOiRtn+g2yg2OhcoAmHRVe1zY
 yt6oDybg6qW3bJHxsSNDac+7K35B4BpySXW500CUhvkUN5u/XQigwFAdQjtS1YhZz/k/
 YZw2SePxEom2P3uN1302auihJF05ujGo7W/dr4+/HIPdj7YlqSWVTkYCnF/4gwiQ1rsR
 wHXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796660894; x=1797265694;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=u97kszYHEfBJkSA81Dfa0sxp5dcm6ZRua8H+O7gm3u8=;
 b=L1XY6zUYJCWJWY1Pdg9t1sHLolVL30BuphYjnvtLXB5CCTgr8J8Qn5xpmgc9w6KLGc
 xv+EAd7lAZ3mrexzwiUiiD5D7UMuIFewAezjdfXsdMJ+d7lJqRGivMYnkGVxjkSiSCMN
 FHb1fRO2yDoeBnJ9mtDqL0KFMLsg32QDM8eIRj2gBA3AVo9QmwE7/hVPW/qaftcZFuM+
 IEToCkyz2e5vVW5hNNlBWNOPejpsXeC70ysaS/uYdQh3MdsKD3uFrF6uIKiOhpQxEbRK
 7EiegKKgVIr1NfxPKROM/nOap6q3KFFw4WTNBZxv8bcw4Zl3ld0ad8XcQYOfD8OI5KUG
 s5ug==
X-Forwarded-Encrypted: i=1;
 AL+hErHr02bCBYWxJWYyRxEBFbHBRRlzEtbcO7NEv1cjZnIxeuLVxoAENiiwkaYFMNgsEI5TVW9aTjWiSYlc3zHx@lists.sourceforge.net
X-Gm-Message-State: APuU4Z8kvZycvpCHP9UR6BAEAD4p6EBZf2Tx+6rbx1prUwqNUoptAjhq
 A/1hIBVnoEsHCuQbQHNlYg+KyUuJUPK7Ed28OUN55VFioT1XwIzzEo32Q2zLghxF2jPv9LMZbJ3
 71zkVqdc7zkP5CKdxTda5VqLRP8Hjlm73nx8sMK60ObAXGfnujLJOl0zo5BNLTYzkCN8qqwYTFY
 FsmQLXkw==
X-Gm-Gg: AZFdTZeGLPymPbGhugKxLiQ5P0J2rr/c7Uuz23xowMDZA+sQ4XN2MxI8fNgzORbV7gB
 P2ik3v9VzMPgpDsYnk9MU6fS2qn+fyDHlVJLITrc/Ff8L6nrO3teJcRsjscYkDbrpOzmRukF454
 6/xYrySYiIhL2Zv5CqMjrTuzTGKGq68bahOqAYWuu0/C+OypN/GxP0EQT4C4zTLgzGHjTo63sV8
 9q6aDEG3ABaiTN28Y2cmWPz66680CdLRQHPzeiumrvEqom48esB9cFvYRIrUUyXy1wISLeFF5Ft
 Dexnjq3MeBTs0i1l9VOdTLGxxrWucpMPDozoneSWHisXeH2SVKSrNYaMewb75wnhpnMiuR63TbQ
 LAgWHDe8S7or46wmxEeZJNZ09OWcxrDC9y6Wvd+/1/50SmXbXUP/mE5ofnXXb/J1Id3DPLUcTY2
 h8zekqiPWpERiuo0Kpk7+DWl7QRmISD/hvOKmv2YRE3tm3LipHq2r6xCXh1kCgGylekuu7n/RIq
 VyuK/HGXEiL3XiDsOa54dzJgnfv8ULvJ8We3lCmOyxT8LrXeMJ2PGGnxW5MX3qjfZs8Td7ZG9oQ
 /rgPWUarCihLDpwTdwx9qmffpCpGDNa25wAiqLPJ6g2TzAxoIxpX9LIlDgw3vd1D3/8Tr7S5Zuu
 VMwT2Qww1jlJdonzhjM/dWR3PZEk4wdTMyYjLV5FwcrHStGxC0in46GYJBrGmQnlSU2FtqaQbtX
 iRXaBEk8+Kzcqh3g==
X-Received: by 2002:a05:600c:628b:b0:4bb:e92c:f0ec with SMTP id
 5b1f17b1804b1-4bbeb8dc4b0mr230577585e9.19.1796660893756; 
 Mon, 07 Dec 2026 08:28:13 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe00890bcsm385689935e9.7.2026.12.07.08.28.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 08:28:13 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 7 Dec 2026 16:28:11 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I950417b78593c5a04d94112e22cae21419bdc425
X-Gerrit-Change-Number: 2392
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2392?usp=email>
X-Gerrit-Commit: efe8c1c9cb397225018c41715edf141fac8a7e21
X-Gerrit-Comment-Date: Mon, 7 Dec 2026 16:28:11 +0000
In-Reply-To: <gerrit.1796223614000.I950417b78593c5a04d94112e22cae21419bdc425@gerrit.openvpn.net>
References: <gerrit.1796223614000.I950417b78593c5a04d94112e22cae21419bdc425@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MjIzNjE0MDAwLkk5NTA0MTdiNzg1OTNjNWEwNGQ5NDExMmUyMmNhZTIxNDE5YmRjNDI1QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <3abee045705158ef614b24feb31f618a7b223cba-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xabZc-000000005cg-2bQ9
Subject: [Openvpn-devel] [M] Change in openvpn[master]: event: clean up
 function po_wait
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
Content-Type: multipart/mixed; boundary="===============0614733329816700458=="
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0614733329816700458==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="eEGqX4bkVhg="; charset=UTF-8

--eEGqX4bkVhg=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld=2E

R=
=C4=83zvan Cojocaru has posted comments on this change by Frank Lichtenheld=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2392?usp=3Demail )

Change=
 subject: event: clean up function po_wait
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1: Code-Review-1

(2 comments)

=
File src/openvpn/event=2Ec:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/239=
2/comment/59d72734_6dbff620?usp=3Demail :
PS1, Line 842:     if (stat < 0)
=
Should this be `if (stat <=3D 0)`? That would keep the early return equival=
ent to the old code=2E


https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2392/co=
mment/6ce04814_7f243fb2?usp=3Demail :
PS1, Line 873:                 pfdp->=
revents, pfdp->fd);
`revents` is a `short`, so it gets promoted to `int`, b=
ut AFAICT `%x` expects `unsigned int`, so `-Wformat-signedness` would likel=
y warn here now that the cast has been removed=2E



-- 
To view, visit htt=
ps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2392?usp=3Demail
To unsubscribe, or=
 for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settin=
gs?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: openvpn
Gerrit-=
Branch: master
Gerrit-Change-Id: I950417b78593c5a04d94112e22cae21419bdc425
=
Gerrit-Change-Number: 2392
Gerrit-PatchSet: 1
Gerrit-Owner: Frank Lichtenhe=
ld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rf=
c2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
=
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-A=
ttention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Attention: Frank=
 Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Comment-Date: Mon, 07 Dec 202=
6 16:28:11 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: Yes

--eEGqX4bkVhg=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld=2E </p>
<p>R=C4=83zva=
n Cojocaru has posted comments on this change by Frank Lichtenheld=2E</p><p=
>Patch set 1:<span style=3D"border-radius: 3px; display: inline-block; marg=
in: 0 2px; padding: 4px;background-color: #ffd4d4;">Code-Review -1</span></=
p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2392?usp=3Demail=
">View Change</a></p><p>2 comments:</p><ul style=3D"list-style: none; paddi=
ng: 0;"><li style=3D"margin: 0; padding: 0;"><p>File src/openvpn/event=2Ec:=
</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; pad=
ding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerr=
it=2Eopenvpn=2Enet/c/openvpn/+/2392/comment/59d72734_6dbff620?usp=3Demail">=
Patch Set #1, Line 842:</a> <code style=3D"font-family:monospace,monospace"=
>    if (stat &lt; 0)</code></p><p class=3D"blocks" style=3D"white-space: p=
re-wrap; word-wrap: break-word;">Should this be `if (stat &lt;=3D 0)`? That=
 would keep the early return equivalent to the old code=2E</p></li><li styl=
e=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a h=
ref=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2392/comment/6ce04814_7f2=
43fb2?usp=3Demail">Patch Set #1, Line 873:</a> <code style=3D"font-family:m=
onospace,monospace">                pfdp-&gt;revents, pfdp-&gt;fd);</code><=
/p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-wor=
d;">`revents` is a `short`, so it gets promoted to `int`, but AFAICT `%x` e=
xpects `unsigned int`, so `-Wformat-signedness` would likely warn here now =
that the cast has been removed=2E</p></li></ul></li></ul><p>To view, visit =
<a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2392?usp=3Demail">cha=
nge 2392</a>=2E To unsubscribe, or for help writing mail filters, visit <a =
href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=
=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div it=
emscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><li=
nk itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2392=
?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div=
>

<div style=3D"display:none"> Gerrit-MessageType: comment </div>
<div sty=
le=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:n=
one"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Chan=
ge-Id: I950417b78593c5a04d94112e22cae21419bdc425 </div>
<div style=3D"displ=
ay:none"> Gerrit-Change-Number: 2392 </div>
<div style=3D"display:none"> Ge=
rrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: Frank Li=
chtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none=
"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
=
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razv=
anc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvp=
n-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=
=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Frank Lich=
tenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none">=
 Gerrit-Comment-Date: Mon, 07 Dec 2026 16:28:11 +0000 </div>
<div style=3D"=
display:none"> Gerrit-HasComments: Yes </div>
<div style=3D"display:none"> =
Gerrit-Has-Labels: Yes </div>

</body></html>
--eEGqX4bkVhg=--


--===============0614733329816700458==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0614733329816700458==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0614733329816700458==--

