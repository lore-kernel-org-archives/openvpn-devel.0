Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 132F3606A31A
	for <openvpn-devel@archiver.kernel.org>; Tue, 22 Dec 2026 19:08:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=hF5KhwjT;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=bB1w/BS1;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=G/IHnIpd;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=IIgSD6iY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=e5gCpB8ZLahU7PDudX4uhby9h/MaGKaHz5p2qb6Yyec=; b=hF5KhwjT1QyqT1EO9BNkH5LID7
	X1j7eD+k+lt3gLhPmYVqjibWXWDyBRr9ONpKSxWoPtmGYlaLEtCUV2vlQvCB4jJsO9JT0Ci+HZYAl
	g9Y2o3dg48dEGadoNX20JBbD7N1BsnelUoRxT4OxY2seFEMHgplVqRu575FxwTgjtdJ8=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xg5Dk-0000000038h-2wiJ;
	Tue, 22 Dec 2026 19:08:24 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xg5De-0000000038X-0I6C
 for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 19:08:18 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=dkNd2MldFUrhCBuSA0wDwNCUXFQ3B3qLTOAbcbTqW6I=; b=bB1w/BS17p6Jz0uq/mJa4hjg0G
 DHGlj/s1jNXa6R+injNyn8y7O+yOIU/N5+/4tIxVtO4aEnUJPQ4E1Dkp4eY8vyzgy7v/MA58h7LTr
 nBFSuugtSO4kl6wlW9dvd4FJhRRF3wrzkKBU4AXsrrB5fEscU0h0/T6bDSwRn5sS//Cw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=dkNd2MldFUrhCBuSA0wDwNCUXFQ3B3qLTOAbcbTqW6I=; b=G/IHnIpdrqa2wjIedwOc1mmenZ
 vSM9We/TsQaVaLmJNmvCnroWLSx8t7vH8CxTodE3CUixfwz6ZQyu5BU9spb/wWpP9cS6RzQS0u2Zh
 FwtVlPwFxwimfL9394hUMnMMrjcO7X+0sv6U4Wg9oiFXyWHbHhnutX7x0pvbO4g9zJNA=;
Received: from mail-wr1-f45.google.com ([209.85.221.45])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xg5Dc-000000003UA-2mKA for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 19:08:17 +0000
Received: by mail-wr1-f45.google.com with SMTP id
 ffacd0b85a97d-4eff4679153so805552f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 22 Dec 2026 11:08:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797966490; x=1798571290; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=dkNd2MldFUrhCBuSA0wDwNCUXFQ3B3qLTOAbcbTqW6I=;
 b=IIgSD6iYFppjuH3cWNV171CuN5vb70RgT+DNWoK+QtIPpR2qvVgXOPk1lcS33PBfLx
 P8d11gf56EWjh/kZGxfl9oarhx4RtfYgWzKFsulHYu0L5RHeoO+MhIz6RZsFCILHJSgv
 zJuLHJ7h7wQCoTU8wvfWYrVXCns+SBrmathXgovORnRbIghYaITxPP89RdTzRvRq+bF+
 KORnuCrScFSKrTmJ+p4/AKqiFPRZzMfzHkpe20c0OnwxgARHLfW3qEkIoiBedPBzuv0T
 dN6dQUmajCRsaWqLLEA+pWBsjoMSYSVBp7AMaRRu8Gh61DQE7O2IprPJEoTqkAHQMPBH
 gL2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797966490; x=1798571290;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=dkNd2MldFUrhCBuSA0wDwNCUXFQ3B3qLTOAbcbTqW6I=;
 b=BOMEamEvMS/kgKEqSfhmPkl245k/SnlBHVSomII92VOkJsxfzEdoVPvD70TwqxCQPc
 vjmD9Njl9kUZkacQOcI9Qo03sYFxlCn1kUPPn4vGwwvXNg+WAfLe5ageejk4W626eynP
 iW9U3IXLe98nB7NE79KQ8awP5nYQp1VR5gSME/GeaFYWsci1pTNmnWEyuiNpdEGPAf/z
 yfZvrnBLuQf97yUyfmaMSJsrFfu/wO2Zl0YuC18Udg5dszLJKLRplqwmkoqmpKEDzuAn
 zNyNHN4aQNJzcUNI6PuRBtV95M8JYmdcWYotbZQH98v7Zg6+hsJUXr6HVkBMzUgyuHHs
 1bEQ==
X-Forwarded-Encrypted: i=1;
 AL+hErG/FWsGKEL7OcYKOw2MHkdRZGztCVRwzyidayHM05ros2Ss2PkGC1ei1aJOeBfINtksD9HftuzLe/PgR1kH@lists.sourceforge.net
X-Gm-Message-State: AB4q+uFpYOMIctKnYD5iTYFFUI6yQlh4Zbz63Bi4Avei8wEssaV4dDqI
 KAyttOpXAb4G1h8RmigYG3VR4+cwFYnSN0lN9+QTWJKEJE6o1AVDqjJzZFHi5XNbypPNLLByfgr
 jU50T4cDaDOE7yOx+2CizrBUkfXubRAvLYMDz4iRGTotHgCNUiH7+RYjB8ansei2FiQxHLc9eEs
 vxJgsWgQ==
X-Gm-Gg: AZFdTZd9elx+yoyIu5YJydDl9BJZoJqWCXtkvvEmMnw0bhgefZ0adqGVI4b9ErGIxMJ
 vIXHOGTsBNYLtJ0JxtuKy1ijKxF/NW0syHECRgCFSrgVxExps2TMQoqJRINUDDl4RAikckWb+a2
 CEm/OkESkKIcgoU/vag5KDluQOEb/4jheJVyZ6WLdLY5I/Ll+AJAp0EZZCRbEkbMpPoFHPlXTwz
 WAzaTLCJqo9xE4OfcdG3AO6Ffa6O/2PU7m7ZB7rbwpbY+fvBWzABOkXlRfGiabcjpl5pgqc3pCd
 FAWismqURJ+Wp05MdW9wblq7KAFAPAjqtoRJSCjH3Y0UfMNDmIsEqGu7ZDllh+S8fz/EFC/dOvX
 3zL6f9W5z02euskBIwsewGuk4eCRnZFCxNq+RZNdUoIJGP33gXFvPQlBuwm2Xb/hyk1gzU7K+Zr
 EkIpFxDRqE1VzNklxYgNSvUvHTNgVlKbuizRqk5EUqnC1M4T8OwIxOTnQ6bbK7j7l0uiVBcdg5T
 ddnEA2P6+mBlqujHbU9MLXS21OjN4qlNQzZE/wisz6zbc3sdWi2azmvU5oR6ZXVgd/rUl2yE9Sg
 tZRu4SE87z4DMB4sXwu6OTO2YN8mKB7sP4xoj7xNlYzhANcJrUcZ48CnthDrnlXkmY+w/m5eIpg
 2obeRxoKNiYr140qOpXoa/Gd1h1FmbSiVQHEc/4rVxdYqGep+QPIzdCh/QrMbpB+HXeHnDcz1Go
 697ijLIaCD/x7KvZygox7D2Y0EPUGy3GGDiGgaBg==
X-Received: by 2002:a05:6000:288c:b0:4ef:b732:c655 with SMTP id
 ffacd0b85a97d-4f00e1e76b4mr5613075f8f.57.1797966489749; 
 Tue, 22 Dec 2026 11:08:09 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efbba2373fsm18495591f8f.27.2026.12.22.11.08.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 11:08:09 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 22 Dec 2026 19:08:08 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Id23036489d6b5aabfe0654f818902e9786ebbb8d
X-Gerrit-Change-Number: 2460
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2460?usp=email>
X-Gerrit-Commit: ab15f6aa4890dc4a3ff1cf89415ce78e91a4b90e
X-Gerrit-Comment-Date: Tue, 22 Dec 2026 19:08:08 +0000
In-Reply-To: <gerrit.1797874601000.Id23036489d6b5aabfe0654f818902e9786ebbb8d@gerrit.openvpn.net>
References: <gerrit.1797874601000.Id23036489d6b5aabfe0654f818902e9786ebbb8d@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3ODc0NjAxMDAwLklkMjMwMzY0ODlkNmI1YWFiZmUwNjU0ZjgxODkwMmU5Nzg2ZWJiYjhkQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <1abfe9c43fb503e246ba8da0c4d9cede8054c12d-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xg5Dc-000000003UA-2mKA
Subject: [Openvpn-devel] [S] Change in openvpn[master]: Windows: make
 overlapped_io->status a DWORD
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
Content-Type: multipart/mixed; boundary="===============4599087718080934116=="
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4599087718080934116==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="ONYYCodTdZw="; charset=UTF-8

--ONYYCodTdZw=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld=2E

R=
=C4=83zvan Cojocaru has posted comments on this change by Frank Lichtenheld=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2460?usp=3Demail )

Change=
 subject: Windows: make overlapped_io->status a DWORD
=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 2: Code-Review+2


-- 
=
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2460?usp=3Demail
=
To unsubscribe, or for help writing mail filters, visit https://gerrit=2Eop=
envpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Projec=
t: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Id23036489d6b5aabfe0654f=
818902e9786ebbb8d
Gerrit-Change-Number: 2460
Gerrit-PatchSet: 2
Gerrit-Owne=
r: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne Schwab=
e <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razva=
nc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourcefor=
ge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerri=
t-Attention: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Comment-Dat=
e: Tue, 22 Dec 2026 19:08:08 +0000
Gerrit-HasComments: No
Gerrit-Has-Labels=
: Yes

--ONYYCodTdZw=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld=2E </p>
<p>R=C4=83zva=
n Cojocaru has posted comments on this change by Frank Lichtenheld=2E</p><p=
>Patch set 2:<span style=3D"border-radius: 3px; display: inline-block; marg=
in: 0 2px; padding: 4px;background-color: #d4ffd4;">Code-Review +2</span></=
p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2460?usp=3Demail=
">View Change</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p>To=
 view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2460?usp=
=3Demail">change 2460</a>=2E To unsubscribe, or for help writing mail filte=
rs, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">s=
ettings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessa=
ge"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/View=
Action"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2460?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/>=
</div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment </di=
v>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=
=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"=
> Gerrit-Change-Id: Id23036489d6b5aabfe0654f818902e9786ebbb8d </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Number: 2460 </div>
<div style=3D"disp=
lay:none"> Gerrit-PatchSet: 2 </div>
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
lay:none"> Gerrit-Comment-Date: Tue, 22 Dec 2026 19:08:08 +0000 </div>
<div=
 style=3D"display:none"> Gerrit-HasComments: No </div>
<div style=3D"displa=
y:none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--ONYYCodTdZw=--


--===============4599087718080934116==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4599087718080934116==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4599087718080934116==--

