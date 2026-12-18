Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1B81606A32D
	for <openvpn-devel@archiver.kernel.org>; Fri, 18 Dec 2026 14:44:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=iarxtbbq;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=iHRfm7zW;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=lZae0BzS;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=XPy6RCW3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=q1LKQS1MHuI9lj/MKDmRr4hMW5NdCCyus9UK9b4fNSE=; b=iarxtbbq1lIATuZ/7/JVnkSwJW
	sBdfS4wBDRddeqavPHb6jAZi5a5QlxQMlv2qgCxILO99Q58oPU1+nquvD+3SFVaLrAwk7ZLsKPXsk
	vQq0yWFuxetNm6wABUaJg82nvykJN8PUSSprePx8k2xSZC04IEM+Wo47zs1zSUFvCaeA=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xeZC0-000000001ml-35qe;
	Fri, 18 Dec 2026 14:44:20 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xeZBz-000000001me-1iID
 for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 14:44:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=JoUSfAs2JCU8TIgeSTbRzGkQRtOsi9cMeqiCYfWkGzU=; b=iHRfm7zW7l8ZkNpsbhMz22IGjP
 4crSgbNfbEoNMPXT7dFtWhgUDwHftFtzNqGxaYiKWp2VSTOZjxQSxiZyPcLC6/jr0TiGJR4F5s2Do
 HSfgrELZfzjLQtZaf6Sgf8Zaq4HT3oyuL2oppxWsskZyO12e/vtW1BUWcCn2qk6e2lsM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=JoUSfAs2JCU8TIgeSTbRzGkQRtOsi9cMeqiCYfWkGzU=; b=lZae0BzS1n2f0TtKhB/xwRqYMj
 8Fu1VMeabfJAFLXq/mfXj44vQpDtMB1MyqE/DF0QjfVA+Ip502AX3uBmA9wQGcHSmrdqw0BhS3LT4
 sq3yr/AsugY6Ok0jVtdGXk7CZ/SNiglNz+bZhepQ6sMb3p3xrMwVdTSqFLgZyPznoZW4=;
Received: from mail-wr1-f54.google.com ([209.85.221.54])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xeZBx-000000000Xp-3bAT for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 14:44:19 +0000
Received: by mail-wr1-f54.google.com with SMTP id
 ffacd0b85a97d-4ec860521d9so1524532f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 18 Dec 2026 06:44:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797605051; x=1798209851; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=JoUSfAs2JCU8TIgeSTbRzGkQRtOsi9cMeqiCYfWkGzU=;
 b=XPy6RCW3EFLyumj41S2zmVHi0+yHjSXWn/cSMzb3n4A695vdfiiAFoYzmzdwmKeM0v
 IT17cHntdg3aJgB6z0dE/yq3bHo5PLQ8NYPtoRLoBwusyFBzVlr0rZdnHZnd13UjqeBO
 GzKJKqAGjWPJ7kDz+QixQqRpzOF4qsMI6DB9KVZfRqHbM839pbz3JgYqEDxuMLZVOXt2
 VGPGqrf/8eXBAebxKMuylA5eNbXrVA3H29FDSj0hh6rSUKGYQtYy3VdGDQaXOdeElbU5
 7rZpxP376IvJpsmdDzalf0OyZStGiYpf7iGjc1A5CQxUZUaravC29KCY+AiNDIyjtaHW
 bjPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797605051; x=1798209851;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=JoUSfAs2JCU8TIgeSTbRzGkQRtOsi9cMeqiCYfWkGzU=;
 b=Tqh3JEp+84Yrqmg65cceLTiF4WsHBYaD3Btfi9dhviLfH2uwKl7lBE2lvkKS+YYVuE
 IMGKEkBfusRZ5YeLRQIkIyGGLT3K1aeMpaVt1dR3Ci7ZsHr4bQuIkWXIotgVu8ukRmgP
 hvpBLCuH3qevrJdfm0I0GVy7McH6ME4yiX2sBeeecVaHt36dJfj4P5lFSkQAj46OWGzW
 31u0DQpVED5Wsi27ICj/SkpgFKMrXJQQ2FtGTFBwJneJvzyNpKid87utOSZ3nNyvP0ve
 PWdOj7jriz0UWdBPBOCIPw4VPoVX7K6ToniYJVNJjZI9XINZjd8vOUGYsrS1tR1vM+/H
 JMDQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHevRaxxa1+U84KwdTT8BIByTehjzBz/VsQz+qQhZ+nf34qCC6V6ypQ5UtIpTOyx8t7dp1i6vlQRb7lGRTS@lists.sourceforge.net
X-Gm-Message-State: AB4q+uGc1lpWeN+v6095Lq9BumB0G2bvJ4PrHTI6jFQsn7k7BzbYgIjo
 1grOKANvDrFNBLE9IsgtNkkBwSoqcQGjyIKYvffatEaDRgWe3R6x5TczTcjEnV9tTPExSXUsAqK
 9oRuVjOrrkldEloJZUFFi2Ff8T6J7Y78uQIt+A+4IgC4SnltGgNZ3h2tXL8d458OHcbzDwWh9h8
 MtuiPahg==
X-Gm-Gg: AZFdTZc42hT31fy6aD/dC5shwEoo9q5SruI/OxHJoX3pMfMqSUb5ML0WP+8tz6b4YUl
 dfc7diWOSKU3Gdq5M6WSreIsAApa5+YeQQOvUC5ZUJL4QuFJn4EXwN9q61y8u+o7+nARqc5izIZ
 nX9tzvBIs53wbshSdFj5fOdb4FrwH2xz2ropT7E3x2CSNm6Tsi233bHB8Ej21A0yo4mesEKvHaf
 cL9RzE8XinBYaSh3QgJt5LGLtS0gOys1BcWWf8OZX2P16qYA5zjOo13EUHD1HO46qjlyui0KFd7
 bdyL7XTkAQ6c/fr7s6r1F+aRh8lJT16p06r7ENVXEsFNaepvSHORxXMQmEgJakSwmcPYj4cBcEf
 JcXnu6yrLKoCZxuk/lf/BKfHlDayow4HTdWTCeRSTKumHmQZqDvwoIAwbVAS4w+PYJ7vf/JxCvz
 +XHWVqznZUK7qYAsHh7fxC77V1NZJhAzCq2O0GaHbBzf2pntujNWN8ybFH29PBtYcVT2LG4mYwY
 G0OIF63ACfObM4AGNzet6+H1dmR9+93LgCGlalvS2XwUZnZoikQZ6imAzJjm0WawvXu1zeYMyJx
 LsKMyyhGvMCp/j/FDj98trfrmZ90RgRYZDOAU9+P7Vg175iXUm7gHIANEw/MImEEdNFof9Rnzl9
 HdOBCoT8nPY7CEAUrkXXfwNN7dlCXwwWJCYw6HYHpRx1ecP0VY+pHYXXJBnukkIzRveBR8fpX7m
 I8+c2JcjM+DJCLIohQrzAyc7jT7O9UBeN+G3ecBA==
X-Received: by 2002:a05:6000:29c2:b0:492:46e:d4ce with SMTP id
 ffacd0b85a97d-4ec1e6125bemr7493306f8f.13.1797605051014; 
 Fri, 18 Dec 2026 06:44:11 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eb639015a1sm15208030f8f.25.2026.12.18.06.44.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 06:44:10 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 18 Dec 2026 14:44:09 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I3540ad68263f739f8ccbcd919bf2f96215ab35a5
X-Gerrit-Change-Number: 2433
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2433?usp=email>
X-Gerrit-Commit: 0b84d5174dc370cd1f6d9aa548d9e17f2367ac5e
X-Gerrit-Comment-Date: Fri, 18 Dec 2026 14:44:09 +0000
In-Reply-To: <gerrit.1797359970000.I3540ad68263f739f8ccbcd919bf2f96215ab35a5@gerrit.openvpn.net>
References: <gerrit.1797359970000.I3540ad68263f739f8ccbcd919bf2f96215ab35a5@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MzU5OTcwMDAwLkkzNTQwYWQ2ODI2M2Y3MzlmOGNjYmNkOTE5YmYyZjk2MjE1YWIzNWE1QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <0fb3a9dbff00bda27a2092ddfed632ef77d4e98c-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xeZBx-000000000Xp-3bAT
Subject: [Openvpn-devel] [S] Change in openvpn[master]: options: warn if
 --hand-window is not larger than --tls-timeout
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
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============6098107202678073609=="
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6098107202678073609==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="zXEGQ7i0eQ0="; charset=UTF-8

--zXEGQ7i0eQ0=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

R=C4=83zvan Cojocaru=
 has posted comments on this change by R=C4=83zvan Cojocaru=2E ( https://ge=
rrit=2Eopenvpn=2Enet/c/openvpn/+/2433?usp=3Demail )

Change subject: option=
s: warn if --hand-window is not larger than --tls-timeout
=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 2:

(1 comment)

=
File src/openvpn/options=2Ec:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2=
433/comment/228b0e79_97609159?usp=3Demail :
PS1, Line 2558:             "a =
lost control packet will fail the handshake",
> better: [=E2=80=A6]
Done


=

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2433?usp=3De=
mail
To unsubscribe, or for help writing mail filters, visit https://gerrit=
=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-P=
roject: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I3540ad68263f739f8c=
cbcd919bf2f96215ab35a5
Gerrit-Change-Number: 2433
Gerrit-PatchSet: 2
Gerrit=
-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: Arne =
Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-deve=
l@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@r=
fc2549=2Eorg>
Gerrit-Comment-Date: Fri, 18 Dec 2026 14:44:09 +0000
Gerrit-H=
asComments: Yes
Gerrit-Has-Labels: No
Comment-In-Reply-To: Arne Schwabe <ar=
ne-openvpn@rfc2549=2Eorg>

--zXEGQ7i0eQ0=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>R=C4=83zvan Cojocaru has post=
ed comments on this change by R=C4=83zvan Cojocaru=2E</p><p><a href=3D"http=
s://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2433?usp=3Demail">View Change</a></p=
><p>1 comment:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"=
margin: 0; padding: 0;"><p>File src/openvpn/options=2Ec:</p><ul style=3D"li=
st-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;">=
<p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2433/comment/228b0e79_97609159?usp=3Demail">Patch Set #1, Line =
2558:</a> <code style=3D"font-family:monospace,monospace">            &quot=
;a lost control packet will fail the handshake&quot;,</code></p><p><blockqu=
ote style=3D"border-left: 1px solid #aaa; margin: 10px 0; padding: 0 10px;"=
>better: [=E2=80=A6]</blockquote></p><p class=3D"blocks" style=3D"white-spa=
ce: pre-wrap; word-wrap: break-word;">Done</p></li></ul></li></ul><p>To vie=
w, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2433?usp=3De=
mail">change 2433</a>=2E To unsubscribe, or for help writing mail filters, =
visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">setti=
ngs</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage">=
<div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewActi=
on"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn=
/+/2433?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></di=
v></div>

<div style=3D"display:none"> Gerrit-MessageType: comment </div>
<=
div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"di=
splay:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerr=
it-Change-Id: I3540ad68263f739f8ccbcd919bf2f96215ab35a5 </div>
<div style=
=3D"display:none"> Gerrit-Change-Number: 2433 </div>
<div style=3D"display:=
none"> Gerrit-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-Owner:=
 R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"di=
splay:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&g=
t; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn=
-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Ge=
rrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div=
 style=3D"display:none"> Gerrit-Comment-Date: Fri, 18 Dec 2026 14:44:09 +00=
00 </div>
<div style=3D"display:none"> Gerrit-HasComments: Yes </div>
<div =
style=3D"display:none"> Gerrit-Has-Labels: No </div>
<div style=3D"display:=
none"> Comment-In-Reply-To: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt;=
 </div>

</body></html>
--zXEGQ7i0eQ0=--


--===============6098107202678073609==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6098107202678073609==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6098107202678073609==--

