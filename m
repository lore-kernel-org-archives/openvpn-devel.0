Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11A45606A31A
	for <openvpn-devel@archiver.kernel.org>; Sun, 27 Dec 2026 00:11:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=LPlnlyyg;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=I6fGzQJ+;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=f2XtJb0L;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=BGMz9Ha4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=s+Y7IoZOVGTbZjw/pvZjRSucoEZWI663NI5DjI/ONi8=; b=LPlnlyygwr6Sc9I7knAujs23CX
	gT0ZjuOhRrFbD/L3bqRzIZIQ89lX4/drrECDqWRe52ynZmobnwKiaVjQQAyv7aai46r06qerTyoVX
	Pyaat1eMj6g60Koou6YL8tSyB0h7ikmW7NOEclgFlse5NrTls9svjljS7CLBlGEBAIqg=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xhbr5-000000004R6-1cGW;
	Sun, 27 Dec 2026 00:11:19 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xhbr3-000000004Qz-0xro
 for openvpn-devel@lists.sourceforge.net;
 Sun, 27 Dec 2026 00:11:17 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=CI2Cz4gevFc7g4HqN6ZKW07+MJMX+U/wrRM8ONTeMr4=; b=I6fGzQJ+o8ttEJ7EHSRuGZdt8Q
 7QKV872YAI9cvhegyPh8Yw9qZONP7FEimfmeBzbMRqI1pekYOw06Rx3Anr5ggqPfAuOd54aYoaqMH
 2OoKwnDby3xdobibof5bkvxGsd6K7wGWWTqAVJLMbtPJjxaf0UmEBzzO6Ta3KHlRUjgA=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=CI2Cz4gevFc7g4HqN6ZKW07+MJMX+U/wrRM8ONTeMr4=; b=f2XtJb0LKoHjoDH3WGYqttivZD
 edrwWwYaHacK1qk9idEnzh/KlwxAqRcIOf4C3AOYwUvUYk4xnVPB0UzPVgBoosRGcUPRoDmfKLykz
 NRMIrfgviLh2IObVNb+Bm5Og01dIjMXiM0xXXJLYpk3/A5AyKNDp4q/h1saQDNRXcK8I=;
Received: from mail-wm1-f48.google.com ([209.85.128.48])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xhbr1-000000004gj-3acA for openvpn-devel@lists.sourceforge.net;
 Sun, 27 Dec 2026 00:11:17 +0000
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4bba60271d7so39872625e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Sat, 26 Dec 2026 16:11:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798330269; x=1798935069; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=CI2Cz4gevFc7g4HqN6ZKW07+MJMX+U/wrRM8ONTeMr4=;
 b=BGMz9Ha4+q+Aqc95RMWPClg4+KtwYdiCWvzfVauI9VRx3BEEwYA4nZC4HwWYygRC5W
 kxf+zu0lpyALFM8UUa6sqqhDiUg8T/8P/TPTDQCP26qrNikrTVrDB5X/eFYMhs21YFg4
 OMIGOPFDyhB6rRxllKEeNBgUeTqq9pBup2+GHP5TdvSVwmwU6Mke9QGPmYB3343y4OGb
 +X9r/QOYEBGF7dzUit4ovKUqZHpFcgIU6Qb4sKl73vNy3Xw7lZBaBxTqorWHWphtiNq5
 +blptIupalBv7/V6xzr7K0RY7xM97FAsKbLeM46kWlrkC0orisgwb68rNg2Iammus1Og
 wPeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798330269; x=1798935069;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=CI2Cz4gevFc7g4HqN6ZKW07+MJMX+U/wrRM8ONTeMr4=;
 b=ThvrPYiJzLkuFRIL3Iu/pmsFUqzpKwdHfD6OTY8pYvS9szP/sDXp0PtGUoXpF46KZT
 5puzjHGlMUKRGOqMDpxNDeFG7mExHk54qJVDTtQK1enPkplVUMKcjtCWowT0lVdXSWHS
 YJCkGG8byRilLg8BYO3jM1mGITluHyDltCC3qC353EOgJJmF69fOB/FK6+RtvxugLSXC
 8W/bm55b8d9G2doavFXLqx6vG/QmXxYZmKRicaC/+PUap2xdkj7oP2xxBARQqDQ1doiH
 +q5fqreNIaV0WBgFuU0mTBBO5wQ99w2EPJmGDXf0gIklCE75htmgSADQOwEiWvvrBT5V
 khzg==
X-Forwarded-Encrypted: i=1;
 AL+hErH5XN1tf/KprzquXtWgx7rxCgjH8sSfz9pUeW7Z5o0wlyGBvpXG2boLSC9ytW5M6fAUHAEi1j6x5fcpf4UK@lists.sourceforge.net
X-Gm-Message-State: AB4q+uG5JL3xeUvko30b0G8ZAzS0VSKugMOKifOeYpqwt0KJLhaPmqCV
 8VIDluknMMuNlWVS23LgcU7Nm4RReQyeQXtUx6aK7UW7f+PvC8t5XyZRAN6DlXqgEy9g1McwirW
 WIBgFkvUk1fbpiHyseOqncBnP9QDxKFOPnAGj9yHwHG/V0ZoysBuA3BZn6NjS6yrerWLE
X-Gm-Gg: AZFdTZex+LvEJcFalLJf5hPbTMdI3poBmVWFknRHFbhBBvQYFwYEsPg1QCzPPf3bu2j
 qy8FCAOCVIgQgLGmYpQa9ks3vSb4Z5ZSwNS6uOu3faMLtamILrqM06etMyYhafVeVAAbIpvzs2S
 O6TDBAPootg+6R5iekxE0xHM809jjblSeOM8OnauI1Mvp8WJCiM4vCcKB8Mm7XznJIxl3X/dPJ3
 l/mT81nO3zeCZqGolsu7ACTnCoB4k/CxX/kryCtWpJ1OYy8I/8AhYdOdJcDXLg4IV4LtbnDQgfy
 lW28TUHP2PvkmN0Q1dszIZ59WCHEH7hANCbaqRm2zAV2iw0FjOQgMWhVUqjV8Dforo07J81LFrT
 9ou473vYB44CENCLP7nEpCsafxWZBX3/TPOYXmH+sif/T8h6P604VnCxkFwFVX3HgKmJ8j4Itfx
 807PMi7KVdQ53ebGpChcH/PV6aX0XD6o8+sy7RmYi3wIHnwDN9hPr8spiNoIBiEdc1o1uLrmczT
 f7s9DdblxGgdfMajbSc5w7L+XIGCSD/ZaScTeyO32eFE4XG4RI3GHTNFxYUnKHvaSri6gEX/i8I
 EkDz8Q0o+oEax39vCY413suCJ/hfN/+YJulOtC+QLrMmH+TJecEblsy/yc4DD/+huC0OvDDRrVY
 IdsaJsycmwmlLXtKY20fm7XGV/zfEeaByGHiGi9pi9I1Pb01XEmavLJ/LDcb+57iSFurrpkDsrz
 PWZV+o0VE0Thh1dr6wOI63w3Lab/XlytAognkUng==
X-Received: by 2002:a05:600d:82c5:b0:4bd:b7be:f2d7 with SMTP id
 5b1f17b1804b1-4bdcf8dc9a2mr242940145e9.32.1798330269164; 
 Sat, 26 Dec 2026 16:11:09 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb4d445bdsm588222725e9.4.2026.12.26.16.11.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 16:11:08 -0800 (PST)
X-Google-Original-From: "Arne Schwabe (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 27 Dec 2026 00:11:08 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I1c2e2a9cfe13ae7b32d1ed27a5faad00e60345fd
X-Gerrit-Change-Number: 2497
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2497?usp=email>
X-Gerrit-Commit: a2b4b21c210e0b62858d334a95d25774f55e0f06
X-Gerrit-Comment-Date: Sun, 27 Dec 2026 00:11:08 +0000
In-Reply-To: <gerrit.1798324426000.I1c2e2a9cfe13ae7b32d1ed27a5faad00e60345fd@gerrit.openvpn.net>
References: <gerrit.1798324426000.I1c2e2a9cfe13ae7b32d1ed27a5faad00e60345fd@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4MzI0NDI2MDAwLkkxYzJlMmE5Y2ZlMTNhZTdiMzJkMWVkMjdhNWZhYWQwMGU2MDM0NWZkQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <f5ea29381c61d8c62bfffcf8b1006afd71a7c56d-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xhbr1-000000004gj-3acA
Subject: [Openvpn-devel] [S] Change in openvpn[master]: ACC: ensure that
 base64 encoded ACC do not contain special characeters
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Arne Schwabe \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Arne Schwabe \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============7452363135803765322=="
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7452363135803765322==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="VqzGx1XRbrI="; charset=UTF-8

--VqzGx1XRbrI=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: R=C4=83zvan Cojocaru=2E

Arne Schwabe=
 has posted comments on this change by Arne Schwabe=2E ( https://gerrit=2Eo=
penvpn=2Enet/c/openvpn/+/2497?usp=3Demail )

Change subject: ACC: ensure th=
at base64 encoded ACC do not contain special characeters
=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 2:

(1 comment)

Pat=
chset:

PS2: 
> Yes=2E You are correct=2E [=E2=80=A6]
I feel doing full bas=
e64 decode here is just not something that we really need when the receiver=
 on the management side is aware that it needs to check that=2E That keeps =
the complexity out of the OpenVPN code path=2E



-- 
To view, visit https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/2497?usp=3Demail
To unsubscribe, or fo=
r help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?=
usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: openvpn
Gerrit-Bra=
nch: master
Gerrit-Change-Id: I1c2e2a9cfe13ae7b32d1ed27a5faad00e60345fd
Ger=
rit-Change-Number: 2497
Gerrit-PatchSet: 2
Gerrit-Owner: Arne Schwabe <arne=
-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mail=
box=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Ene=
t>
Gerrit-Attention: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Co=
mment-Date: Sun, 27 Dec 2026 00:11:08 +0000
Gerrit-HasComments: Yes
Gerrit-=
Has-Labels: No
Comment-In-Reply-To: R=C4=83zvan Cojocaru <razvanc@mailbox=
=2Eorg>
Comment-In-Reply-To: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>

--VqzGx1XRbrI=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: R=C4=83zvan Cojocaru=2E </p>
<p>Arne Schwabe has post=
ed comments on this change by Arne Schwabe=2E</p><p><a href=3D"https://gerr=
it=2Eopenvpn=2Enet/c/openvpn/+/2497?usp=3Demail">View Change</a></p><p>1 co=
mment:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: =
0; padding: 0;"><p>Patchset:</p><ul style=3D"list-style: none; padding: 0;"=
><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4=
px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2497?tab=3Dcomme=
nts&amp;usp=3Demail">Patch Set #2:</a> </p><p><blockquote style=3D"border-l=
eft: 1px solid #aaa; margin: 10px 0; padding: 0 10px;">Yes=2E You are corre=
ct=2E [=E2=80=A6]</blockquote></p><p class=3D"blocks" style=3D"white-space:=
 pre-wrap; word-wrap: break-word;">I feel doing full base64 decode here is =
just not something that we really need when the receiver on the management =
side is aware that it needs to check that=2E That keeps the complexity out =
of the OpenVPN code path=2E</p></li></ul></li></ul><p>To view, visit <a hre=
f=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2497?usp=3Demail">change 24=
97</a>=2E To unsubscribe, or for help writing mail filters, visit <a href=
=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p=
><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscop=
e itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link ite=
mprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2497?usp=
=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<=
div style=3D"display:none"> Gerrit-MessageType: comment </div>
<div style=
=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:non=
e"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change=
-Id: I1c2e2a9cfe13ae7b32d1ed27a5faad00e60345fd </div>
<div style=3D"display=
:none"> Gerrit-Change-Number: 2497 </div>
<div style=3D"display:none"> Gerr=
it-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-Owner: Arne Schwa=
be &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> G=
errit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<=
div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@list=
s=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attent=
ion: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-Comment-Date: Sun, 27 Dec 2026 00:11:08 +0000 </d=
iv>
<div style=3D"display:none"> Gerrit-HasComments: Yes </div>
<div style=
=3D"display:none"> Gerrit-Has-Labels: No </div>
<div style=3D"display:none"=
> Comment-In-Reply-To: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; <=
/div>
<div style=3D"display:none"> Comment-In-Reply-To: Arne Schwabe &lt;ar=
ne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--VqzGx1XRbrI=--


--===============7452363135803765322==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7452363135803765322==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7452363135803765322==--

