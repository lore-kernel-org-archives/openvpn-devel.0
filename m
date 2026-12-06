Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1CC1606A31F
	for <openvpn-devel@archiver.kernel.org>; Sun,  6 Dec 2026 18:31:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=g6i8nJpP;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=CcIgfgT1;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=SZx0VyKx;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=E613zkn3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3GdYJzAFqOTlLVHUziGoSQKbFMxK+NJeegI4zVFnOO0=; b=g6i8nJpPJ9apIXHGEKzvR1Lc4n
	RkhffeGrUEcZb/bHhOToFmf9qqf2RMXUh8d0NCm2cxcOcnfkCodj0QCsk1J17ADx3Uu6upg6aAvKy
	plI5bOk1HStTcNMSHp7XRFRKuVWXdKV5h8dMJZeJkuujyvtontgfA3vSaRpc1RDzFO9s=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xaH10-000000008Kp-3pGg;
	Sun, 06 Dec 2026 18:31:14 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xaH0z-000000008Kj-2jzK
 for openvpn-devel@lists.sourceforge.net;
 Sun, 06 Dec 2026 18:31:13 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=lUDvIMOVVNlLap/SjPv8kbaK1tRcOn3CYpJfuLstS/w=; b=CcIgfgT1jc5ziAkp7DG38h/AQK
 9kq1FReTLgxMAxFKp4f4z0Yhor9G+oEHD0FLYMJLKjGL/d6wWMxHSjfJCYINSMsM+BaQ7R4d9ODfp
 4WjnLY61LTEmPYDNcv/4Nm9Ub0wHEMijttg1TpUau59akk2y+PPnBpr0B+DNK6bRf1Ug=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=lUDvIMOVVNlLap/SjPv8kbaK1tRcOn3CYpJfuLstS/w=; b=SZx0VyKxMAljKo9aeDaYI3lE1r
 0vw5PamZUrn6o1H9PkZNwTU9pCRns3p2GYhu2ojht6JZI4DcTKdSa8BK4pDgDEj4V+shUt7pRMV6m
 B5JhuNqkOP2g2MXIggHaBh9qtL5IH+ZPOs4RBufeBFhnDhvdG71W2AZphvEnIsaUGwkk=;
Received: from mail-wr1-f46.google.com ([209.85.221.46])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xaH0y-000000003rK-1OBp for openvpn-devel@lists.sourceforge.net;
 Sun, 06 Dec 2026 18:31:13 +0000
Received: by mail-wr1-f46.google.com with SMTP id
 ffacd0b85a97d-4c3f0acc1easo1780427f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 06 Dec 2026 10:31:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796581866; x=1797186666; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=lUDvIMOVVNlLap/SjPv8kbaK1tRcOn3CYpJfuLstS/w=;
 b=E613zkn36EcBxaVqbyzLc1rUo/NbahxagioqsNxQDwNdU4f6hAurSGm7w0RoelIinf
 yhL+bRCl0gFOu1GViIKt66KOpZyUwV9fpwr8RFTbAMmJbotHlunE5qQrab+jBsJ2ccLr
 MxFr4J5X5+PJVKoXjIAWzajW72B2hm+LstlxIQjxUJAQtBM1GzF+tjTe3XBXiU9xsmPP
 vIIePxr7vWCHJftwJA/3zctVrYQOfiYIN1CBOJzoJ+wP1G4h/O7ykyigK7vLyOR6UcZk
 wW0ifPA8QmaePvMLv5SexktQY9+hUXpfampIrSDRP/E1QFjiPhkH8norF3jHIausg6fi
 XTXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796581866; x=1797186666;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=lUDvIMOVVNlLap/SjPv8kbaK1tRcOn3CYpJfuLstS/w=;
 b=QYjy8uauFoU234T3oy+i9KsSh/SbVDrWag7EsEvfUceM6/ZjGH0BOExo0/mhJFD2X2
 A4wfncYB8NTyIVTOUCqPkn8QIXJONe+xDK7JVFdnBEHKX/vhFPJheSPR7sua7MY0aITa
 jjCSX1LmsTok4cib93+VqSeq2I51lP9KSxhyT/heIynW0zar31rLb8dygaVobFVTGK5J
 tpDtFHJWkQO53nAlEbBiBHdzH2DwkCkAwMI/auLq/gQLfU2odh15keeSPy1EQQyxBINO
 zudf/e+ImlHBruBlaIA8Cjp9/MBi8WC/yKz624pjofZWKI9Jgq8vIomxReAyelvjxkn5
 oNfA==
X-Forwarded-Encrypted: i=1;
 AL+hErFIUL9q08kOR3x4v7IrFRg73NXnIqlk6+CLH0MEWSKT+yy5TJ1Lnlhedpbif30w/6VGsj4DQhbEFrNFxpHR@lists.sourceforge.net
X-Gm-Message-State: AB4q+uEOnP8WwkpiiCl5S61P77rw+KnWB3DQKHRpi8O0pgYkrhaPL4eo
 HUS+1vL6McCUE8o7fiXny2LDUIU3x2B5maFkkQ5uvPjMePS0j8sf5MBNk/txdhInQTUeGtluoyQ
 4VqFU2PbT7ia8e0cgpFOmp3uuyDraCiun+6/596LiMnKuunOkZ0t+GJNwXq/iiyAIvrcd
X-Gm-Gg: AZFdTZc6PzAAm4sbpz1jVeKg3PoVc0OLzqizxuv3fXy04THwRCTrWPfok6FrxRUeT+p
 tyFGr/EvDdwjR8vvP0bjIIGvoNYJMrmbT2f8Y1rta52BLjHXP8PoGXxz1K3dyolhRqYYwWoeq0D
 P64AIMkK2no3tg+p0e8TZv52K+Trjm0GcDMSCiHkNkUyFIIPngk5nGQLb7iWMq5p2DNpGjjS/tV
 YdhE9oq1Apg8tzuvX3HA7XYL/szc3/QPswNNxIJK+n0d2d/WAfdphIm4Tnd8/7qhTy1ixUJagKH
 VwNAhZYZifNWeqU+HsDh7dVni0vSVcJWVBGSZe7kXOI3UNIYB85KwSEacCXiQBA/U3F1qYRIdhQ
 Vy6cgNpc1BlBYHV0KOBIRYQPQBAJ7briYIuX+sfrA4LAiqGCfX0fEpp86/BOuQaUEXH814OnPmz
 lqWesMZx6EruCt7i2dYxovZF10+nzmdcTt0xVfmbhGu9iJUri5WhJh942kUlHLqCah6xFU5ixZ3
 FfJXOZPL7DYSo+NxDXOUzaZPQrzPnavPTjT4JskhHhGG2vU7aUoVtGRPb0xfs+5Lj3+MAKTYU0S
 DkEwUr1v94ReGeoHr334HmUoBSnve8zNECnNbJeTyPzbNdrmzyPIrXCykzWmHi1YuLUPQ3hMNLM
 0FrU9c36QBlA6RnGUx4qCXDzqN3YADVG7o2REibJJvhhQeGTf6Kd7GnvLaFgUeBtYFRf24mygm1
 axhJxCXzD12/w3mw==
X-Received: by 2002:a5d:5955:0:b0:4a9:6c58:178a with SMTP id
 ffacd0b85a97d-4cf498bad3cmr18312330f8f.12.1796581865667; 
 Sun, 06 Dec 2026 10:31:05 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d17435e021sm18150745f8f.50.2026.12.06.10.31.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 10:31:05 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 6 Dec 2026 18:31:04 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: Ie9b2723486214232aad33991b267dc0ff4d1c535
X-Gerrit-Change-Number: 2150
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2150?usp=email>
X-Gerrit-Commit: 018c5b85800d8c11d29933e9b38996cbd7f6af42
X-Gerrit-Comment-Date: Sun, 6 Dec 2026 18:31:04 +0000
In-Reply-To: <gerrit.1794064436000.Ie9b2723486214232aad33991b267dc0ff4d1c535@gerrit.openvpn.net>
References: <gerrit.1794064436000.Ie9b2723486214232aad33991b267dc0ff4d1c535@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk0MDY0NDM2MDAwLkllOWIyNzIzNDg2MjE0MjMyYWFkMzM5OTFiMjY3ZGMwZmY0ZDFjNTM1QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <65c760ff1c902fb8b94c8e02dd7b3544d04f68c1-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xaH0y-000000003rK-1OBp
Subject: [Openvpn-devel] [M] Change in openvpn[master]: route: add
 route_exec() for the per-OS route commands
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Gert Doering \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============3398827714311947722=="
X-Spam-Status: No, score=-2.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3398827714311947722==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="TnBeP8vuoCw="; charset=UTF-8

--TnBeP8vuoCw=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E=


Gert Doering has posted comments on this change by R=C4=83zvan Cojocaru=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2150?usp=3Demail )

Change=
 subject: route: add route_exec() for the per-OS route commands
=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 3:

(1 comm=
ent)

Patchset:

PS3: 
> can you rebase on top of the now-merged freebsd ro=
ute patches?  I haven't tried applying it, but I'm [=E2=80=A6]
oh, it has a=
lready been rebased=2E=2E=2E will look into it ;-)



-- 
To view, visit ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2150?usp=3Demail
To unsubscribe, o=
r for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/setti=
ngs?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: openvpn
Gerrit=
-Branch: master
Gerrit-Change-Id: Ie9b2723486214232aad33991b267dc0ff4d1c535=

Gerrit-Change-Number: 2150
Gerrit-PatchSet: 3
Gerrit-Owner: R=C4=83zvan Co=
jocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@=
rfc2549=2Eorg>
Gerrit-CC: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-CC:=
 openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: =
R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Attention: Arne Schwabe=
 <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Sun, 06 Dec 2026 18:31:0=
4 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: No
Comment-In-Reply-To: =
Gert Doering <gert@greenie=2Emuc=2Ede>

--TnBeP8vuoCw=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E </p>
<p>Gert Do=
ering has posted comments on this change by R=C4=83zvan Cojocaru=2E</p><p><=
a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2150?usp=3Demail">View=
 Change</a></p><p>1 comment:</p><ul style=3D"list-style: none; padding: 0;"=
><li style=3D"margin: 0; padding: 0;"><p>Patchset:</p><ul style=3D"list-sty=
le: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p sty=
le=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/open=
vpn/+/2150?tab=3Dcomments&amp;usp=3Demail">Patch Set #3:</a> </p><p><blockq=
uote style=3D"border-left: 1px solid #aaa; margin: 10px 0; padding: 0 10px;=
">can you rebase on top of the now-merged freebsd route patches?  I haven&#=
39;t tried applying it, but I&#39;m [=E2=80=A6]</blockquote></p><p class=3D=
"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">oh, it has=
 already been rebased=2E=2E=2E will look into it ;-)</p></li></ul></li></ul=
><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/21=
50?usp=3Demail">change 2150</a>=2E To unsubscribe, or for help writing mail=
 filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Dem=
ail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/Emai=
lMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eor=
g/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet=
/c/openvpn/+/2150?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Cha=
nge"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: commen=
t </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div s=
tyle=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:n=
one"> Gerrit-Change-Id: Ie9b2723486214232aad33991b267dc0ff4d1c535 </div>
<d=
iv style=3D"display:none"> Gerrit-Change-Number: 2150 </div>
<div style=3D"=
display:none"> Gerrit-PatchSet: 3 </div>
<div style=3D"display:none"> Gerri=
t-Owner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div sty=
le=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: Gert Doering &lt;=
gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-CC: =
openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div s=
tyle=3D"display:none"> Gerrit-Attention: R=C4=83zvan Cojocaru &lt;razvanc@m=
ailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne=
 Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:no=
ne"> Gerrit-Comment-Date: Sun, 06 Dec 2026 18:31:04 +0000 </div>
<div style=
=3D"display:none"> Gerrit-HasComments: Yes </div>
<div style=3D"display:non=
e"> Gerrit-Has-Labels: No </div>
<div style=3D"display:none"> Comment-In-Re=
ply-To: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>

</body></html>
--TnBeP8vuoCw=--


--===============3398827714311947722==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3398827714311947722==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3398827714311947722==--

