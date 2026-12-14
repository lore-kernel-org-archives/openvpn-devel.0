Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34DD8606A31D
	for <openvpn-devel@archiver.kernel.org>; Mon, 14 Dec 2026 16:34:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=h7C8VgRI;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Qj6rf1oK;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=jWcemcvp;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Wp4gWqmq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QQA3Vk/sMe4YmNH79qq5C3f8kynXenEHgjUZgEEn1BE=; b=h7C8VgRIa6WY+D4rZJFpChO2iU
	eAHJOCZ50sbBidVchAjfRztSK39eCdww4RYWQm14lB/QIaa5/jrRh9kLbrjqB3BLH6sKSRcl6Cbnf
	DJY2NlnBDV2s6QTQuaHX2JX/viwJ1oFdAiEidOa3eYeO+CvmrBCBwxUw7UXe5a8g0Ju0=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xd90T-000000004sW-3nOO;
	Mon, 14 Dec 2026 16:34:33 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xd90S-000000004sJ-261i
 for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 16:34:32 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=jf+0xX3Zs5Z4YTPSob6amEJtNvonk/dTMCIdeZ6sIlI=; b=Qj6rf1oK1UGaEHCnquKMQfOkzQ
 oM0itmANqDsDLP4DOC7B7RJYlFVlZgjG4knvBUFAsUPiWHPPTmJA7Qvm5SbBN7hGsedMj2Ns15E+V
 pULGD65DGdzwD2LtPePBdJ//t/MpyCavzBSMaI/WL60sI+MzZs9946Dxlq+OucIpBKRk=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=jf+0xX3Zs5Z4YTPSob6amEJtNvonk/dTMCIdeZ6sIlI=; b=jWcemcvpiucCZVD26EcV4KtuNu
 6hnTbp0YFeVu3uGcYwaZDZokJ84xA5GtlNTQgFVU/Fwf0Lepuc223a8POqWvenDzcSvrnb/gfHRlG
 1B0lgb5kDK/1gN9Wb1HkVk3RTG3HwYABSWhUuYPk4n6MKiJEnaTxk4eMnEntqnTJRQKQ=;
Received: from mail-wm1-f44.google.com ([209.85.128.44])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xd90P-000000003mI-30rU for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 16:34:32 +0000
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4bc1c346855so43365225e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 14 Dec 2026 08:34:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797266063; x=1797870863; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=jf+0xX3Zs5Z4YTPSob6amEJtNvonk/dTMCIdeZ6sIlI=;
 b=Wp4gWqmqAtIOaOVz/oJlz3Kq+iNRAdInBIircddRrSEbL/TNC54+TYyAOHgIjFxY3E
 3ns9RZeK+LFTgXVhAdpQRDq/Ju32ovTK7a6ZxEkHnewUxWsrn+SPLb6leSkIFPIB0dVw
 DgCeTcrrs1jYEk2S3/zAUn3QF5DqXh+VhG5iSBjz9r6L4phfgXjyxGbjECGjD2cHd/RW
 Sn2w+LXKpcfjnJEaZORfOjAPk+2naSLSQJZFWXOzrty+H2bFuCUMFn1KraSc2zI0Kmou
 HeBo6aylfdTboEQ4MjWanUmW7iV1H1BkKCp7k0Qg196vlWTxAUabqubSdGacWmCZsN0i
 ucvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797266063; x=1797870863;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=jf+0xX3Zs5Z4YTPSob6amEJtNvonk/dTMCIdeZ6sIlI=;
 b=Go9zDql9y5rINaCTb7G/soxMboqgC5d0ra6uT4GznOrgxFFivQb+EcNPRPIdJxZvpw
 liKqCCKF7nAUnF0DI9hivUQKTnjvBRZIgmpvgDpb53f/4U8a6S7VqAtS+9cP0NWKjoPE
 ncDC6AEMGnC4lYVp80ekzPWZy6c1A+cPIQXsuj0W5gBzoucv0pXAqVjOXpOpUUAwuZaj
 szQp85Nl/BMo0ZjJqysGKNlqGVIYbzbKVZwqBhdB0/D5QLEeeigYp7z4RiAXxnxWmEHu
 31+x5HfhQVldhnUpeA0OVrlbPKTv75yA3txqKbAkkRZxx7ZShrKAcHxnYiZoqv3EzYNt
 JDaw==
X-Forwarded-Encrypted: i=1;
 AL+hErHTt+gnGKsHkuIdx2uOu+UiE1UCe+xQ2feZWNjl9p2Uhp4bEAUAshqmKabRUnme1GB35dc3mOsf9C7T1O8u@lists.sourceforge.net
X-Gm-Message-State: APuU4Z9avTHCjtKKx6XW43+nDPgSyzfQjzYAuAanKZ0jaGvM0dEC5hYF
 SHc/iYq2yE1Xr5xQNCpfE+51794z3URGyG1yxWWXCv6jGsJEMpCMb8XY0mZx3QpNwxksIpblr7Q
 UNiIMMIieSNyBkn/coRRm6IcHnYFRe8b/5Z3HZ9YD00oSbsdmf524+QUUwGNdOE/KkwVk
X-Gm-Gg: AZFdTZfbBoCfDNuj/ir45DX3OHa/8zyIxh/Qqd6B1GvtzteH5JYLouAQ3oXQn+R2lgT
 wzHcEDySJuQ2WngrKQAZHY4UXTnqMCeLpkRl53ENzyU3D8Alk3RC6U4T4LOBdQYpkMvHkntPLdW
 X/4i68hPAVqTfaCWxE1n58WhRPS3XSlqQ9YaqzM160kF8wwamlGcIY6Dq8eOeDqwxMvVAlo+DtV
 sYAylSa65VPJjSVkp5CmkS2EzLbo1Vkv4TpQlNnGHGCNXxjPkrySIn6t1bqvoR2tyx5vY4dw/c5
 WyJL5lVMcNzSaXMulNDgLoreKQVBLoYKzYf52nSy4Q0MuaZyTko8B0chRHypA05xDpCZAEvK85O
 vqVbCmhivTkpKXSexf0GdceSUc3Fo7Jr1sKO/ulfSvy8PiXbMtSEa6xnPRRPc+RJpoU8Vw84k2V
 5FMjZ9KcoK+RX1z2nTYh+JmlrTh6KXrLDTIR/dMEaY1/MIlJgj6Tdn7tzToVCSIy+9s4MDUEYac
 2oWpO7APas93/g1WBLZTxGRZ9tQBdqupeSehfClajuZDqbBF5z0IFjj/efGQQ8fRQJpprhog+Vv
 fn5Ouz+YYtJ0x5diiqi30pLzHpm6HgDg8oI/6KRRlKV6zPx5aZHGqOVpS5TvTcN4UbR2RZLBbWB
 Hogl2rmpTH+hlv2eHKmu0k+KXfLVXd7Pk/b0DUBoIQDPuu/oz7NhZFWqi2HjYbOJL1pFXh8nLUC
 fKbbZz7nbWN9D5JKTUEvEnR0PEkLyXK/NOgviP4g==
X-Received: by 2002:a05:600c:b8d:b0:4bb:6a2d:b438 with SMTP id
 5b1f17b1804b1-4bc3678689cmr135282275e9.0.1797266060887; 
 Mon, 14 Dec 2026 08:34:20 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8974b7c4sm10273785e9.10.2026.12.14.08.34.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 08:34:20 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 14 Dec 2026 16:34:19 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I59b0fc44e924dd1390bb39cfcce5fa9172165472
X-Gerrit-Change-Number: 2403
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2403?usp=email>
X-Gerrit-Commit: f4d7b93f4addc329b59ea3be0a4b022bfca1d192
X-Gerrit-Comment-Date: Mon, 14 Dec 2026 16:34:19 +0000
In-Reply-To: <gerrit.1796289145000.I59b0fc44e924dd1390bb39cfcce5fa9172165472@gerrit.openvpn.net>
References: <gerrit.1796289145000.I59b0fc44e924dd1390bb39cfcce5fa9172165472@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2Mjg5MTQ1MDAwLkk1OWIwZmM0NGU5MjRkZDEzOTBiYjM5Y2ZjY2U1ZmE5MTcyMTY1NDcyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <159987b4eacb44a1538e68b360db836ac9a0fb4d-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xd90P-000000003mI-30rU
Subject: [Openvpn-devel] [S] Change in openvpn[master]: socket: print the
 SOCKS control socket's local address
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
Content-Type: multipart/mixed; boundary="===============1928049580285532500=="
X-Spam-Status: No, score=-3.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1928049580285532500==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="IwFYCNl2KTI="; charset=UTF-8

--IwFYCNl2KTI=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld=2E

R=
=C4=83zvan Cojocaru has posted comments on this change by R=C4=83zvan Cojoc=
aru=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2403?usp=3Demail )

Cha=
nge subject: socket: print the SOCKS control socket's local address
=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 2:

(1 c=
omment)

Commit Message:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2403/c=
omment/6d34e6a2_eba668fa?usp=3Demail :
PS1, Line 9: With SOCKS over UDP, --=
local binds the control socket to the proxy=2E
> Shouldn't that be UDP over=
 SOCKS?
Done



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn=
/+/2403?usp=3Demail
To unsubscribe, or for help writing mail filters, visit=
 https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: c=
omment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I59b=
0fc44e924dd1390bb39cfcce5fa9172165472
Gerrit-Change-Number: 2403
Gerrit-Pat=
chSet: 2
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-=
Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: Frank Lichte=
nheld <frank@lichtenheld=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-devel@lis=
ts=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc254=
9=2Eorg>
Gerrit-Attention: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerr=
it-Comment-Date: Mon, 14 Dec 2026 16:34:19 +0000
Gerrit-HasComments: Yes
Ge=
rrit-Has-Labels: No
Comment-In-Reply-To: Frank Lichtenheld <frank@lichtenhe=
ld=2Ecom>

--IwFYCNl2KTI=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld=2E </p>
<p>R=C4=83zva=
n Cojocaru has posted comments on this change by R=C4=83zvan Cojocaru=2E</p=
><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2403?usp=3Demail"=
>View Change</a></p><p>1 comment:</p><ul style=3D"list-style: none; padding=
: 0;"><li style=3D"margin: 0; padding: 0;"><p>Commit Message:</p><ul style=
=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 1=
6px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2403/comment/6d34e6a2_eba668fa?usp=3Demail">Patch Set #1=
, Line 9:</a> <code style=3D"font-family:monospace,monospace">With SOCKS ov=
er UDP, --local binds the control socket to the proxy=2E</code></p><p><bloc=
kquote style=3D"border-left: 1px solid #aaa; margin: 10px 0; padding: 0 10p=
x;">Shouldn&#39;t that be UDP over SOCKS?</blockquote></p><p class=3D"block=
s" style=3D"white-space: pre-wrap; word-wrap: break-word;">Done</p></li></u=
l></li></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/o=
penvpn/+/2403?usp=3Demail">change 2403</a>=2E To unsubscribe, or for help w=
riting mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settin=
gs?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=
=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://=
schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/2403?usp=3Demail"/><meta itemprop=3D"name" content=
=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Message=
Type: comment </div>
<div style=3D"display:none"> Gerrit-Project: openvpn <=
/div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=
=3D"display:none"> Gerrit-Change-Id: I59b0fc44e924dd1390bb39cfcce5fa9172165=
472 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2403 </div>
<=
div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"display=
:none"> Gerrit-Owner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </=
div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-op=
envpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: Fran=
k Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:=
none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet=
&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt=
;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-=
Attention: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div st=
yle=3D"display:none"> Gerrit-Comment-Date: Mon, 14 Dec 2026 16:34:19 +0000 =
</div>
<div style=3D"display:none"> Gerrit-HasComments: Yes </div>
<div sty=
le=3D"display:none"> Gerrit-Has-Labels: No </div>
<div style=3D"display:non=
e"> Comment-In-Reply-To: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; =
</div>

</body></html>
--IwFYCNl2KTI=--


--===============1928049580285532500==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1928049580285532500==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1928049580285532500==--

