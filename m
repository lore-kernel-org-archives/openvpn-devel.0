Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB7CD606A31A
	for <openvpn-devel@archiver.kernel.org>; Fri, 11 Dec 2026 13:44:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ByLfYIDP;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=gTioprv8;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=a57vf/zN;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=BeLjZfyv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yTQJpcXhkYm332CztyEKP1VWUEChaLrCJbpjuSsQwW8=; b=ByLfYIDPkOZ62oNgGKUPiostvR
	i9cDz8231kvExn/2/yARaeZg3lA8mh/wTmrQSuKo1jFHZJhHFkZaVH3SEWWn6QhCRFLOwgDD3qaA6
	nFdE8mCFxvxw8fehWkLv9kz5MrO8WBd3kHL1biTsnKcgbdIGx9ocQa04k3tNJi7PaDUo=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xc0uv-0000000088H-2vWq;
	Fri, 11 Dec 2026 13:44:09 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xc0uu-00000000889-15uZ
 for openvpn-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 13:44:08 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=bfjcbISLHdo8IA49QMVzWEXiH43nX+01AYVHQrgrqIs=; b=gTioprv8Pzjmoq3+wCs8mKdQV3
 DeXnbGUaizhcc4MZHxaQlkfYT4YKA2OfqX8QaXps0pAFmzktgdm3rfLFMQWPcshOykUYmp/CnVUDt
 g9H8pA+414eOTHa5HsKn6N95N93c8QdN2Nqeodp+dyTWVSc5+xPxs0R+I33mQkoVtK/Y=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=bfjcbISLHdo8IA49QMVzWEXiH43nX+01AYVHQrgrqIs=; b=a57vf/zNAXaTUHIJ1SMcERDuiG
 6Sq5nQL2KcMVx2Ep2knVtwAR+gWsRgCqyskhw+FOkxR6t1QQlaWxrJnF+vNtemC3Ivoi+H8wiW2up
 bazevHads1DZ8ZoswiUoSXNXYinqd5whsEub4YE5bQImr3F1BaQcZEt3WkFjxPHAKglk=;
Received: from mail-wm1-f48.google.com ([209.85.128.48])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xc0us-000000001ep-3cT0 for openvpn-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 13:44:08 +0000
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4bc1b6e4ef0so8737055e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 11 Dec 2026 05:44:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796996640; x=1797601440; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=bfjcbISLHdo8IA49QMVzWEXiH43nX+01AYVHQrgrqIs=;
 b=BeLjZfyvPZhyOoEHlq8StMv9qYtcohGYt+b5frxxN0bxeunkvxK+Y8MKtrn2B6BQzI
 VeP8cNbZmRTfmswgveNg3JSW7ABv6d/EYHwhltAe12tzUm9213uQwOxWU6Y2I2amLOC1
 xlTWUwHknpjZTftA6QnG0XbZdzLzOGO8lxXtoBZudbN4+KThSArp7J1J0hvK8S0BhrtH
 iy217sNIqwhzGbAd41UzvnfBnfgJmdDdklRmwfv42uUOMwm3wd3LzQQInDnJqG6Wq7Wh
 aokf9uG5lvthQm1Q6RPn+3UUudSA/gUX5Te489A+NRy4vWYXqHLquicCNjLxfVJ5gkiD
 73wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796996640; x=1797601440;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=bfjcbISLHdo8IA49QMVzWEXiH43nX+01AYVHQrgrqIs=;
 b=T727/CcGYf7BaLZR96Q3jgwYGpUk+5LXj+bAgDSprVVO/Ok7tgROS8CXGeavIhjQSF
 btrIn5luDrQWPzxeavhVanEV3JFcRP+03I4ETp5bQhqCATg/sTgI6TpfHTCdYVp71gc3
 e3cSZmGiEPDUfOaqKaANkQSfK0AqtDwKtozfpxmxkr66z9AENjxUi+bgG6hvydp2zPG1
 eiZKfNCscZrI50+HZBx724JvXouEw1f8HsPVf1ZSMwAx+VOXqf0Ym3FmoMbCa/QtdKJw
 +C7BlczinCFVMsQ7vEZuJgsRB7QkBVg0KmaTxGNF77Unvk2cMw0H87BdcxjAI6SHJlIc
 XBgQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEQkTMPGX51ae/YO4DduGXB4UGaqOB9bZ+pW7sJvLLeIaH9gQ2QlrMuUv5qIolLkOrKC8ptNPNlJjnlK2O3@lists.sourceforge.net
X-Gm-Message-State: APuU4Z+rvxq1QJxBUJCyoJSC1hSoeuY/LRNKuly5JECDAex+cSxlCWQS
 OxOOJsDaWTrNwmeuFvtZ1Sl01hJoEYIVlUZJKHH/4mSW7C0bZNU+891WTutvho9qrbrxIcCkmbM
 Kd1lgM4iyoaTAQog6MgCe4EjAkMLRKZHL7oujAgssCCoufKpaDrAHiYezSENgLzJuMaZ6
X-Gm-Gg: AZFdTZdHgAEgU8pibt2OWyT4Hu8bAytuIyL2wKdUyKxo5zxUF8hpz+tP2kTbQDmh68t
 RJAVkOd7uE/hro4T9SIaWUUR+8TuVxz9OrPU9xqJRLxbU6MzYEISkN/3Ai/jHrzHLqNdxP4cdPb
 luIo7QGOZ2+21HxSGlAMVebOf9ar5ZNxFBNnPCjqrEpJ30tA3L6HWBpdqaI9QSOksncL4w8SPSq
 oa6Nj8TRMJgyIH2lBpNcc5PoDUtOloABOBERGEmf8AvtrYQ9zkaf0jv2PAHeTNNLRJJ0POteGNJ
 BjM/ivpZHJUR8/82uqP/fYuAEls0lz+5mgSiala3YWi1CHfPBw2kpVBfUsvjPN6mdqTDOlXIc3E
 I3IeUwrTKwfieqlK4P940JY97oemrn/l/i+Jw+GU1o7EtUPV5iBYu+BMoW9NJrgseV/2XEaLC4m
 /ra704V4q4k3YBaSNASaMVGCHL8OctADdGh8iWIP/6eirtoF31f1M+sKmZeij6sKmXZLyVGMDqC
 fl6E3+K9cEshsCJn5WN0k4Pq2H3cl4e+s3oqN6HBPlpboKwqDWDIcRwmlaoHp98jYU295nRgovi
 jWfSj2p53eyIvPFXN3aSnpJtIpvJSbb2zpmhMmZ4l/P5up74iVhLQXgSV0HIwSzd2roN98p/k96
 7aZWjLB32SGRmgxhULxo9LY4u0o0l1R9dqdTJUn58jH7IcbZbGLf8Ltv67HwFRtfDN8BpNss9kY
 lrAu2KqsqDnnnlVL2IgbeVPaEhOLpTNB9omeQ7fVTWpTGfTY7YLnFWWNnS6w==
X-Received: by 2002:a05:600c:c094:b0:4bc:1cb3:ce9d with SMTP id
 5b1f17b1804b1-4bc27a59195mr43116735e9.35.1796996640060; 
 Fri, 11 Dec 2026 05:44:00 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e33f5f9596sm5532587f8f.7.2026.12.11.05.43.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 05:43:59 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 11 Dec 2026 13:43:57 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I0b6b511695ffe5064f97bb736ed998e2d2e342af
X-Gerrit-Change-Number: 2419
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2419?usp=email>
X-Gerrit-Commit: c24fc2b3448293662b706901cc87ebd831a1e9d5
X-Gerrit-Comment-Date: Fri, 11 Dec 2026 13:43:57 +0000
In-Reply-To: <gerrit.1796940890000.I0b6b511695ffe5064f97bb736ed998e2d2e342af@gerrit.openvpn.net>
References: <gerrit.1796940890000.I0b6b511695ffe5064f97bb736ed998e2d2e342af@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2OTQwODkwMDAwLkkwYjZiNTExNjk1ZmZlNTA2NGY5N2JiNzM2ZWQ5OThlMmQyZTM0MmFmQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <cbdccb7e943aebe0da1cc48acfc9d9649c1a2f9b-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xc0us-000000001ep-3cT0
Subject: [Openvpn-devel] [S] Change in openvpn[master]: platform: Fix
 various sign conversion warnings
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
Content-Type: multipart/mixed; boundary="===============9057171653555247391=="
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============9057171653555247391==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="QMDswn7cyYo="; charset=UTF-8

--QMDswn7cyYo=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld=2E

R=
=C4=83zvan Cojocaru has posted comments on this change by Frank Lichtenheld=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2419?usp=3Demail )

Change=
 subject: platform: Fix various sign conversion warnings
=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 2: Code-Review+2

(1=
 comment)

Commit Message:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2419=
/comment/11303e5f_51747467?usp=3Demail :
PS2, Line 11: - Explictly cast tim=
eval members in
Typo: "Explicitly"



-- 
To view, visit https://gerrit=2Eo=
penvpn=2Enet/c/openvpn/+/2419?usp=3Demail
To unsubscribe, or for help writi=
ng mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail
=

Gerrit-MessageType: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
=
Gerrit-Change-Id: I0b6b511695ffe5064f97bb736ed998e2d2e342af
Gerrit-Change-N=
umber: 2419
Gerrit-PatchSet: 2
Gerrit-Owner: Frank Lichtenheld <frank@licht=
enheld=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Ge=
rrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: open=
vpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne =
Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Attention: Frank Lichtenheld <f=
rank@lichtenheld=2Ecom>
Gerrit-Comment-Date: Fri, 11 Dec 2026 13:43:57 +000=
0
Gerrit-HasComments: Yes
Gerrit-Has-Labels: Yes

--QMDswn7cyYo=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld=2E </p>
<p>R=C4=83zva=
n Cojocaru has posted comments on this change by Frank Lichtenheld=2E</p><p=
>Patch set 2:<span style=3D"border-radius: 3px; display: inline-block; marg=
in: 0 2px; padding: 4px;background-color: #d4ffd4;">Code-Review +2</span></=
p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2419?usp=3Demail=
">View Change</a></p><p>1 comment:</p><ul style=3D"list-style: none; paddin=
g: 0;"><li style=3D"margin: 0; padding: 0;"><p>Commit Message:</p><ul style=
=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 1=
6px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2419/comment/11303e5f_51747467?usp=3Demail">Patch Set #2=
, Line 11:</a> <code style=3D"font-family:monospace,monospace">- Explictly =
cast timeval members in</code></p><p class=3D"blocks" style=3D"white-space:=
 pre-wrap; word-wrap: break-word;">Typo: &quot;Explicitly&quot;</p></li></u=
l></li></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/o=
penvpn/+/2419?usp=3Demail">change 2419</a>=2E To unsubscribe, or for help w=
riting mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settin=
gs?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=
=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://=
schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/2419?usp=3Demail"/><meta itemprop=3D"name" content=
=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Message=
Type: comment </div>
<div style=3D"display:none"> Gerrit-Project: openvpn <=
/div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=
=3D"display:none"> Gerrit-Change-Id: I0b6b511695ffe5064f97bb736ed998e2d2e34=
2af </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2419 </div>
<=
div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"display=
:none"> Gerrit-Owner: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </d=
iv>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-ope=
nvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer:=
 R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"di=
splay:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=
=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwa=
be &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> G=
errit-Attention: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<=
div style=3D"display:none"> Gerrit-Comment-Date: Fri, 11 Dec 2026 13:43:57 =
+0000 </div>
<div style=3D"display:none"> Gerrit-HasComments: Yes </div>
<d=
iv style=3D"display:none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--QMDswn7cyYo=--


--===============9057171653555247391==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============9057171653555247391==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============9057171653555247391==--

