Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBD44606A31D
	for <openvpn-devel@archiver.kernel.org>; Tue, 15 Dec 2026 18:07:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=IH20h/8K;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=HwpFdAe3;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=QtgNsHAV;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=JbPtblC0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PCae+FnIDvakmrc46C3on7pmU599H0tmTIu29Xai3qI=; b=IH20h/8KC/AOfsXhxaxMpT+bmO
	BS9n9Px/tLx7Jh7hJT8lkOK5nzXknLmj5++matbbDzufv8RX8neIONj949wX68v69+yL/aF91zVlM
	O/No7vEftLGsJKdvwFkrlIBqIdblAXbV8J3XAz8NLycc3yCH7wbbDgBqDia2oOclWVDY=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdWvi-000000003Qu-0oyQ;
	Tue, 15 Dec 2026 18:07:14 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xdWvh-000000003Qh-0Ht3
 for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 18:07:13 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Vp4mxbSzrqsgizzqRyVyQeG/U7FBQf0+OZ1PMaQg/QI=; b=HwpFdAe3yef0s/lN7SMdu8XSXs
 7hiGTHs5hGNwiqppnpkTV4v9OzJXn+KI754YN+em7HVSLFkWYlx7iq6orWXrtLRKumG1t1kAUK6pW
 7du/DSVm3q4siTCQAo1NVQMeMH1126hZk9q+pN6OexGT8JiOg/HWPJl7o1+5xMuXvgsY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Vp4mxbSzrqsgizzqRyVyQeG/U7FBQf0+OZ1PMaQg/QI=; b=QtgNsHAVXgS0GloJ+/MEQVauyN
 ZpHr/cXOaTN0XBjjFu7YpleNE5WysrUYf7xmnPQtnaN+F3pQZHPEG/MMIsnwSdkG0LKj0peylwDS3
 1lTVtYPxmEVKA4mdexnf389SbHeu5aXPm81Zo6ef3Gn6Hv73yIK6R2aePQ5BJOX3Y+qg=;
Received: from mail-ej1-f47.google.com ([209.85.218.47])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xdWvg-000000001hS-0Tpv for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 18:07:12 +0000
Received: by mail-ej1-f47.google.com with SMTP id
 a640c23a62f3a-c5552e47aa3so169675066b.3
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 15 Dec 2026 10:07:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797358025; x=1797962825; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Vp4mxbSzrqsgizzqRyVyQeG/U7FBQf0+OZ1PMaQg/QI=;
 b=JbPtblC0SniY+Jx2tjyjG2dyRNXWVelHLxGnVQuqdQBhRaPADFUoKK7Cwpg6VNx/1c
 w/OSP53XLX9h4G7YNi9vEus8slS5d/k3UL+c5pMupStBB1BLgxs+V+hpUL/kFrAG17nP
 AquoxTm7YyA8qhzlXk/tBDa4nffwaRKyZ4yyA9/EkZsfO00wOSRZu+azffZ1Y8xpQYU9
 e/IeakmGiJmY4gGrcZAV68EEpScQ6Mc1A5bJgmVnc9LtSKx8hefrsudjAcFS/aRxmS/a
 09vzzAqkcFkuaqT/2XJzkcZLVePbNPok5YW2A4h9LF5XdSi7wjVEuWw3N/9HtuxxDmu/
 HSdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797358025; x=1797962825;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=Vp4mxbSzrqsgizzqRyVyQeG/U7FBQf0+OZ1PMaQg/QI=;
 b=RAMnktQmGrh9mm1wUCG3Y02BKh7Uqyw+IwtGinIlQtbl3KoVVgZEbX6EqP4p3snn+2
 iU7vrwOaT1a+oH5i8Zn+vOb0AtB3DP7mwf903aHaMs+eHkJpghNMQ48Ph3papwLTa5Mx
 CLadMhddj5QirjIEF3h3dPXQv2anbpUAZKptPZrWPsSH5eiCSS/eKLBqCF13okZx9r/r
 K9O46aF4Q9S/9VTU+wtiQ7S+8bdoFbx9Eb+Ggblv7mht68KdDTFdj9dWgs8Y0h0Nfo9Q
 bOyl7pRHGRDLK2Rsu30YWjJpDw3oamt1QEZ7LsnuZHJtAy7ExDPVD7/4FKDLPVzp3VOa
 G7aA==
X-Forwarded-Encrypted: i=1;
 AL+hErH1KdwICfYxHtSXOdv88OZTCCjoxHXfAHTgfe+f+9lSPx7UWmppnkglphi9m3bi4zPfkjUQNl8QlnZ+d8er@lists.sourceforge.net
X-Gm-Message-State: AB4q+uEWhs5VZ+T2PK+br9KAOZyf5Zxg8JZD1V++VfRdSY6fCxxyUm1P
 BKde1Nr6o4hkWzVPjTv5XNvZwAb84dyeQQrFNCannW/j2AkMevTHeELD8Sz1wUVUTjNvw2f4rfM
 wK/i3LZCXnTvsCor7HViRVkXjJFYAT+xsDVPGXeyroUKAmY9Dq68iSHcLLsRNTSn/FB7b
X-Gm-Gg: AZFdTZev/9EpukkhqSptlpY31s2weTw9IuPSRo87CHOezH6gD+8oYBVzhG9mVQHlz0z
 nUNz3JgaoXZrJppu2tHYlwvOauJp/8pIHI66aGK1r+C6lpTiHm3YfqwyqRw1c/J3Qzl72fNFzp9
 X40FRZnMLbQ/xU6Yvyclw5hqW3ajlNDfujYKkc//gDV4iqe4eB0X50dtKOUerGdpf8UJvzkR7zM
 PVlk/lRbBITzhNYHFaiGoRKtUb4ob0jGEfY7VJJtU/DR+EVuBHTJkzzYJVhdWlHtm4qU2OgWgWZ
 fyBNFrIx36neU+eAYfGiQpzM6SY6xCX1nM9TEsy42OzUehBPN7p6hj86EoUHi0dyewHTJVlGgni
 zbxtOpRpbve/lLpMk6BbeaIft8uE067V+mM04bxc1+J6DsjEbFE2vjAb1Rsx1e0L4DyFHO9tpod
 kiAtaEDA0md+rMKTP8yXWTAW4Oc9s//FZTKLG3thnP43TLMYRDYxs961cgwWitAU4aChVRwwx67
 KqK478pYgDcM4uD2YtGA0Be0P7gniSMIfGKw0vUW0JQ2jxYOU1f9adwXcU3+A9M7B2IRlAEq++d
 28k1RCujHgYaU3agk5B6scRKqzaontBvZtMXjnM9YotW7+x6gYJo80+m0c20ySVBTLYxQHHgfBG
 M0lazzISrhi5vrLx1DCwJjDw8crXbUAPRAhFDszuZ5FiqK7UN78qDBRhrpw0C4xJrEk6elFQyMu
 c+FPPJlZNhhd0YSj9CkaBcr5YsouwwtLz7G6Lbpsc=
X-Received: by 2002:a17:907:1b08:b0:c55:73fa:c750 with SMTP id
 a640c23a62f3a-c566e5ca6fbmr35302666b.8.1797358025217; 
 Tue, 15 Dec 2026 10:07:05 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5b89e60bsm19896f8f.11.2026.12.15.10.07.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 10:07:04 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 15 Dec 2026 18:07:04 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I62bbfc749fe3fcc8c1399c9e4efcbc16b07082aa
X-Gerrit-Change-Number: 2432
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2432?usp=email>
X-Gerrit-Commit: b4eb63c117258693e81bf107fd241a151a763651
X-Gerrit-Comment-Date: Tue, 15 Dec 2026 18:07:04 +0000
In-Reply-To: <gerrit.1797356194000.I62bbfc749fe3fcc8c1399c9e4efcbc16b07082aa@gerrit.openvpn.net>
References: <gerrit.1797356194000.I62bbfc749fe3fcc8c1399c9e4efcbc16b07082aa@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MzU2MTk0MDAwLkk2MmJiZmM3NDlmZTNmY2M4YzEzOTljOWU0ZWZjYmMxNmIwNzA4MmFhQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <06dd1243215a606d67930df023dd80437b021ce0-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xdWvg-000000001hS-0Tpv
Subject: [Openvpn-devel] [S] Change in openvpn[master]: openvpn: Avoid sign
 conversion warnings in wmain()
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
Content-Type: multipart/mixed; boundary="===============2072514877519201443=="
X-Spam-Status: No, score=-4.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2072514877519201443==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="cnAlqv4DoCw="; charset=UTF-8

--cnAlqv4DoCw=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld=2E

R=
=C4=83zvan Cojocaru has posted comments on this change by Frank Lichtenheld=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2432?usp=3Demail )

Change=
 subject: openvpn: Avoid sign conversion warnings in wmain()
=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1: Code-Review=
+2


-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2432?usp=
=3Demail
To unsubscribe, or for help writing mail filters, visit https://ge=
rrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerr=
it-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I62bbfc749fe3fc=
c8c1399c9e4efcbc16b07082aa
Gerrit-Change-Number: 2432
Gerrit-PatchSet: 1
Ge=
rrit-Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Ar=
ne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojoca=
ru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2E=
sourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eo=
rg>
Gerrit-Attention: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Co=
mment-Date: Tue, 15 Dec 2026 18:07:04 +0000
Gerrit-HasComments: No
Gerrit-H=
as-Labels: Yes

--cnAlqv4DoCw=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld=2E </p>
<p>R=C4=83zva=
n Cojocaru has posted comments on this change by Frank Lichtenheld=2E</p><p=
>Patch set 1:<span style=3D"border-radius: 3px; display: inline-block; marg=
in: 0 2px; padding: 4px;background-color: #d4ffd4;">Code-Review +2</span></=
p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2432?usp=3Demail=
">View Change</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p>To=
 view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2432?usp=
=3Demail">change 2432</a>=2E To unsubscribe, or for help writing mail filte=
rs, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">s=
ettings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessa=
ge"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/View=
Action"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2432?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/>=
</div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment </di=
v>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=
=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"=
> Gerrit-Change-Id: I62bbfc749fe3fcc8c1399c9e4efcbc16b07082aa </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Number: 2432 </div>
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
lay:none"> Gerrit-Comment-Date: Tue, 15 Dec 2026 18:07:04 +0000 </div>
<div=
 style=3D"display:none"> Gerrit-HasComments: No </div>
<div style=3D"displa=
y:none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--cnAlqv4DoCw=--


--===============2072514877519201443==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2072514877519201443==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2072514877519201443==--

