Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2243C606A31D
	for <openvpn-devel@archiver.kernel.org>; Mon, 14 Dec 2026 10:25:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Ektm73rp;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=SfUo1vVL;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=JTdzMqFl;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=BP7dKuN2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LK0WeafhWGSEy/jvsNiEhgwh6+vQhAQNB77Y3uSKJwg=; b=Ektm73rpcGo4SDfh4yo/K6rpnY
	Esx6h3AwHjd3+xy2GbHuEtXlWdEgpTgKuQLddGGUEp2ARBXOMDkAkcP6jCyal+gyXHhIZG5qaLpYf
	+OhHgR6CgI9ExIPAv4DhAGN/zEl8CH/BhTqYGAJJaXPdAkFXweFt2970b03bhNVy6Oh4=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xd3F1-000000000RD-2rjb;
	Mon, 14 Dec 2026 10:25:11 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xd3F0-000000000R6-10he
 for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 10:25:10 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=q7FywQYH1X0PvXzXIiZDhIGeytPThRCKC+q9/hpgcco=; b=SfUo1vVLrY/BMsiwYVvtNb/6dZ
 BKYW1AUcWpFpADvZw57YLKt0Lw3HGI+++QazgNfNUBeaukfoMaZ1wYmQESTHxcKO51sREssafx/hv
 3Kk3kcgi2y2LnSto+EO430gt9Csyxsfs6sj//uu/fF0A2qSsSDv1kiu/hEm5M+jX+PYk=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=q7FywQYH1X0PvXzXIiZDhIGeytPThRCKC+q9/hpgcco=; b=JTdzMqFlPGXba8iyxnE1vLAzR/
 foZTEZtIHUpTj/4lmpyTO3VmTXcC5kvHYljMEPrpro0/PD4j4lKYqPZc06xshBmpw5w74geyzSK0c
 N/FQzrTwqxc09pW/D0iYBnaFk1ks3pP95PK2qnYuKb6eIfHa4Yu5NKMk3raipZyef1Wk=;
Received: from mail-wm1-f41.google.com ([209.85.128.41])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xd3Ey-000000006Qy-3f9g for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 10:25:10 +0000
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4bc254f61cdso28616605e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 14 Dec 2026 02:25:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797243902; x=1797848702; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=q7FywQYH1X0PvXzXIiZDhIGeytPThRCKC+q9/hpgcco=;
 b=BP7dKuN2GSA5+180WhI6zbEc2w/bN7011cPHUJ/KKK6fFzgR9ljJ9a57mI35MWmXek
 xAi71/fkz9xy/NYy5g+NavEs2iFHNSEZOh0OsYay9yRsc0ZYPLx7lgY3xZOSIVVLuwGO
 652k5X7GPSqQ5xHW7vZfdaktUq47qLjIFnfFtE3Ks6o87Eun2OWk/mmxxyl/0a2VbUBy
 +j+R7/UjFxrO16UPtjCzMk+/MXF9rxxQOEDikAJUYLWlLk7x8TpiS0VbvBMsyjeixkJb
 ddo4ShnBBw5mvUvTDjPiI20RW66SkK72q3Bvi4ZfwPH7UlISmamh01ubF3u6AidjiadR
 ryog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797243902; x=1797848702;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=q7FywQYH1X0PvXzXIiZDhIGeytPThRCKC+q9/hpgcco=;
 b=FaJlXv66eHP4M9/KU8vmbwLvcDcv+g04vuz1R2/2ips9mOUsNABopTnkTIPr7H9ing
 ubgaYPjAy9xYloG7NlCX9C9PNObtSaaH65onJp7ysI0dzhPtMF6fspURjJwLEpKwJgDU
 eRTyUdLeYvrlDNIRBg6Jz4g6Jz9NOQArl6DVUQR9IOZRqkLAF8Ns3a4+NVyyhib7+2xb
 0I3t1EzmDDwk6C2r1QPr0XMye4Ji20KsEJVNLCIRV7ci/JQzfG2ti+Yzsu0Mk1ARcgbY
 v8y8/sRvbxwYa91ry2T7uZckDEityPn2GV4WxWLd3eIpKDtBmWhL027/RxHsIZ9dPwJi
 HKrg==
X-Forwarded-Encrypted: i=1;
 AL+hErEXlgLRsGE1eds735GPc+PCCRnQqESjAcJYb0Xc6KfnoOvASV/cL/yCHw9JguIJKwhCkdJ4eAEjs4rFWeUM@lists.sourceforge.net
X-Gm-Message-State: APuU4Z8huU6ryltICeRXVWmLrt/CcjymcjOWKmC9TeoYpoZhjp4mArib
 FMP5f13+h2PWMBG1TWkoh6QPigjHOtqbDmOjbDlVkKQbiFoMqw/le0bX3oVpnB90YsXSFdQFutM
 +QIHzVjo61Wa9AKWoyeD5zrnmVdVjMpBbJUxfF0SA6ZtE+16Q7LWmuxiyA8fvTbe9JIf4
X-Gm-Gg: AZFdTZf2ZGEXOMcj9Pu7WD4SByyu8aHDvmOoJVD7DgP9i3PaccMQSyr4oEcE/nt0HSk
 b9djZkj47v+4UZuRGDRpqedLhydg0WwY8rzRgGTcg9pyp+UMrOWO/Zdkh22hUNEkO3OjT3BG5I9
 AkDBYcYJB5v1u/b+8XUwCZ/eQlJ6TXzqmRc9RUm+gk2iMPcFmbXgTNxAO+e9HApqsAUmsz0Ocr+
 uZJCh/sw3H0Y4mTqpxAci/q0ynIovdpzrI3tjwejLrTAS+b+dI1aCJr6mcFUl62MB/Y4Vl4hyno
 j0LlGn+8Ir+CxhnvJXPWmmgHJY8Ta3oXMjDRbWsKCPdqt0H47U/KB46zU/Ac1qJyKuhJEIj+qyD
 lnFkbe7dXLTgwExlCbOTb5JBg+AeUAEnMxwQem28Fqc4FUzBpIzU7GOslgzYG5q0k7wXFKL5xpe
 gWlq+ZBg/xZ6kXPkOvF/SUxIkxsLD+yjth608WnC/vy+1h6UnJeGLm7R7dADP733kIUmqOira8a
 UGGqp938uXQn3Y2NEvrRPZk4G6NSIJAZVXhV1hbTaeu4WQ3AK9EYiLAfQDLsiUbb6zWiXHsdxHL
 oap71wv30lyUB6D3HA/XkhlOFp38CarfBgLfBg5Np2hbM3veqdfTdPYRwanyDHRjptWu8EtWmpK
 fSDr7Jmsvygv5S6ZoYVrmTToTlU52Yqhi2jLBHEJs6WVvzJucT4zzz3KcAR/dMzAX+0+G17lJ0Z
 naMm+rK5pbS1oFBjhs3jSBXs3z/5ebia/jTyPDsA==
X-Received: by 2002:a05:600c:468a:b0:4bc:1bc8:d17b with SMTP id
 5b1f17b1804b1-4bc34d8c542mr117676085e9.29.1797243902160; 
 Mon, 14 Dec 2026 02:25:02 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a47e991sm186901835e9.6.2026.12.14.02.25.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 02:25:01 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 14 Dec 2026 10:25:00 +0000
To: Lev Stipakov <lstipakov@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I94e38b62d2429d0a0a596cdab0e419af870d1e78
X-Gerrit-Change-Number: 2427
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2427?usp=email>
X-Gerrit-Commit: bc3c6ed218a95a90553c8bb3203bcd3dc28f27a2
X-Gerrit-Comment-Date: Mon, 14 Dec 2026 10:25:00 +0000
In-Reply-To: <gerrit.1797243837000.I94e38b62d2429d0a0a596cdab0e419af870d1e78@gerrit.openvpn.net>
References: <gerrit.1797243837000.I94e38b62d2429d0a0a596cdab0e419af870d1e78@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MjQzODM3MDAwLkk5NGUzOGI2MmQyNDI5ZDBhMGE1OTZjZGFiMGU0MTlhZjg3MGQxZTc4QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <f4143ea6168a967433e95bc5ca7ff12f8ece64b9-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xd3Ey-000000006Qy-3f9g
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: probe: Initialize
 the TLV value buffer in probe_*_find()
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
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, lstipakov@gmail.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============5760554874919659451=="
X-Spam-Status: No, score=-4.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5760554874919659451==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="VOcDttoCIyk="; charset=UTF-8

--VOcDttoCIyk=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Lev Stipakov=2E

Gert D=
oering has posted comments on this change by Lev Stipakov=2E ( https://gerr=
it=2Eopenvpn=2Enet/c/openvpn/+/2427?usp=3Demail )

Change subject: probe: I=
nitialize the TLV value buffer in probe_*_find()
=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1: Code-Review+2


-- 
To =
view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2427?usp=3Demail
To =
unsubscribe, or for help writing mail filters, visit https://gerrit=2Eopenv=
pn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: =
openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I94e38b62d2429d0a0a596cdab0=
e419af870d1e78
Gerrit-Change-Number: 2427
Gerrit-PatchSet: 1
Gerrit-Owner: =
Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-op=
envpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering <gert@greenie=2Emuc=2Ede=
>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit=
-Attention: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-Attention: Arne Sch=
wabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Mon, 14 Dec 2026 10:=
25:00 +0000
Gerrit-HasComments: No
Gerrit-Has-Labels: Yes

--VOcDttoCIyk=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Lev Stipakov=2E </p>
<p>Gert Doering ha=
s posted comments on this change by Lev Stipakov=2E</p><p>Patch set 1:<span=
 style=3D"border-radius: 3px; display: inline-block; margin: 0 2px; padding=
: 4px;background-color: #d4ffd4;">Code-Review +2</span></p><p><a href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2427?usp=3Demail">View Change</a><=
/p><ul style=3D"list-style: none; padding: 0;"></ul><p>To view, visit <a hr=
ef=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2427?usp=3Demail">change 2=
427</a>=2E To unsubscribe, or for help writing mail filters, visit <a href=
=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p=
><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscop=
e itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link ite=
mprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2427?usp=
=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<=
div style=3D"display:none"> Gerrit-MessageType: comment </div>
<div style=
=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:non=
e"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change=
-Id: I94e38b62d2429d0a0a596cdab0e419af870d1e78 </div>
<div style=3D"display=
:none"> Gerrit-Change-Number: 2427 </div>
<div style=3D"display:none"> Gerr=
it-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: Lev Stipak=
ov &lt;lstipakov@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit=
-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div styl=
e=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt;gert@greenie=2Emuc=2E=
de&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;ope=
nvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"=
> Gerrit-Attention: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div>
<div =
style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc=
2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: Mon=
, 14 Dec 2026 10:25:00 +0000 </div>
<div style=3D"display:none"> Gerrit-Has=
Comments: No </div>
<div style=3D"display:none"> Gerrit-Has-Labels: Yes </d=
iv>

</body></html>
--VOcDttoCIyk=--


--===============5760554874919659451==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5760554874919659451==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5760554874919659451==--

