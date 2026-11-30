Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94A20606A329
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 14:03:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Z+HldSmb;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=IgZfZhqC;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=MtF1WVxj;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=JpCQSxu9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=k2DtyRpD3BFmYmTTAHF8vL5OgEHU2B8aZxE9av9PjaU=; b=Z+HldSmbduMGIkYQ9JkhQIN96Z
	5LaV4H7sfV8UVBNUD2iV+CvtVyjFT6hh1MhB4VFIq5c0pbMgVHJbiRrQ3oglX+YPt1zSXaF0DxXkQ
	79Bd9R26PZvCDW+YurLa1kdJMFlADBXJdHlMjARdoAXgloxCwmx/ICcdjAwdBtOpAB/8=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xY1yh-0000000016N-3q4W;
	Mon, 30 Nov 2026 14:03:35 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xY1yg-0000000016B-2Zdf
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 14:03:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=L/Fi8SEt6nVYPOdhtcpqxjtHpzb0jEe1AgJcsvTTkQs=; b=IgZfZhqCAVyP33RhTnCoEYGcyf
 NNYXvWHcc65kZSkyEuywJbd25HDcsNc3NrAr0YO5cI+0WniNteoilBd5MpcCmk/jPE3tk5RZZBKlY
 JDYnobpUAx6dKf6DQJCnpdiOJyCvoMxCIRCcqOut4AoRFPKWmEQF13lsyVYADOoFipg4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=L/Fi8SEt6nVYPOdhtcpqxjtHpzb0jEe1AgJcsvTTkQs=; b=MtF1WVxjJ1YDto6Q7b5bwQIu/p
 sL02BuOjaqK7pPq6P/Xj5QcIPrWiMi7ZjecVLIAw7J3v9Xf5eUsyvHFvDa9O40HXy91xc64iGhvKr
 yryaJDsfVLF0nTnU6aoIofgjFMQgrYjD0wd4o7CXUjywlJoxpvReZH5yQFx9eEySRVws=;
Received: from mail-wr1-f50.google.com ([209.85.221.50])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xY1yf-000000007v9-089g for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 14:03:34 +0000
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-48dee593f18so10065692f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 06:03:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796047406; x=1796652206; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=L/Fi8SEt6nVYPOdhtcpqxjtHpzb0jEe1AgJcsvTTkQs=;
 b=JpCQSxu9j2gmYkxf6T09wXw0LzKNWIB6YhdP5CC+52gby+3TKAqW7zashQbX2FbDD5
 6EwTOE60ENzXepN1Jf+CTMSEqwi28J0zqzPLQqnsCORZNexcCJN6dPV1ytN1Jh4Xv8Ke
 /nqY5kEGnTF7yZubwKWjTNrMe4CweyXsBvS5CWigAiJNmq5MS+06BLVK5UgEOM7NI52m
 5cl/lhffww8BP79NNbVFxW5ovUNkFHPvTBd2Tkf/gIJXZk5nNDalRrLbDOr1G9zbTCYz
 HBrU3ubfXfJybF8oXB+0U3mk6DI0hxQQIQyl7fECG72gkHkZBzBAyKNX6HvPBmWzH/BA
 2COQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796047406; x=1796652206;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=L/Fi8SEt6nVYPOdhtcpqxjtHpzb0jEe1AgJcsvTTkQs=;
 b=Bpc1yKyiYSB2d7sX7j8nzd35SrF5f2hXJ3iHFZelleAQre1r4lLuEw82873RiiFXRF
 NjBiQyIaxfqOkfvj3G9hZC2+urEpnKFykkZ3Czm9wByR+k6ogXuLiOYCs5tr8WWDan2M
 QJd4CYIm25mEY0sGZEDLcOSeaHfVHx92tRPo6bwJp5AsStQKZhDzN2OB7TihQjVbs7X0
 SI0/61Hyu6hW6/IaxFe9asc882Rgm9TQEZcKWz3YCMAUtvpiX8me8Dm/MUeDZjbjHVVQ
 yiOT7oY/MN6L8sUgvuPCKPDGiE5oRI2vpUD2beTw/vxPj3JjpqsYwZRuiitO2YLY7Qt5
 SkPg==
X-Forwarded-Encrypted: i=1;
 AL+hErEcRzeVTgPzsHTzGyPkBRy++1zrZqkT3pWXUjPsnMk8wOx1dNeMmg236telPa18PUH/B3OrNmn14LW9onkR@lists.sourceforge.net
X-Gm-Message-State: APuU4Z+NdayKHggAdIAzUfTa+sh7u1+18PaKXkkdaiPhShRBBHieRViU
 ACm1qw94nOARFp5WFanbmKb/1ectwA6ENlfGxD31SOTux3K/L3eCIbKwzYUCnySSgujEv3/8cxe
 Gzr/UQFdFED9cSYFWvH4iZ8LEflHKrR04Hn6o51h++ufkaz6odA2kLAFbn272U0tDFD0x
X-Gm-Gg: AZFdTZdxMcWT2Aw97kOHzJMw7wWlYY4TIhpW5of1J9AiBbpxq8IMCLm/71nKLjf62Z6
 yb9Bd4izernkgXILdSyK1PoWYzh8XlB9dUaEv3c3Joinc2EC0N6+034RjQFJyBtfGRLb43jzdmt
 QemhCRKKx5L75lQ2PVSz6nwkn6AQz+iDX/kuCu/IPbZVZKpHstAFgUZDR8iq9MDTsR+JWA8TON2
 5iI8X5q8DHD0REadPrjPPi0dfCG6GEFs745L3SiItyVqTNh8Kq+KtaGphVMdSWwJ9R98LnWmC62
 uwlMDUAn7nFAoiju6fNkG15B6PM5pI0HDSBXq17S4xV7RBN9GrE4IbzyX3VZScOULCRXDeAON0r
 h0dPvfurUox00v6LbfBFS8j1hpGHOunnuVWQFVOAWwp9Mm8V/eVgYYemnFzaKEN/xkJKi7nQFbO
 EFrxiQMm6jjOoCo1bEgbHkZkBFAEHJXtDERKudQFnJX1VfOkp4swl6sUv6rwiRYDYolv+cMYBnq
 PD8h15xFqchSQDSWkMoPChTSDU0Z1UlbAYgOtDWlaKjComoKKMA4kYpaGf36gVrSSvwIfzZ/22D
 TMjhOrjyD216EjqUJ0feR042oYfnGyk389yJ9xlZWs8cZr3ziTNznslje64OYhVONjPfgu4CirE
 GsIOTD/V3Qt9psH1RpwRUxqp54KIEc2M5S8TiPNDFO0wcBOgrs0V1qtx+bAeTAza+zfpDDg936t
 VcDUi1Ke+AM/FU4Io=
X-Received: by 2002:a5d:6f05:0:b0:4ab:f5b0:a7ed with SMTP id
 ffacd0b85a97d-4abf5b0a91cmr59979150f8f.12.1796047405540; 
 Mon, 30 Nov 2026 06:03:25 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab65cb41f4sm62672857f8f.7.2026.11.30.06.03.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 06:03:24 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 14:03:23 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I459bcd0193347698b274b0d79b8f187289d4589b
X-Gerrit-Change-Number: 2369
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2369?usp=email>
X-Gerrit-Commit: bae72170a757a58ca7e352a869732a2ff525a06a
X-Gerrit-Comment-Date: Mon, 30 Nov 2026 14:03:23 +0000
In-Reply-To: <gerrit.1795964195000.I459bcd0193347698b274b0d79b8f187289d4589b@gerrit.openvpn.net>
References: <gerrit.1795964195000.I459bcd0193347698b274b0d79b8f187289d4589b@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk1OTY0MTk1MDAwLkk0NTliY2QwMTkzMzQ3Njk4YjI3NGIwZDc5YjhmMTg3Mjg5ZDQ1ODliQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <5a2b88ac21a6469852b1e1165b0b0f3a178cd52b-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xY1yf-000000007v9-089g
Subject: [Openvpn-devel] [S] Change in openvpn[master]: mroute: remove
 leftovers of the PF removal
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
Content-Type: multipart/mixed; boundary="===============4567476148946948758=="
X-Spam-Status: No, score=-2.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4567476148946948758==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="oOP+6kOCXtw="; charset=UTF-8

--oOP+6kOCXtw=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E=


Frank Lichtenheld has posted comments on this change by R=C4=83zvan Cojoc=
aru=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2369?usp=3Demail )

Cha=
nge subject: mroute: remove leftovers of the PF removal
=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 2: Code-Review+2


-=
- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2369?usp=3Dema=
il
To unsubscribe, or for help writing mail filters, visit https://gerrit=
=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-P=
roject: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I459bcd0193347698b2=
74b0d79b8f187289d4589b
Gerrit-Change-Number: 2369
Gerrit-PatchSet: 2
Gerrit=
-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: Arne =
Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <fr=
ank@lichtenheld=2Ecom>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailb=
ox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet=
>
Gerrit-Attention: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Att=
ention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Mon,=
 30 Nov 2026 14:03:23 +0000
Gerrit-HasComments: No
Gerrit-Has-Labels: Yes

--oOP+6kOCXtw=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E </p>
<p>Frank L=
ichtenheld has posted comments on this change by R=C4=83zvan Cojocaru=2E</p=
><p>Patch set 2:<span style=3D"border-radius: 3px; display: inline-block; m=
argin: 0 2px; padding: 4px;background-color: #d4ffd4;">Code-Review +2</span=
></p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2369?usp=3Dem=
ail">View Change</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p=
>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2369?=
usp=3Demail">change 2369</a>=2E To unsubscribe, or for help writing mail fi=
lters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail=
">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMe=
ssage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/V=
iewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/2369?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change=
"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment <=
/div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div styl=
e=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none=
"> Gerrit-Change-Id: I459bcd0193347698b274b0d79b8f187289d4589b </div>
<div =
style=3D"display:none"> Gerrit-Change-Number: 2369 </div>
<div style=3D"dis=
play:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-O=
wner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Frank Licht=
enheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> =
Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
=
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lis=
ts=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Atten=
tion: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: Mon, 30=
 Nov 2026 14:03:23 +0000 </div>
<div style=3D"display:none"> Gerrit-HasComm=
ents: No </div>
<div style=3D"display:none"> Gerrit-Has-Labels: Yes </div>
=

</body></html>
--oOP+6kOCXtw=--


--===============4567476148946948758==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4567476148946948758==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4567476148946948758==--

