Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D141D606A31A
	for <openvpn-devel@archiver.kernel.org>; Wed, 23 Dec 2026 19:52:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=TOL4g8qO;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=ZhBC5yJ6;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=mOId85lS;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=FVrLLOoT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6vONoq95RQ+2W5wVco3r6zXJnUBkAV83ikOMfQkcKNc=; b=TOL4g8qOCkZbqor1/PSnuc1va6
	W3fiOA+WgTUmgcK48Mas4Ju/r0x48DZaYlSlU4v94OYv5EpuOcvLvN7DcUT0ubKr6mdL2v2pjpNRe
	fMIi1aiIX2S+vj3dpAOBmfgLI68VYzpS8Y1FKZxCbA9TJqTH/d0W1tRkwObutIHXolfc=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xgSO1-000000001cU-1gz3;
	Wed, 23 Dec 2026 19:52:33 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xgSNz-000000001cN-1PVC
 for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 19:52:31 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=vQnd4fo/RkxXPxy+FfZDhpQJi6pzEH1yaK8sGT01AQY=; b=ZhBC5yJ6DYFjB9zo5pU70UJ0Tt
 bt3+zwcj1Z8WUZcbWTdSdJf/OzF6DEPoK+e6aKcVo6Z59ZlzMBK8D/IAae7SivtB9JfRhkDKK+A69
 7uvdCbC1joNjYnvtz2XJ2s96TcH88aSh3fwCi1hDb9PQ17EX3K4iWxFVur7XyhLpRLCc=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=vQnd4fo/RkxXPxy+FfZDhpQJi6pzEH1yaK8sGT01AQY=; b=mOId85lSUnUUXCfjih06eH2AYb
 pwdMUgKYDFVgXbppCSoSo3QEWwccOAMvxZkH2A3223i2PaysRVBRxyEiZJ9XDkJHY3BTo5RcjMQxS
 rIE5lkP4thShTBqEB1iVNyVbaJWKhiqp9SscdaITIPl/0jSme1TbZV4tVPhYYjlW+q+M=;
Received: from mail-wm1-f53.google.com ([209.85.128.53])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xgSNx-000000006T3-31TO for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 19:52:31 +0000
Received: by mail-wm1-f53.google.com with SMTP id
 5b1f17b1804b1-4bd88ecdb6cso20852285e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 23 Dec 2026 11:52:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798055543; x=1798660343; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=vQnd4fo/RkxXPxy+FfZDhpQJi6pzEH1yaK8sGT01AQY=;
 b=FVrLLOoT4KtNDf0BcMiGndlQztW+Dzy07RrcyYrv5zhTQ96wiZVPdX9W2DBtpVvsjH
 71EmBg9z1JvKQ4OEAVzyYTasu8jztYrSY7qKrfQQ6HSF/5gwxASt6M7v1WmpTtwr//+D
 hShVmpt0SiCMcRFUbUaUADMjwApNHnv9Bp0Zw4Y0J2BaXSVN8huKefiaXT79VAJXqHGk
 8HSXOsv26JfZumAZZL1mhN1u03B2g5CcdcXWbnA62ACjUv3lu2CONCFccv7Wq+SCxLkP
 OTg0lXKu2s1lF+k8bLS9RDbQwWVbrH3or6k5Wc9XdM4VA4yP7FwSdUXl9wqgFFqFy8Y0
 gDJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798055543; x=1798660343;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=vQnd4fo/RkxXPxy+FfZDhpQJi6pzEH1yaK8sGT01AQY=;
 b=Ja+eycnXr8I2cd8peJnOKrEEvSNoL49yvdi0gAp8beWiOGMUpznKwwrdUVLYUPFg2O
 g91Qfss0Q5yzLGxNYUSnOA1Zs8kdPKIBnncX3vmtH4pKmaflUdXmVk0c7oRl65iX2+09
 iZwovmqpZTYt7SgIDirq1ZwXGZjub1ZBgbCXUoykaMvXl7w1U9Oy6B46PmibKoJqrpOV
 0tYxT/JPQIEh71tWiZp/LKurcRmAgpZohF5CT5ed4up0uGFtNvAVMS4jD3vyOHiwYkPu
 H5flgy+p1ad4RlECbdBLhVwn3ndd3gcmMFOukhdfEN/5tE8OvMfCB3d5o2EbCqEEGFsG
 Ew5g==
X-Forwarded-Encrypted: i=1;
 AL+hErG4RRBGeAoLQ1eqCfr5KQpnUh9GINo1+U1J6fcC0Y0HFahlu/qnTbJXmKH4AAjOFWEm0aPyK+OZnF4mBSfW@lists.sourceforge.net
X-Gm-Message-State: AB4q+uHGUb88B9JghrHzW9+ABbJk+88dT1JlBejQpm5xXY59/4lgc/WT
 oAt+GwRo0RCwIegN/87KxzUabpfwrOC5BUzwx2pr0hhj+41jM4zbcPrIOapbleUhw6Yq/QCnm5H
 nn8D7EGPY6T5qoq1iSnQkK2JPovE9rjPEitzgoDFvIbLtt/i81kNHzAeY4U2kbBiS5ycSm+a/Cg
 kglITGbQ==
X-Gm-Gg: AZFdTZfEklxPo3tHL20fElH/4fTx5gPSj0S2a1XDL4z8G59FMXPOVbzLhYur4Vbs0Yq
 8Dal79rcFF+79WY95Nk49X8CVxMuAJCpsHUopPuKokYT0549/L7uJ5DbqVQm8oYu3poa6j8yqqj
 S5zdeqLd689UmMe+fbc0pf7ykP8J2mssb67brYbvgg+OYF143+flmWvDnjkaT9R1uR8OIt+1Gba
 8SzUurryXWtyt71aZD11NMsw2P409nbwWBUiTMkbyREZU4jA/D8/Tiet3zQEI0UTjQUxLAnoHzM
 8m85vTp4ZKbRcN8Zn4n3hQTv1N5iBQuwvS08SFFZVjpeLy5hDv/SxoA0TkZoee0Ol51tmFepc/T
 o/RHUE2ttzPmXswxxNmDDDHxLR74FISQQFtDwPHBxIMaegfHOI5oJpfdnq+0y61qhOCj/ur6Fx9
 J3OebcyRcx/qrvvu/tfOWM+anxJ9KA7zggGl3PPHEodTINnmoX98Wcua6ngaAuL7I8REneTepv/
 jIUBLZv/jyoPmVgOFMegOxgFCOQDhPlrDyednTVnT9yO/H2xgnDq8U5lA9+k6XRdOSCeyJ5xgBn
 5gSaTuWE1nvHVdifXdpegOSP+WZGw0/9B+Px2taUfb+k1I1p62Os8IJ78k9xuchQZLIRDlugL0K
 3GHI2jHj9KzLg1ZajFNi2awT+Ovso3RXM9Ax8m+e9bZKUYZq8qFuRi6WbCffxarOCeHWTB/ZP9I
 iZCIC3Gw8Cu6PKA7M3CFGOceqbW3pLni6IQq1Kbg==
X-Received: by 2002:a05:6000:2b93:b0:4a7:9630:7b5c with SMTP id
 ffacd0b85a97d-4f005ffb92emr7998929f8f.29.1798055542975; 
 Wed, 23 Dec 2026 11:52:22 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efef94c775sm19705995f8f.31.2026.12.23.11.52.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 11:52:22 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 23 Dec 2026 19:52:21 +0000
To: Hansaem Wi <hansaemw@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 5
X-Gerrit-Change-Id: I69b33fb29ea91fa010430de3ae357608fc780ac1
X-Gerrit-Change-Number: 2448
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2448?usp=email>
X-Gerrit-Commit: 406a2242b1d2f565007130fac1cd80996e50af21
X-Gerrit-Comment-Date: Wed, 23 Dec 2026 19:52:21 +0000
In-Reply-To: <gerrit.1797643608000.I69b33fb29ea91fa010430de3ae357608fc780ac1@gerrit.openvpn.net>
References: <gerrit.1797643608000.I69b33fb29ea91fa010430de3ae357608fc780ac1@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3NjQzNjA4MDAwLkk2OWIzM2ZiMjllYTkxZmEwMTA0MzBkZTNhZTM1NzYwOGZjNzgwYWMxQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <2ca87d8f8f51bf366a02a07e4a97db29a17ac414-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xgSNx-000000006T3-31TO
Subject: [Openvpn-devel] [S] Change in openvpn[master]: Keep credential,
 key and config file contents out of stdio buffers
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
 openvpn-devel@lists.sourceforge.net, hansaemw@gmail.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============4778111910461850351=="
X-Spam-Status: No, score=-4.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4778111910461850351==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="fuQa+JDwU4Y="; charset=UTF-8

--fuQa+JDwU4Y=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Hansaem Wi=2E

Gert Doe=
ring has posted comments on this change by Hansaem Wi=2E ( https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2448?usp=3Demail )

Change subject: Keep crede=
ntial, key and config file contents out of stdio buffers
=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 5: Code-Review+2

(1=
 comment)

Patchset:

PS5: 
Not rebased far enough (this also needs the poo=
l=2Ec cppcheck fix) but this is good enough=2E  Go for it=2E



-- 
To view=
, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2448?usp=3Demail
To unsu=
bscribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=
=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: op=
envpn
Gerrit-Branch: master
Gerrit-Change-Id: I69b33fb29ea91fa010430de3ae35=
7608fc780ac1
Gerrit-Change-Number: 2448
Gerrit-PatchSet: 5
Gerrit-Owner: Ha=
nsaem Wi <hansaemw@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn=
@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering <gert@greenie=2Emuc=2Ede>
Ger=
rit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openv=
pn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Hansae=
m Wi <hansaemw@gmail=2Ecom>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rf=
c2549=2Eorg>
Gerrit-Comment-Date: Wed, 23 Dec 2026 19:52:21 +0000
Gerrit-Ha=
sComments: Yes
Gerrit-Has-Labels: Yes

--fuQa+JDwU4Y=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Hansaem Wi=2E </p>
<p>Gert Doering has =
posted comments on this change by Hansaem Wi=2E</p><p>Patch set 5:<span sty=
le=3D"border-radius: 3px; display: inline-block; margin: 0 2px; padding: 4p=
x;background-color: #d4ffd4;">Code-Review +2</span></p><p><a href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/2448?usp=3Demail">View Change</a></p><=
p>1 comment:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"ma=
rgin: 0; padding: 0;"><p>Patchset:</p><ul style=3D"list-style: none; paddin=
g: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bot=
tom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2448?tab=
=3Dcomments&amp;usp=3Demail">Patch Set #5:</a> </p><p class=3D"blocks" styl=
e=3D"white-space: pre-wrap; word-wrap: break-word;">Not rebased far enough =
(this also needs the pool=2Ec cppcheck fix) but this is good enough=2E  Go =
for it=2E</p></li></ul></li></ul><p>To view, visit <a href=3D"https://gerri=
t=2Eopenvpn=2Enet/c/openvpn/+/2448?usp=3Demail">change 2448</a>=2E To unsub=
scribe, or for help writing mail filters, visit <a href=3D"https://gerrit=
=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope it=
emtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"acti=
on" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2448?usp=3Demail"/><meta ite=
mprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display=
:none"> Gerrit-MessageType: comment </div>
<div style=3D"display:none"> Ger=
rit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: mas=
ter </div>
<div style=3D"display:none"> Gerrit-Change-Id: I69b33fb29ea91fa0=
10430de3ae357608fc780ac1 </div>
<div style=3D"display:none"> Gerrit-Change-=
Number: 2448 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 5 </div>
=
<div style=3D"display:none"> Gerrit-Owner: Hansaem Wi &lt;hansaemw@gmail=2E=
com&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &=
lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerri=
t-Reviewer: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbo=
x=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &l=
t;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:=
none"> Gerrit-Attention: Hansaem Wi &lt;hansaemw@gmail=2Ecom&gt; </div>
<di=
v style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@r=
fc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: W=
ed, 23 Dec 2026 19:52:21 +0000 </div>
<div style=3D"display:none"> Gerrit-H=
asComments: Yes </div>
<div style=3D"display:none"> Gerrit-Has-Labels: Yes =
</div>

</body></html>
--fuQa+JDwU4Y=--


--===============4778111910461850351==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4778111910461850351==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4778111910461850351==--

