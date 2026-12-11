Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BE03606A338
	for <openvpn-devel@archiver.kernel.org>; Fri, 11 Dec 2026 13:40:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Wo+kUJm3;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=H74Me0Y+;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=AFNW4QKH;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=cbs/Km0l
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=iV5NEr+BvczOVx2oQPuUoJgjEv7P5uCmNE8INOvC73I=; b=Wo+kUJm3gH5vOhtkKhdu7I9kpt
	TUdySoHw3oLKoaPI6bgysCrd9S/9wLvUZTYMaxBDNkdmcTxHEaGM1K2I+z1Qfv+vLB6eARpuT5n+3
	NExPJvX9lVwB9V4Lw2uUTmfssaprNveDyboFNVs5srvLmTmDg3rE1rOb+r+K+cu/cQnc=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xc0rD-000000000zZ-1mGd;
	Fri, 11 Dec 2026 13:40:19 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xc0rC-000000000zT-0fbf
 for openvpn-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 13:40:18 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=+jRHEDtAOq7TYzf0S2PLhXzTRnGRk2k6dLe8t4UWUiM=; b=H74Me0Y+f8qUZDUrjWxZX914J4
 MC+fe5Vn/dxHmf8qxg5ltFAhvVwoTlwPCpXRMDCUNMed+euvLu8kiFsY67cHgcZsU0Gts6Uf5StB0
 yu+7ZZr56/KxJEfthx4+K1Mdy289HTPkWubm2m6YWwheWF3xSp2tSgKTb7FeOWhEs2V4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=+jRHEDtAOq7TYzf0S2PLhXzTRnGRk2k6dLe8t4UWUiM=; b=AFNW4QKH1AgyKG/OzZ2O56m+Qd
 ckgrbiRL+FFLvJTdRAeP5sUH6vAZD1+l4NiDX4wkA/8xAG9nu3QC5PKthP/cxbqZpAVcMG/6vDx1T
 v5TuzEbdkmXU36SX3Rv9YId9RNjDkgof3NyzULg74d/d849Wcr1HxcpBF/OBd8ZLiOEY=;
Received: from mail-wr1-f42.google.com ([209.85.221.42])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xc0r9-000000001XA-1ZT6 for openvpn-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 13:40:18 +0000
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-4a34ffd3e39so587122f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 11 Dec 2026 05:40:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796996409; x=1797601209; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=+jRHEDtAOq7TYzf0S2PLhXzTRnGRk2k6dLe8t4UWUiM=;
 b=cbs/Km0lo/cnzRuXMJe9hcrZa163xVOdmiDpuy3Cp6RUj1u5zszYHJFYyka7hNhCj4
 7/1joTcE1waVxmgvDHVBSuz38rkSVPyguy0rmlE/HSlf9nK1sZOmwNeN7Ney9nVR3BhX
 QY5Mq9S1oVsUyAGuLXcKOHloHjCnH7wVvGWpL41rEbtmmbZJ6ED4kj6/bKOldBqrbwKP
 c7hta0NuzzI0/yameh9sywz1D0X5LyRD3U6PWv+flCqfRQmt+59BZlqj5KCRFWV0tGCk
 rvo2ISgn7qdeDOYRoApfDvHIOYg2ZjWzyZP7NMnfcVpBcY9Mn0Xr3uftcdwAicisAcDK
 XetA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796996409; x=1797601209;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=+jRHEDtAOq7TYzf0S2PLhXzTRnGRk2k6dLe8t4UWUiM=;
 b=J6PGZcTjFsQXzI1i6yp5phwoeBT/Adwi3PUADgyhunbKQod60S/gSlsL+seaVpcnfu
 /t3SYSGzUMhjhwItJEyJY5mQBjpqSI0buWqNQ3D4y6DLXqzp4M/gtE3FthSCygB81r+u
 8hIEHMDe7X3xligNK3qeUXhcxyPI3Ga9bLAtCh3L6sAQ0lCle+EqBgJYu2oNo43W1pQt
 ICHnD8OsV0pXu5IuDpNVjkxoIO8X+iXEvbbYw3p07Yna7N3Nay4vB/OIr8cJRZXqHGUc
 jREB0vuxxTO5eoffOc1LTe18gcboMAqlnssYUicM2eLqV8BOlzVwMFxgzubaIfOm86K3
 JIVA==
X-Forwarded-Encrypted: i=1;
 AL+hErGBkFmdo1W+Fm1/6Ycmmm3k/8rz9qiTbFdncvIOIU1iUB2VmiV2sKzDE2kkqHQzDj2tyI928N3Emm5StvP0@lists.sourceforge.net
X-Gm-Message-State: AB4q+uFMdC3Ao07MJykyzCWzQErCur9NN5XaOshTFHDt6rbaZHseCCaJ
 X9e2OAe5VYVKMuHvvx1Heq7hkm9zqeO7ZHjGpFTYjRwj3yV+0JSZBxIPtbAnADYWjwxOYwNdYxQ
 8mevOvM0WuM6/ENuFI4A+gUjn6gO9tGM0tkOKpXgifzwbY651aAakOwHEuUCJOHksEn98
X-Gm-Gg: AZFdTZd4EPIHwPH+hKQCcr/ARRuyUt7gzU9uTznwu8NX0x8UBHaiwuB16L5FPIbdjLK
 NhlADVB6NQwBk6W//qkDflu1R3/sZ9oGMlhXfRvl/UVyjG7oIu12TbeSB8tCGOxj6yES7XQBD+X
 JEyRM/jzq1F+Ac0jlilxwYTXyCCQrT0p1HOChpRq98fYTiO25ApnuWb/DS0qAOIuBgxw1c6fb/2
 h2U8rzoOwiuJazeAse0f6V6TMF0Ij42rNXOdNWzxDepFnwzM5stE45TlH8C1zC0WJyo1aQoIH8I
 58GdOJpvYIskchuVDsX+VmXwHXS7V4YbjSxrD5vpdo8yTN2YinpcKJcfoopzK1tWpZj0UN0WdZN
 uZCbRz4Mn5gb4QpWpUZyeX1WjKPw0bjOkGSgGAR+23CYLSgJuxZ9NRkDFpXdPN5e03g8Pm5Q/Bp
 pE3xVVcWHXhkLmXpN4wcZRqd9OwsGsSmB7G7G4YLYIAanXQNk4IFLf1Tb/kbveBimuli1FGzc6X
 82y5EGDia2HEWx4E6KAwQ4jO8m7sJHLcBcXxqX5e9WaQ5Txv3+QNs76jcWSjHDsjfBzgcMWgJIa
 n8c+1hvu5KNrHxeeMaSMlByYE/0P3GaN83tVztfztQ0+4Dt359vE9gUZZJimU0dR6kz58rCHaNO
 ETBYyLHMCZvM5QGuVf2At2dU5mE9Jkbla11ZPdJwYKqx2srjR5Mr164D5WetQk1gvUQ4iNKlJfc
 nFHEk7mZ5ixQKRGAK676hgINOuRW23CErGGjKW
X-Received: by 2002:a05:6000:4509:b0:4b7:7db4:2cd8 with SMTP id
 ffacd0b85a97d-4e33d82a1cemr3327105f8f.35.1796996408604; 
 Fri, 11 Dec 2026 05:40:08 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e3418b336bsm5767054f8f.13.2026.12.11.05.40.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 05:40:08 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 11 Dec 2026 13:40:04 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I027a4a354b355f562849b20a893f3121946b9ad2
X-Gerrit-Change-Number: 2418
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2418?usp=email>
X-Gerrit-Commit: 492f6082dc18ba60dac415c40e369c6359cad01a
X-Gerrit-Comment-Date: Fri, 11 Dec 2026 13:40:04 +0000
In-Reply-To: <gerrit.1796940890000.I027a4a354b355f562849b20a893f3121946b9ad2@gerrit.openvpn.net>
References: <gerrit.1796940890000.I027a4a354b355f562849b20a893f3121946b9ad2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2OTQwODkwMDAwLkkwMjdhNGEzNTRiMzU1ZjU2Mjg0OWIyMGE4OTNmMzEyMTk0NmI5YWQyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <0bb14f37ee3979c7ba7552886a9f282a46ce5e8f-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xc0r9-000000001XA-1ZT6
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: mtu: Make BUF_SIZE
 a size_t to avoid conversion warnings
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
Content-Type: multipart/mixed; boundary="===============6176855147222742361=="
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6176855147222742361==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="JF1kEfj2s+E="; charset=UTF-8

--JF1kEfj2s+E=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld=2E

R=
=C4=83zvan Cojocaru has posted comments on this change by Frank Lichtenheld=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2418?usp=3Demail )

Change=
 subject: mtu: Make BUF_SIZE a size_t to avoid conversion warnings
=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 2: Code-=
Review+2


-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/24=
18?usp=3Demail
To unsubscribe, or for help writing mail filters, visit http=
s://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: commen=
t
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I027a4a35=
4b355f562849b20a893f3121946b9ad2
Gerrit-Change-Number: 2418
Gerrit-PatchSet=
: 2
Gerrit-Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Review=
er: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan =
Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@li=
sts=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc25=
49=2Eorg>
Gerrit-Attention: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Ger=
rit-Comment-Date: Fri, 11 Dec 2026 13:40:04 +0000
Gerrit-HasComments: No
Ge=
rrit-Has-Labels: Yes

--JF1kEfj2s+E=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld=2E </p>
<p>R=C4=83zva=
n Cojocaru has posted comments on this change by Frank Lichtenheld=2E</p><p=
>Patch set 2:<span style=3D"border-radius: 3px; display: inline-block; marg=
in: 0 2px; padding: 4px;background-color: #d4ffd4;">Code-Review +2</span></=
p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2418?usp=3Demail=
">View Change</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p>To=
 view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2418?usp=
=3Demail">change 2418</a>=2E To unsubscribe, or for help writing mail filte=
rs, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">s=
ettings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessa=
ge"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/View=
Action"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2418?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/>=
</div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment </di=
v>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=
=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"=
> Gerrit-Change-Id: I027a4a354b355f562849b20a893f3121946b9ad2 </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Number: 2418 </div>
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
lay:none"> Gerrit-Comment-Date: Fri, 11 Dec 2026 13:40:04 +0000 </div>
<div=
 style=3D"display:none"> Gerrit-HasComments: No </div>
<div style=3D"displa=
y:none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--JF1kEfj2s+E=--


--===============6176855147222742361==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6176855147222742361==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6176855147222742361==--

