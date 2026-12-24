Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A898606A31A
	for <openvpn-devel@archiver.kernel.org>; Thu, 24 Dec 2026 18:10:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=jHedSinf;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=I22V2pMn;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=CFGqksJV;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=e0SBKNvi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PjRjy5Ag7taZBWVApXYRdNKxivMPYAhrqUNB29A+JbI=; b=jHedSinfUrs7KwnTaEhZdr+diu
	1UR3cSufzapEJ476ADlhRDjEIuCgJM3mvqEQM9UNvhjgPCDCbZeAxvc15R6P9yjDUOqKuxjz6d/JT
	VPA+XphqkQeJlp3JzzeA1IR2+9LCX/vDtoPpp8vGh2064oGW2GJ0mapAYoN6SHWLIer8=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xgnGM-000000003oO-2v3z;
	Thu, 24 Dec 2026 18:10:02 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xgnGK-000000003nN-3k0w
 for openvpn-devel@lists.sourceforge.net;
 Thu, 24 Dec 2026 18:10:00 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=wJNllPb9xPOW+X8FpNjCb2mQpXRk++y7dgDP9s1tE2A=; b=I22V2pMn0hpIweNtP26FmdW7wH
 WCdZmzTjJqX8XBafwsY7Slm7nXwp2OzdVQfMcY+zV8a5+ZNnEKBOiMaUKs2LDXcWBDn8cDINcpNMk
 /RKuh3SLCLXime760W2u1BzNAZG5AiXBYjzGLBwAolxbC9pAnZWE6iEzq0Cp7Ue+bmR8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=wJNllPb9xPOW+X8FpNjCb2mQpXRk++y7dgDP9s1tE2A=; b=CFGqksJV/7/Fqbtn2vagdco6A8
 oGXSrcejrqKunPtYTb2fO/88yzxqwTvXk/FfSLI9j5c/3flqAh6OMuhjh64jkNyEcJU1ZfBTbU3MI
 7wUp4V6pTJ4Jn9EG/6Z6pBVCZMa2EFac8S5gSXTikdvYvFB3HLxujzP7Te8C0dCZJAio=;
Received: from mail-wr1-f49.google.com ([209.85.221.49])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xgnGK-0000000006H-1GrX for openvpn-devel@lists.sourceforge.net;
 Thu, 24 Dec 2026 18:10:00 +0000
Received: by mail-wr1-f49.google.com with SMTP id
 ffacd0b85a97d-4efee1d20d1so1550739f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 24 Dec 2026 10:10:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798135794; x=1798740594; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=wJNllPb9xPOW+X8FpNjCb2mQpXRk++y7dgDP9s1tE2A=;
 b=e0SBKNvizDxdjc5vrixo9ioRY4ld+U8i4Kxw6D6YnFluyxRZ7DcbFXXsjvoQ9In0cg
 WHITjw9Ql1v8Y3urjV2yEMqUdlWXDIxLE2djKit2us6BWHgb8NEbetxgtF3GV+CBZbLj
 EltU0KW8jyy0o3JRue/s3vxz9NPSGcQqzdfPJOZqTAo+0GoTrBI0yNz7gU2k3/a9x9oA
 UlD/adeEFgb3BaE16qQqL1fP8Yrqe372Nm9GsmuR1yYwvZHZHI+/Beved6xceqvceXPk
 4rZWbQXo2HDi2HPtNhSnuXCL/6oAbl2LPNtKHulGgf89KXxO6LRhc2BWGendJpFoPrMg
 vVOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798135794; x=1798740594;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=wJNllPb9xPOW+X8FpNjCb2mQpXRk++y7dgDP9s1tE2A=;
 b=RlvpYZ2m95HumnBeimkOrFyUnIqipC0PGnhyhmi3f34i8GtaEAkWUGcQ2pzeWefASf
 ccNsvF30+HCzPUJjFH9/0XvY1vA07gVTkP+p0qsVw+6yDddPq7CyRkyycInGKm/b9lDs
 B2e3l+26Yadmlar1MQmnw7i+6yh+h1HTpH/Kws9eoEDlvKji6EigJQACo7ixeQJYAxaN
 bb/GOHAAb+4fUdMBg7iatSFZqAqGcmwBlTBWy6Sp8CMWAKPoT3lXNBDWQVQN1SRxICyU
 RQlOcPmll7MGW8HVsfeQzVeujsri0LQZi2yJilo/B4NSNk5xgMXpufvlpfXbrv0BNXey
 YZSQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEhqSujVwIJzwOeD8J1wUkG81qvzpLjruGwcRIv31JjGoGSOS4NwmKwv5kBlUBg9+WGba5YfhPiVcbz8GDx@lists.sourceforge.net
X-Gm-Message-State: AB4q+uE2nhASBqmNwzHNHIkqUQRBYXSnr2FbHQZXheSmxRcb8TSItRN2
 87kwMeaPTgmxON8x83WuBiR5L8MLqbbcse+OqnTRs41jyIVYiiFBxSTUmKBHkoGY5SoDHR+Xh2H
 l0STmJl5mW+oLjNGetWGqU6XB3cwCw2rcWV41w+PzaO48OZc8wjV2HDlT4vH52/sd8qQ2
X-Gm-Gg: AZFdTZcbMUB7zgihoMMMvpdKCGkXaSz4lRn6dU8ClZnfn5iy9G/YJZLna4RxdCiHNLt
 sW+9F158bC7j3IoLBruwKcSUDm2OoBO15LtrbZIEmTO1pqkfdEyzDFcR7BNbYkQsc2e6Ycv840/
 SbI944YgG9FBPE7EYLWoKk/pNE5RsFZzcE4VIG1k773IhuCUW8qz+Dtcl6NtrMBpbeovnNX3RPx
 9VK8fe4CGbk+b2lTpmns2UdPqtkJp2FOJ0H8Ciaw11GEHCTJKFp5aBoJSWEyirEsdoxnRCg8hPw
 wcDsl8dxNrJ+2lB0g6p0LUgzvEcpzGfBgEiM7M9cP4uoxZwBc6giP+6oATufR4h1rVJ9OvzBQ8u
 WLorJzLRETiRlgzwSMuyIJzQCT4GSE0sY3Rmq9w4h2aNYpyq3TNeI+xSLcWSOCt36hksOYDMzRb
 KikSXFLyXnkNLOces9QHtN1VoDcFgKVsbotRntL/Jz9MKpZGa6JVQUAeiCzoulwxP3+QWduCs17
 Kq839CjUdu9SegJszfKS96ea58Rj3+S1tlvrxwmMiTLzeY9J+tzW1sSC74c+UGs9uuw1ZyEDFQZ
 htl3EYXP0o9VPnDtp7UVKX7/+hDqQKrCRaG86FjmUR0P6L+kUDA5yF2MOky6Mhs6ns/+iMingiI
 b9oY707/e71zUN0IWy8wUWmAitpfyMCpfd/lnyWfmgblDYqlqiIkMN4XmaAKoKfk7YEVQNa6LyS
 l+2OYvSyhbS7cgpChdIN4ASYdOMKqrFl7hrJK0vQ==
X-Received: by 2002:a5d:6f09:0:b0:4f1:3775:15f5 with SMTP id
 ffacd0b85a97d-4f137751901mr15126942f8f.47.1798135793440; 
 Thu, 24 Dec 2026 10:09:53 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efa786d8b7sm35321797f8f.12.2026.12.24.10.09.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 10:09:53 -0800 (PST)
X-Google-Original-From: "Marek Zarychta (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 24 Dec 2026 18:09:52 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I28d8c43c6c343df6778236e7285826f033f103c2
X-Gerrit-Change-Number: 2474
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2474?usp=email>
X-Gerrit-Commit: 894808282cc802c0ee81b23b0e05be7d5f662ec8
X-Gerrit-Comment-Date: Thu, 24 Dec 2026 18:09:52 +0000
In-Reply-To: <gerrit.1798135342000.I28d8c43c6c343df6778236e7285826f033f103c2@gerrit.openvpn.net>
References: <gerrit.1798135342000.I28d8c43c6c343df6778236e7285826f033f103c2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4MTM1MzQyMDAwLkkyOGQ4YzQzYzZjMzQzZGY2Nzc4MjM2ZTcyODU4MjZmMDMzZjEwM2MyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <9dda105ba81dfc8153f6e14ae6fa7920a3910810-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xgnGK-0000000006H-1GrX
Subject: [Openvpn-devel] [S] Change in openvpn[master]: Add --ifconfig-table
 option
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Marek Zarychta \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: arne-openvpn@rfc2549.org, openvpn-devel@lists.sourceforge.net,
 gert@greenie.muc.de
Cc: "Marek Zarychta \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============5201197541061629863=="
X-Spam-Status: No, score=-3.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5201197541061629863==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="OgG8MFYAVWY="; charset=UTF-8

--OgG8MFYAVWY=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Gert Doering=2E

Marek =
Zarychta has posted comments on this change by Marek Zarychta=2E ( https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2474?usp=3Demail )

Change subject: Add =
--ifconfig-table option
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E


Patch Set 2: Code-Review+2


-- 
To view, visit https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2474?usp=3Demail
To unsubscribe, or for help w=
riting mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Dem=
ail

Gerrit-MessageType: comment
Gerrit-Project: openvpn
Gerrit-Branch: mas=
ter
Gerrit-Change-Id: I28d8c43c6c343df6778236e7285826f033f103c2
Gerrit-Chan=
ge-Number: 2474
Gerrit-PatchSet: 2
Gerrit-Owner: Marek Zarychta
Gerrit-Revi=
ewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doeri=
ng <gert@greenie=2Emuc=2Ede>
Gerrit-Reviewer: Marek Zarychta
Gerrit-CC: ope=
nvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne=
 Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Attention: Gert Doering <gert@=
greenie=2Emuc=2Ede>
Gerrit-Comment-Date: Thu, 24 Dec 2026 18:09:52 +0000
Ge=
rrit-HasComments: No
Gerrit-Has-Labels: Yes

--OgG8MFYAVWY=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Gert Doering=2E </p>
<p>Marek Zarychta =
has posted comments on this change by Marek Zarychta=2E</p><p>Patch set 2:<=
span style=3D"border-radius: 3px; display: inline-block; margin: 0 2px; pad=
ding: 4px;background-color: #d4ffd4;">Code-Review +2</span></p><p><a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2474?usp=3Demail">View Chang=
e</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p>To view, visit=
 <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2474?usp=3Demail">ch=
ange 2474</a>=2E To unsubscribe, or for help writing mail filters, visit <a=
 href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=
=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div it=
emscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><li=
nk itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2474=
?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div=
>

<div style=3D"display:none"> Gerrit-MessageType: comment </div>
<div sty=
le=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:n=
one"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Chan=
ge-Id: I28d8c43c6c343df6778236e7285826f033f103c2 </div>
<div style=3D"displ=
ay:none"> Gerrit-Change-Number: 2474 </div>
<div style=3D"display:none"> Ge=
rrit-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-Owner: Marek Za=
rychta </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &l=
t;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit=
-Reviewer: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Marek Zarychta </div>
<div style=3D"dis=
play:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=
=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwa=
be &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> G=
errit-Attention: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div s=
tyle=3D"display:none"> Gerrit-Comment-Date: Thu, 24 Dec 2026 18:09:52 +0000=
 </div>
<div style=3D"display:none"> Gerrit-HasComments: No </div>
<div sty=
le=3D"display:none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--OgG8MFYAVWY=--


--===============5201197541061629863==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5201197541061629863==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5201197541061629863==--

