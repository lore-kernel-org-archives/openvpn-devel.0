Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F11C606A31D
	for <openvpn-devel@archiver.kernel.org>; Wed, 16 Dec 2026 16:55:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=KEKD5h9Q;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=ikGSfFpS;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=KyHFirIN;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=UH3JFr0n
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0aL3ZFR6qUXX8E9Eie0GE5e4v/ZKGSvoTlr7AQ1qGPU=; b=KEKD5h9QhBzpp3/NcGaN/zTpRa
	aOBhIm7dEt8VFhUNOWu/FwTei1J9okQIG3n8nLJkGxv68CkFQsSk/aNDnpxdwVt0Z65N53FjqL4qF
	XIr60pBP+fwHViAH22VduqIhPO3R7A/kwsbIDtN48TwD/LlEP8/NxryF86aDYwqr1DYI=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdsHs-000000006t9-268M;
	Wed, 16 Dec 2026 16:55:32 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xdsHg-000000006sk-1zCE
 for openvpn-devel@lists.sourceforge.net;
 Wed, 16 Dec 2026 16:55:20 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=qUn9sw1eknw37MjP7ZovOOla/wQ1jCkbMrj/qmx90RI=; b=ikGSfFpSesl4uSfr9NHtsfjbe/
 GI0HLmIeMREFTeyvgQh0AO3LgdLyoNKNb11gVd4EK+tA8AZkJCSOmcjGO3WVZydcK40/8Fla7MfbW
 utRv20z8i1UWqrY7BgnarTTsR3RzyfwQOI/rqrYW6pAiptn3lC1RSxstUOJFKh196uCY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=qUn9sw1eknw37MjP7ZovOOla/wQ1jCkbMrj/qmx90RI=; b=KyHFirINFhOpC6cj88P3QFtcoW
 yrIJuQKAz4TfsioZP+U6IJ8xBDrBmE9I/q1ovMGdcS5ZX30fQEWNrx5yQ+GaRQ+ZL38mTBgz1UbKf
 WGKdr9dJYw8Ea3np+bFnZvEFMEA5uzApNo2mPIzIDgPwA0CfrwkQkLoqcAEJWGrFdNR0=;
Received: from mail-wm1-f44.google.com ([209.85.128.44])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xdsHf-0000000059X-3eEC for openvpn-devel@lists.sourceforge.net;
 Wed, 16 Dec 2026 16:55:20 +0000
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4bd85564de9so18237055e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 16 Dec 2026 08:55:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797440113; x=1798044913; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=qUn9sw1eknw37MjP7ZovOOla/wQ1jCkbMrj/qmx90RI=;
 b=UH3JFr0nsU/cp3ZwgvlXzfAZ1N4TOY1JCX0zLJI1sRU+LykwUklpneSpN3vouws9sx
 Xem0K38icBvoVPnpiZrgooO0wHTANafMyMGHNWfNowy9/yXJo0xw850R4+BbBeZtcVWc
 hdAJDbRKJCtZ7oZ2NYUw8hUBRKmfwpgF+S+uBu9+EUWLOg9L5vklk7+thrBhDp3rPViz
 JytBrtH+hln1yKIO/oJ/sWcy1/wmJ5y1R6zIWPBkGuAbRcQTRqHJWbsba+fRloBZSppw
 0EEVKOvbnahqEU3Tz63+IL3Le08u8dDzbvlKwObWLJfDqSrxiakkheUzIlL0G4TY7ao5
 6dZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797440113; x=1798044913;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=qUn9sw1eknw37MjP7ZovOOla/wQ1jCkbMrj/qmx90RI=;
 b=XMzoOpdIY3tcYm8iXwqBLI5vx3n7L0G92r5VONIaecGE/9Qa53Yf9M75jDW5Wa7TIJ
 9j62/Oc8SnZG+hqiI+dkdvziKb1nvJ3jnAX1p1Ir3MnaqqatTkf6t5lf4nIHkr+lgaN4
 usoXwIAIwFmiRGlzctgjSF1yaJ+9xItja8Uagc9WnNc0OLKsqlkErqPDcD9oOfs1zR4K
 ESFxU0Dc4LN5dDwx8RSCkA5sk+1mhlmECMXNl972+Yq4UcbteHvUoeqPdKQu80ucKdHw
 c30sShgCmqS6SI1WWZtv1Ffln6+hcev2FiBpX1UPrafhudQ8cKszglNgkfIVES2voCDd
 a3Ig==
X-Forwarded-Encrypted: i=1;
 AL+hErErDacSlYxkjXH5JzTdPIslyU04d84GgFwsdc6xnpP0CQuPqs4Kac3Sg5+NlmkGnUN/9T5ppc9Vl45UCMc7@lists.sourceforge.net
X-Gm-Message-State: AB4q+uEBnT8Dv6smsqJ85V2WRUGVDqr9Rp31b/AjVV7v+81eiqucpQxh
 mE7RTjXnK6k7GULUA1o5drQjTunkGm4x/gFktAgVQIdCaMb6s6U1KQ4qJRWmfS8FUeSHgRpNnse
 DNA/i14H6Npje0dxRsSA5TU6gqTrzW25GeOCmnc7tZtJ/uyNNuL7vKnpGwDFbsNi1QLl2
X-Gm-Gg: AZFdTZdDYEgkQogKrl6rI4ga6mKKbHYU2reUa4wq72+YJf8U9FManmw+rABTHFumftP
 HIa5Xp5UNQVVKe0XSJ/2YZ9khpXrXqIeIx15OhAGGq4NcIFGrLXsvZYEF/7Rm886Awus+Al9+K2
 K3NRm2C12zRWKv06birGM3VgbhfKCJMd5wTJryE9VrRG3ZaNsZPilT3eACXMQo4rvEIIHlc6NVm
 q//bNjdKaZSszX92uzveV+kMXsAVQ5pwGYaSLCOcqfeqP5fy8XXub4UhWJaKbyF/F5beDQNWsDP
 YPj3y72rlHytLB6sUxQhT3AnVlirmeFQC/3KurGUyB7wHwdN4W+ovoOOZluLDw8bU5NIaRrmeWs
 avctk1WP0qCrrouiDQkN5iXKZveWeJOnUEmdn4GuBove3AhKXAK84Wh5JK5UH3ufOBtfQCVMoCO
 DMFg/AXh9fB7DWyWrXXf54I6EuI37xy3o/e3JMX01Kz38Voe0Aw9raeKNWr1PdISDx9UvCpQDml
 Ub1N7KX+zE1xLjavudow4xsxoFByZYTvRGDr2yat92VzTpC+EpXqalQqsW4GL5PM4KxcGqKYTBl
 DPumUdQUTVxdjhSk+Y6xwr8z+J6nlz/RzRfTkxag2Iawu5rLyp7OHzMoJGDxBiA8VfbOeqCjCCG
 I7t4JAnsGh+2w6n7ovbJpVeBGVnzdEQCHhMo8hhaEbATDRCF8Pb1olEUJGlnRnRv4WZpoSNc4F9
 qV3qhY/ZB2ZssmX2/0gs0c50nbytKpyRs7Y/p+9w==
X-Received: by 2002:a05:600c:a00d:b0:4bb:be79:27 with SMTP id
 5b1f17b1804b1-4bd92e53fffmr55603875e9.29.1797440113055; 
 Wed, 16 Dec 2026 08:55:13 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfc1e6csm115007475e9.6.2026.12.16.08.55.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 08:55:12 -0800 (PST)
X-Google-Original-From: "Lev Stipakov (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 16 Dec 2026 16:55:12 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: abandon
X-Gerrit-PatchSet: 30
X-Gerrit-Change-Id: Idb8c0c660a98de8ec549b69f6692a7b41b092eaf
X-Gerrit-Change-Number: 1758
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1758?usp=email>
X-Gerrit-Commit: 052de28d36d326f6cc0b386875d306f42e39fafb
In-Reply-To: <gerrit.1782820043000.Idb8c0c660a98de8ec549b69f6692a7b41b092eaf@gerrit.openvpn.net>
References: <gerrit.1782820043000.Idb8c0c660a98de8ec549b69f6692a7b41b092eaf@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyODIwMDQzMDAwLklkYjhjMGM2NjBhOThkZThlYzU0OWI2OWY2NjkyYTdiNDFiMDkyZWFmQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <4c6c27765b5fd355e8895a2d0ea51a5591a06596-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xdsHf-0000000059X-3eEC
Subject: [Openvpn-devel] [M] Change in openvpn[master]: oob: Unwrap
 tls-crypt-v2 server probes (P_CONTROL_OOB_WKC_V1)
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Lev Stipakov \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: lstipakov@gmail.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, ralf@mandelbit.com
Cc: "Lev Stipakov \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============4511004099931249291=="
X-Spam-Status: No, score=-3.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4511004099931249291==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="FkjO4/98iYE="; charset=UTF-8

--FkjO4/98iYE=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Lev Stipakov has abandoned this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/1758?usp=3Demail )

Change subject: oob: Unwrap tls-crypt-v2 se=
rver probes (P_CONTROL_OOB_WKC_V1)
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E


Abandoned

Folded into https://gerrit=2Eopenvpn=2En=
et/c/openvpn/+/1750 (PS31): the server now accepts the existing P_CONTROL_W=
KC_V2 opcode for tls-crypt-v2 probes, so the new P_CONTROL_OOB_WKC_V1 opcod=
e is not needed=2E
-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/open=
vpn/+/1758?usp=3Demail
To unsubscribe, or for help writing mail filters, vi=
sit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType=
: abandon
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I=
db8c0c660a98de8ec549b69f6692a7b41b092eaf
Gerrit-Change-Number: 1758
Gerrit-=
PatchSet: 30
Gerrit-Owner: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-Revi=
ewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Ralf Lici =
<ralf@mandelbit=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esour=
ceforge=2Enet>

--FkjO4/98iYE=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Lev Stipakov <str=
ong>abandoned</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/1758?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap">Abandoned

Folded into https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/1750 (PS31): the server now accepts the existing P_CONTROL_WKC_=
V2 opcode for tls-crypt-v2 probes, so the new P_CONTROL_OOB_WKC_V1 opcode i=
s not needed=2E</div><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/1758?usp=3Demail">change 1758</a>=2E To unsubscribe, or =
for help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2E=
net/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"htt=
p://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=
=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/1758?usp=3Demail"/><meta itemprop=3D"nam=
e" content=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerr=
it-MessageType: abandon </div>
<div style=3D"display:none"> Gerrit-Project:=
 openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<=
div style=3D"display:none"> Gerrit-Change-Id: Idb8c0c660a98de8ec549b69f6692=
a7b41b092eaf </div>
<div style=3D"display:none"> Gerrit-Change-Number: 1758=
 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 30 </div>
<div style=
=3D"display:none"> Gerrit-Owner: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt;=
 </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne=
-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Revie=
wer: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<div style=3D"display:no=
ne"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&g=
t; </div>

</body></html>
--FkjO4/98iYE=--


--===============4511004099931249291==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4511004099931249291==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4511004099931249291==--

