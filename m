Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6EB3606A31F
	for <openvpn-devel@archiver.kernel.org>; Wed, 16 Dec 2026 06:53:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=kvGz5cI1;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=ef0SP8WT;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=EOwSACK5;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=YC27ako5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZYmuFfXZy//PaEVUreN8PfhZisjjn/5Q/U9rRTp2eno=; b=kvGz5cI1Zc52atyc3i7YvkN8EX
	Vxipk9V1ToVSZzi2Ij6g4kDtC/gCbYeQzbkIDBrMU5PlFf69cX8kyaqvcdl47+b8ZkqQIFs8RvE5+
	BCUyLONm+CMSc3Fxt4VwNKvX1ISijGDhnPh3MkHiTBuYWFjk09yIHd12noYFG7v7IoVU=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdisz-000000008Lr-3Fkx;
	Wed, 16 Dec 2026 06:53:13 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xdisy-000000008Lk-0mb4
 for openvpn-devel@lists.sourceforge.net;
 Wed, 16 Dec 2026 06:53:12 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=wSFf617yUamYT2ptWV1ww2sDs4vBb9lWx37rBNLIfP0=; b=ef0SP8WTQZd8J0eL3+5yzw2AS3
 mfkQ1WqYHVEy2tl0YUA3t6r4Jb3Gx2rVIp4y/oouJrejmGlVXGrOKbLO6nHkVFZ11PjchroIBWfJM
 WZDlfT7g0uKxm3Scc6N1oBfbHy74j9E4SQGoAfcTB+iGIqTUI8dnp64mEm88sDa7oY/A=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=wSFf617yUamYT2ptWV1ww2sDs4vBb9lWx37rBNLIfP0=; b=EOwSACK5xadV8UUiZDpYJV/BZv
 40VSH9HRXnDvsKJ1mtPHX6YfSX/1uhdtOFdw+ev3Qk9U6udvL6xMe3QWkrFY07z2uh4GXsVw5KTul
 Oc3jn1kCTrJNs5g+jqSRDcLB/GXWaduPpc+ThEQmozi3L279+LGt0CmteksYOzgQtRjc=;
Received: from mail-wr1-f44.google.com ([209.85.221.44])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xdisw-000000002Wg-16SC for openvpn-devel@lists.sourceforge.net;
 Wed, 16 Dec 2026 06:53:12 +0000
Received: by mail-wr1-f44.google.com with SMTP id
 ffacd0b85a97d-48e3b22e971so936084f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 15 Dec 2026 22:53:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797403984; x=1798008784; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=wSFf617yUamYT2ptWV1ww2sDs4vBb9lWx37rBNLIfP0=;
 b=YC27ako5CnM7aPqHCZzxKNxuzpOKwj50wdIQHv1Zzq1F3mZdfPpHlfukAsJCywO6Pr
 8q4G3NxYAGqnsNuu1+1JV2sUyvKYz4FfRozQIDULUJkOw3DAWRc2IGtcOScrRmdhYkD4
 sW8fuDHKiKNTI178ZkBO6EOz2fSATNZ/Zl8/IxBAtEL/503dxmhXeQXQJL+HYUpGlQIR
 yEay0r2rdP9iQfamYgzjRXbr2tMFyrXVOIiZ7O7NLZSEDri9hwqgdWQ2Jkx0bRM05uFY
 +CXa/z+A8IlBjUJRwuxnGGYe/DoLtmbQdyEoIRmq0d/9NfWqGK/USnBw68MJ34IIReoU
 7/Lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797403984; x=1798008784;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=wSFf617yUamYT2ptWV1ww2sDs4vBb9lWx37rBNLIfP0=;
 b=FHmg28fygJuLIDs4XqpfyKq/b05ovKWMyZC++eU1+sTp1x6+lPB4ap+dhTfZZvE0RP
 koUhhgtPfSKpQ46MNFNYuXeHSy9OJXsA6Ou1C50WPvywIoluVAfBRHkbwWWsbrrpiqRj
 k9wJ7S7/AhrmumwYdz5Z7/yRkIz2z8cnK6O/Y9YFYe+edoEbydH4ntJ/Z78DtvnMGlLP
 E7rzUBX7Eay4zbuenTWAPv+KjAkTU1hORV1jF82X8aZSt9I9YQZ5TBaufE2M+Njycoj8
 fzfvCOi9Uxswu3vXSZfM0FZyqR0qf4UCKniN1m69m5cn1FFjnKsviKZ2JDH5s8EIv6/g
 DR/g==
X-Forwarded-Encrypted: i=1;
 AL+hErFYc0U46g2UbnZIiR6zdHEpTRYKMCjVQkd10CZy001ie6tEBHBzQwheWnNqxgSrTd0ra2DHPaXf7JvgrcaO@lists.sourceforge.net
X-Gm-Message-State: AB4q+uG19RXBsZMuGQDMMEe4IEEwvhliOtRcGOz0oKyqxImKQjIqojqJ
 KTv7k3I+fJcMbjglTzntS7DMwrkwwggPDf2CxzkCkSgKTofys7XJYnQ/EECE4yzUfJ9iNCdfakj
 gHotugKvZoPyVYz6WOabQ2CUs48ZGkKakVIHMgXezXPxiqn2E1dULM2K8DD4eKuI/Hk9Cubkl2i
 Wf7MuJoA==
X-Gm-Gg: AZFdTZeASEPomrWdEPUM1Nf03EDXAGQQdlR6FRZg1fnsOMlB8L+KQjrNxhlBlQjylAX
 B4G3vPCFUBSpJTAY8NWtTiNmmA1drfJBQmDmqJFXOGG2qXCXf2vwZ4vxQpzRn1n1vScgMRJ5GJR
 YANTCoWs68gddTo4tCsWd9GrIVB1jTbbHKN70lcMD7Db4Dhlu8Lmg16pAxG2Dg7LG3T1Eo5i0pg
 75TeBKjuSjYDOZKO81cPYtr9dh6IbEEdLxbFZrDrFt5VFoCxUxrpUM4k8jeT7q/vxfVkA2GrdzT
 x1tasUKLs+XI4pA6P4I5aYNtMk2RCBaMjErV4q+7oTWgog6qwdp9Sbp4TyNdQwLE+UmagUHVpHq
 P5ObML6ctVg/Nca+4qoCdsoaKZH//6QopY/NnLmpuoMxPyCncUDtJBEuNHCGOwzfE5+DzTUjbUI
 +Ilvv0UcfDSziM9I+uaAO6u9uTF9Mq2xac2i4touDuOge76yOrXfrAbF2s4V4UwCS6Sp9siY7jL
 QKohIplcKS3+ih8/dTWdKaoFle8ul3PzxvrNdkG6Z6dTGXvfC071Gm8yfLJMK73yIbm7wOZIX4u
 jxNZfSIW2o7SK8ywqL1OjDIN8ttjRVJyOkUfIX3cejmt75QZRJGxpq6putoCsTEAVLxoni/WDg0
 XdLM7eFTSxmfS+IAazNX7yUubKxa4S6AG6D+hKts5FI+yzp+wf2OsIH9kLMEg01F79WKUnw8leY
 9fzhF8JOKPC8fYZphIG0BoeffAcs+Oae+Hm5GKeg==
X-Received: by 2002:a05:6000:2201:b0:4aa:2bf2:4d98 with SMTP id
 ffacd0b85a97d-4ea5d282caemr2433277f8f.29.1797403983431; 
 Tue, 15 Dec 2026 22:53:03 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5be5c819sm4132215f8f.29.2026.12.15.22.53.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 22:53:02 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 16 Dec 2026 06:53:02 +0000
To: Max Fillinger <max@max-fillinger.net>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 5
X-Gerrit-Change-Id: Ia780b2e1d33d72fe2ff38bca6561198d29c8f53d
X-Gerrit-Change-Number: 2416
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2416?usp=email>
X-Gerrit-Commit: 78e160b6021403a97b3c79f4c3dff39de7670985
X-Gerrit-Comment-Date: Wed, 16 Dec 2026 06:53:02 +0000
In-Reply-To: <gerrit.1796856616000.Ia780b2e1d33d72fe2ff38bca6561198d29c8f53d@gerrit.openvpn.net>
References: <gerrit.1796856616000.Ia780b2e1d33d72fe2ff38bca6561198d29c8f53d@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2ODU2NjE2MDAwLklhNzgwYjJlMWQzM2Q3MmZlMmZmMzhiY2E2NTYxMTk4ZDI5YzhmNTNkQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <c2d9b1c3a9ab7b8c2711d5485c409fdfb27100dd-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xdisw-000000002Wg-16SC
Subject: [Openvpn-devel] [S] Change in openvpn[master]: Check that
 remote-cert-ku is parsed correctly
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
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com,
 max@max-fillinger.net
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============5544692588046875443=="
X-Spam-Status: No, score=-4.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5544692588046875443==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="pQkHJt0Pu+k="; charset=UTF-8

--pQkHJt0Pu+k=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld, Max =
Fillinger=2E

R=C4=83zvan Cojocaru has posted comments on this change by Ma=
x Fillinger=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416?usp=3Demai=
l )

Change subject: Check that remote-cert-ku is parsed correctly
=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 5: Code-=
Review+2


-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/24=
16?usp=3Demail
To unsubscribe, or for help writing mail filters, visit http=
s://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: commen=
t
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ia780b2e1=
d33d72fe2ff38bca6561198d29c8f53d
Gerrit-Change-Number: 2416
Gerrit-PatchSet=
: 5
Gerrit-Owner: Max Fillinger <max@max-fillinger=2Enet>
Gerrit-Reviewer: =
Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenhel=
d <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@=
mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=
=2Enet>
Gerrit-Attention: Max Fillinger <max@max-fillinger=2Enet>
Gerrit-At=
tention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Attention: Frank =
Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Comment-Date: Wed, 16 Dec 2026=
 06:53:02 +0000
Gerrit-HasComments: No
Gerrit-Has-Labels: Yes

--pQkHJt0Pu+k=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld, Max Fillinger=2E </p=
>
<p>R=C4=83zvan Cojocaru has posted comments on this change by Max Filling=
er=2E</p><p>Patch set 5:<span style=3D"border-radius: 3px; display: inline-=
block; margin: 0 2px; padding: 4px;background-color: #d4ffd4;">Code-Review =
+2</span></p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416?=
usp=3Demail">View Change</a></p><ul style=3D"list-style: none; padding: 0;"=
></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn=
/+/2416?usp=3Demail">change 2416</a>=2E To unsubscribe, or for help writing=
 mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=
=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg=
/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=
=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2416?usp=3Demail"/><meta itemprop=3D"name" content=3D"Vi=
ew Change"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: =
comment </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
=
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"dis=
play:none"> Gerrit-Change-Id: Ia780b2e1d33d72fe2ff38bca6561198d29c8f53d </d=
iv>
<div style=3D"display:none"> Gerrit-Change-Number: 2416 </div>
<div sty=
le=3D"display:none"> Gerrit-PatchSet: 5 </div>
<div style=3D"display:none">=
 Gerrit-Owner: Max Fillinger &lt;max@max-fillinger=2Enet&gt; </div>
<div st=
yle=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc254=
9=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Frank Lich=
tenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none">=
 Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>=

<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@li=
sts=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Atte=
ntion: Max Fillinger &lt;max@max-fillinger=2Enet&gt; </div>
<div style=3D"d=
isplay:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg=
&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Frank Lichtenhel=
d &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerri=
t-Comment-Date: Wed, 16 Dec 2026 06:53:02 +0000 </div>
<div style=3D"displa=
y:none"> Gerrit-HasComments: No </div>
<div style=3D"display:none"> Gerrit-=
Has-Labels: Yes </div>

</body></html>
--pQkHJt0Pu+k=--


--===============5544692588046875443==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5544692588046875443==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5544692588046875443==--

