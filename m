Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB860606A326
	for <openvpn-devel@archiver.kernel.org>; Tue, 15 Dec 2026 12:12:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Ekph2q0h;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=jVb9jRvD;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=V5IA00b6;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=We1LTeG7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=553E328+73VW0ogX0HgXmpm4sQz6i8ag/Z50Bxbl6WE=; b=Ekph2q0hjGTDXwsN+rbP5yElWv
	Obld58RmEydnsKd5KicGQdbqQt5WmBaZxXarUa4TxQXL4DvbWCphWhpp2Ft5WeUrEqFG6E4B4ap8J
	aYDk93g3/j7aVFSf6Jb4xCS8xSecgjz3CirOPHCjUoqK968LVGGEjNAOSWkyEZCeHX04=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdROq-000000003H6-3neW;
	Tue, 15 Dec 2026 12:12:56 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xdROp-000000003Gw-1ltK
 for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 12:12:55 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=jsCyjFCf2Yt/2D+MMQSjTvX4B2YJ+iqUaAL3+s77SJk=; b=jVb9jRvDtvlh4EOxTzEqMfI/1s
 ewCLdKKn+P0lV/fpj+anG1FLbZ68sgK1SegPTgKPc2br0vb5B6RPezFA47F1ha81ectOmbxchWua2
 F96lZr3056rpUpnmnUR4I04uWbEbd/IUsD96ZpT/tq9Hi77qP2c9eWJVt+yHiaWzxxPg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=jsCyjFCf2Yt/2D+MMQSjTvX4B2YJ+iqUaAL3+s77SJk=; b=V5IA00b6ObNCj6IzzVrwqIOr6S
 YqjVpZjxILqwqQEQmqUAZHS/M46LqXQEGNtSxIIdrBBKJzdUIydmbUzXwVfPuCf6PoWV0UfZ7+oXX
 Pa3tCjlMPIEfFMLM9mZko3W9Jk6lg7aAoClrWNMYPkUsqpqZi+xTvj7eLHQG1jFqprqs=;
Received: from mail-wr1-f46.google.com ([209.85.221.46])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xdROl-000000005fG-1bbY for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 12:12:55 +0000
Received: by mail-wr1-f46.google.com with SMTP id
 ffacd0b85a97d-4ac109a8a12so468189f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 15 Dec 2026 04:12:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797336765; x=1797941565; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=jsCyjFCf2Yt/2D+MMQSjTvX4B2YJ+iqUaAL3+s77SJk=;
 b=We1LTeG7NSRKaoJfcIzGipNbYl2o4ZAIZ7D83JYCLRVvTsrqdhMZd54UToiZ1Hzx/8
 3K++IBOHCzTVbXBOT8FdEyyRMv3mRvKOKusnn5rfj5mEQRO3HAboZD9/pmU3vXOVWnNe
 wA6850H54n2nouRLlRtwlo+KCsLKa/Uwn9AFbtM0rb/Zd1OxHptAcEElpjt3zm+2wYYm
 dqet0f0M0kGEGw4EvH2/Mj60w+i+13RLsygeuw9EOlIb07xv3NXm+HmnJBxOYajFCh6+
 2VDYyfIczlt1dGc5xfML/SOmntVSpinRFPAK6L/OqffvXV5KBnafV7Ds/O2YHjk5Dbri
 DAqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797336765; x=1797941565;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=jsCyjFCf2Yt/2D+MMQSjTvX4B2YJ+iqUaAL3+s77SJk=;
 b=ZcBeMWrwgOC2V7tYhUKL19Pa5RadPeSoqHr4HQ3ZBpKgWjA7FPT+4rVWNPQyQC1vsn
 vsULL77NdRB8NKTlGGkHdCxjs5zK37iTO6Rz1esu8MZHIKHF8jR549TCtGGEEObnWZmR
 3pFkdc+m0m/p+4A0GlPNwjg1jmBIY7NZINZSReyD0EaQaRFfq2GoFKr/5G3yUTv1A0sL
 agHhm0eF4UaDPD16LzrbwP60Jnhs8oHpT0SmQ4mpl+ZreJLuepjdywkbNhRFSVjZlQoW
 AZ5Nr1tg1I9tSlmi7E2DhCFg1PRRNsVThHTgQHI/pBiUZHNwFeTO7om6vRgjtsG5RBg7
 Opzw==
X-Forwarded-Encrypted: i=1;
 AL+hErGnNcuc27aKndFucTIRuwXzyP3dkt6rvYJFrPg8Ok4xK7p6MEmIzZXHnEb60jTqhbmKrgB1fZdmFHGl1JMo@lists.sourceforge.net
X-Gm-Message-State: AB4q+uGk3no7kvULsVlPNqrxONR+QkNZd8BxV5dM75GSAh05anPTFZOY
 QGLpJgo+AmADshrmsd0/pr9TS2TEi+4ZwW1zFyWcVcUmRnH4setQ6AEL/M96pHNKVKS9tZ2m1ap
 KgGPLynOATTxEckYitrkscSDOLJhoeEe6wCUWdDfoK55X9M7Ak4qEcrw4+GkRng/Ou6t2
X-Gm-Gg: AZFdTZeBD6N8yyNt2YgIhavX47zcCrSJooMuH6eMORkZHG7xmIBMYgucbo9ZbAGtTK0
 vbnbpYNl7C0zjIUooNF7XGpGjSpcXQy7Gj61+KYmJJAzk+B4GUOVDSE0osFoWqAMKn29Fxc35Ow
 GWgffAgFi/jkBGOhFhuWdiKnXlqeeAZ0CqUVnOdrYi5xMiwPl0qtwMpqdwLLlekku7jhPrCxQmU
 AKdmBWk8NPCyyF9lapOJv/DQ9FTywLv51PfhXRoh0VfLI28D45+yIwoWtb1jsRj3WJq5J6B8ocw
 V0s0Kv9L0bscgAakOEi+10kvRn2+TzYviSReKUYKEsOxh1b0mmuakIhdfo0PR/RbKxjJ2CKYg78
 5miNSNtZFO936jbxGYWI7HQSI4powUglyWyKpIYz91O7MkL7DwXIs0dG7k9OoAifmijuKH/xGHQ
 S1XkglSDisTicNdX673V1vDOPJIPhGPyVKG5wDQapgPWmVCsMFbxufUkHpqgVInT2+gC4iOQmNV
 CiLIbvPYmdT0Ts3OHvbKi3Kks044OPDiAyt5KJqAuD6myeAMZ9JznoCFn5v2OaUqc3jW6sgkiAU
 aTQOHBH378ffKs7DmldYIbIgkbev9Kxn+TIk9upjFR+caLXFjknnw78NsWGQuK7TEttUHv1auca
 k/w6rGVUDtzMXzVCpDo2uHDcAleRazS/GFgNfw4DHaX3igew/0egRdaNtXr09uKG/2mdZ903yg1
 T44powmf2czkoXUYQsXkvqAmOczM4MJ2oxIr9vLw==
X-Received: by 2002:a05:6000:40c8:b0:4a9:760f:1824 with SMTP id
 ffacd0b85a97d-4e92496e138mr3284553f8f.21.1797336764583; 
 Tue, 15 Dec 2026 04:12:44 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e95ae5fde7sm3421260f8f.7.2026.12.15.04.12.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 04:12:43 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 15 Dec 2026 12:12:43 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I0af2c02204e46d48fbd06c479efdd0f397206e27
X-Gerrit-Change-Number: 2430
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2430?usp=email>
X-Gerrit-Commit: 78061186bad46a7355dbaa85bcc0a9a95aefbf14
X-Gerrit-Comment-Date: Tue, 15 Dec 2026 12:12:43 +0000
In-Reply-To: <gerrit.1797269930000.I0af2c02204e46d48fbd06c479efdd0f397206e27@gerrit.openvpn.net>
References: <gerrit.1797269930000.I0af2c02204e46d48fbd06c479efdd0f397206e27@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MjY5OTMwMDAwLkkwYWYyYzAyMjA0ZTQ2ZDQ4ZmJkMDZjNDc5ZWZkZDBmMzk3MjA2ZTI3QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <e1327f4c00f45aecfb8515b44a303766dfd87509-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xdROl-000000005fG-1bbY
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: unit_tests: Fix
 build with CMocka 2.0.5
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
Content-Type: multipart/mixed; boundary="===============2575509237995054957=="
X-Spam-Status: No, score=-4.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2575509237995054957==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="ZUTXVCmDero="; charset=UTF-8

--ZUTXVCmDero=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E=


Frank Lichtenheld has posted comments on this change by R=C4=83zvan Cojoc=
aru=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2430?usp=3Demail )

Cha=
nge subject: unit_tests: Fix build with CMocka 2=2E0=2E5
=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1: Code-Review+2


-=
- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2430?usp=3Dema=
il
To unsubscribe, or for help writing mail filters, visit https://gerrit=
=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-P=
roject: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I0af2c02204e46d48fb=
d06c479efdd0f397206e27
Gerrit-Change-Number: 2430
Gerrit-PatchSet: 1
Gerrit=
-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: Arne =
Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <fr=
ank@lichtenheld=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esour=
ceforge=2Enet>
Gerrit-Attention: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eor=
g>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comme=
nt-Date: Tue, 15 Dec 2026 12:12:43 +0000
Gerrit-HasComments: No
Gerrit-Has-=
Labels: Yes

--ZUTXVCmDero=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E </p>
<p>Frank L=
ichtenheld has posted comments on this change by R=C4=83zvan Cojocaru=2E</p=
><p>Patch set 1:<span style=3D"border-radius: 3px; display: inline-block; m=
argin: 0 2px; padding: 4px;background-color: #d4ffd4;">Code-Review +2</span=
></p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2430?usp=3Dem=
ail">View Change</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p=
>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2430?=
usp=3Demail">change 2430</a>=2E To unsubscribe, or for help writing mail fi=
lters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail=
">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMe=
ssage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/V=
iewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/2430?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change=
"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment <=
/div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div styl=
e=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none=
"> Gerrit-Change-Id: I0af2c02204e46d48fbd06c479efdd0f397206e27 </div>
<div =
style=3D"display:none"> Gerrit-Change-Number: 2430 </div>
<div style=3D"dis=
play:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-O=
wner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Frank Licht=
enheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> =
Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </=
div>
<div style=3D"display:none"> Gerrit-Attention: R=C4=83zvan Cojocaru &l=
t;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Atte=
ntion: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D=
"display:none"> Gerrit-Comment-Date: Tue, 15 Dec 2026 12:12:43 +0000 </div>=

<div style=3D"display:none"> Gerrit-HasComments: No </div>
<div style=3D"d=
isplay:none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--ZUTXVCmDero=--


--===============2575509237995054957==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2575509237995054957==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2575509237995054957==--

