Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 188E7606A31F
	for <openvpn-devel@archiver.kernel.org>; Wed, 30 Dec 2026 18:06:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=fbbGg20K;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=TJ2JMv+L;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=fjEzCTjb;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=VAxhR9pa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=U5R0DRjl5hPX7rxPU7x5xj6/TSLOS1tjL8cCstq8cGM=; b=fbbGg20KCQcvnbkLoFYFl6jHvl
	sHfoJIM+Bxf1p+HXfv3zz/0Exi68lyDg0bfxK8i8A/6hxT/niMi8muuDVKdbT4rmCron23gyAxH48
	6cSQifCzHVuNlOSlqulrBypy4Uw6u8dNNAfE7V8cBkLVN2fF8W11znviH+FZ5DV0NK5c=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xiy4D-000000007uF-2fwF;
	Wed, 30 Dec 2026 18:06:29 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xiy4B-000000007u7-2fl8
 for openvpn-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 18:06:27 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=3Facfqulhyz5a46AXVKQErRm0D64yj/YbH4HEbX+/Pw=; b=TJ2JMv+L6diiOIWqvTKlb3pgWd
 n3dRGtvU0MXjKiZ/MmdzSi5My8LryktzOnaJr5zU93+BNKIRaZuV6aud6ENPP+a8DKbmYFRmw41E8
 Ggkfgu6ZDOPtbTOeX+NutWmggboJDJrnxWZSfQxu5Hy42ziSLMtJAIRkGUlqN2pdPC4o=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=3Facfqulhyz5a46AXVKQErRm0D64yj/YbH4HEbX+/Pw=; b=fjEzCTjbRTbobca++3W8Jh4LyD
 Ruec/lKH3Z5yYtXF7i0m5iZ/S13xEbrZpNFGkiu0MB+7g7NjoQGjR7kXFjkYJSC/Y+4wk9MdzY739
 xZfhbW2t9mFPOxj8ReSyLlNkN5FH7g+MWcVRbjDFpsyMjYMT33nDKwc64ahRdxoq3aRs=;
Received: from mail-wm1-f51.google.com ([209.85.128.51])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xiy4A-000000007Jh-32ei for openvpn-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 18:06:27 +0000
Received: by mail-wm1-f51.google.com with SMTP id
 5b1f17b1804b1-4bdb24bdafbso52756495e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 30 Dec 2026 10:06:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798653980; x=1799258780; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=3Facfqulhyz5a46AXVKQErRm0D64yj/YbH4HEbX+/Pw=;
 b=VAxhR9paiU5R91Ku52SzVtrV3D1rnocFVhX1aykljVOOwlCEHKefaL8V/MVfMqnsK/
 uyHc3BvKJlqCqFQmKI+bshWMotdGq3wBsrjcwuHaghHJQlh3LSogouo6qfnOJq4rT2jt
 yZGl8o4/lBsD3YnrHlsVYnCf8dngzBtrjhze2F6v5SqcKEQGsDNw8m5W9MPoBrJA9/un
 eNMVd9ix4AILSnhm7l0MJho2fXasmIsi5IlBeG3P858EPhFpfD4cnJFsJ8AwddohlWJm
 XDnfjQC3orf0j1G2wYAnYGWP1ihFrAi3FhyFvu3EW1hJSGqVSs4i9qA7YFHfme8/RhKT
 TlIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798653980; x=1799258780;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=3Facfqulhyz5a46AXVKQErRm0D64yj/YbH4HEbX+/Pw=;
 b=DzebvMz8M0zjaoXjngYsmhq+zIWl4u7BOGTIDdf9IsNtXCCOhKmqY8XHZFHe+K57cz
 TzM8E8u7I8jD8bn2xu1kWOhr62200sedWxZWptocoHlTFGOB46UyAbrErbmZ6i4kNn3k
 Mg23w1CDWnvieAxztGvTUpxYrHNwxcz/XnFRdlkotFxycf1WTBLKZYhF7voXOgp2MnhN
 flEBOhjc3h4DP8bNDZYN4qqQrQ5NYQHmmZxxAmeulbtVhlOpkek2ACcucMJpxPmb/pRH
 AxTbt0rAF4xgbpvWW2d2d6fi1Ahc4fJxs76Pt5Tldrpygh7tYh/Y0vAS03nTGNNru9ph
 7wlg==
X-Gm-Message-State: AB4q+uFEQXXSNEAG4yenQbeFZVHbHCiFlzjC7w3TvcSkBepZzxDxnH3m
 uDpRlfWj1WunyQKljI787q23vC8zBNv1AEuIHxbJf0404QhPyniZ+QJG1X9eJgm5hdVfGGupmH5
 VsufVHoLs+l+uFNmgfrVfX11gX8LztH+bSjh8KuS2zyVGrdEBtsk6FER2uwEmvo89keG/2Wn80a
 Jrn9zhtg==
X-Gm-Gg: AZFdTZdAfwfhe/CMOuQcU0enc5nn+xxnw8dwTQia/v8hi3dj2Bd86is8+3yfEpztXGo
 wRze032Du66Jm95ChRMKwPZd5UEqRug1yqAaKMO4ovtOQ0amsO51j+uHasvweLxQsqeXoaWHUSi
 pTgZBEBFuC0rtYHV9kr1sJy9BLpSgIFOF9xhQRh9xgLrilqjj/4W1X7K+SxR/JJBzEzyFcwtuBE
 CzeAWD9jX4lr4TY43vGwnwN+jh7o9pxPNwokao8VsN2EfbZHueL5Ehcpv2RoldOnehw3bcU26/5
 zG0TpmQ51f8MpRRa1ugq5byqcFq0HvQf/bwzMmizeiA/STfGHGAU3z7SPNGhHn8cOVZfijCFOjS
 Bo9jZlSMqeJiKVUQWFGRMo+rFTvInqxTtZBOLI4qURsnEPkyeKTRcGEkBO2yTibhRQLAlmk9jqm
 SY7/wGx/mKJdo+xzG46B/Gqji6Qhu1NZkLmIFhFNw7ng4el5/7hlISLbcmBr2F/PfJVl4ozV15h
 9HSiu7oUeNRwW9bSwL3uaouELY0nuD9U0heKzWDmYxjeWrTidb3J7Db/4RLkS9cAIQ9zgXMBAej
 BnIjsdxN79tOU+lD8DEqpP//VIef/8C0EfJeFyfB3/v6kWMbv7OMohzzH+qKB/DCcepjAyk5EWQ
 jMMpVOpH43yh4xqu+StxNOMPZm29EfYeVJo6Cg2Xy7Ng7krBzyOST+SGVnVoaHExDwXCztISKQX
 BdMbVl/VKmSb3oteMoiekxkMDLmn5xhARvHxiAt1esvLuT9MUwZ1SGXcDPVr8=
X-Received: by 2002:a05:600c:1384:b0:4bd:d632:4302 with SMTP id
 5b1f17b1804b1-4bdd6324795mr404893955e9.14.1798653980000; 
 Wed, 30 Dec 2026 10:06:20 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2f96d9sm1120785075e9.8.2026.12.30.10.06.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 10:06:19 -0800 (PST)
X-Google-Original-From: "buildbot (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 30 Dec 2026 18:06:19 +0000
To: Ralf Lici <ralf@mandelbit.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: combinedCheckStateUpdate
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I5c229bcce9e40ee0cabbd39cacf21865cc6a6087
X-Gerrit-Change-Number: 2514
X-Gerrit-Project: openvpn-rfc
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn-rfc/+/2514?usp=email>
X-Gerrit-Commit: a6ad7ad8a08194dd17c3350da2c572b045f5b5a2
In-Reply-To: <gerrit.1798653934000.I5c229bcce9e40ee0cabbd39cacf21865cc6a6087@gerrit.openvpn.net>
References: <gerrit.1798653934000.I5c229bcce9e40ee0cabbd39cacf21865cc6a6087@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4NjUzOTM0MDAwLkk1YzIyOWJjY2U5ZTQwZWUwY2FiYmQzOWNhY2YyMTg2NWNjNmE2MDg3QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <adf03f1e3f7d0f8398999fb1cd3ae93e5ac025e4-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xiy4A-000000007Jh-32ei
Subject: [Openvpn-devel] [S] Change in openvpn-rfc[master]: epoch:
 strengthen recommendation to follow remote sending epoch
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "buildbot \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: yura.darnobyt@openvpn.net, openvpn-devel@lists.sourceforge.net,
 ralf@mandelbit.com
Cc: "buildbot \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============8832538852808391506=="
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,WEIRD_PORT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
Message-ID: <20261230180619.MBDhQqBXAT-Nu-xReHEn6-47bvV4udEQw-Rdl2LCMds@z>

--===============8832538852808391506==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="Hw+Z1+CAsSE="; charset=UTF-8

--Hw+Z1+CAsSE=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

The combined check state has been updated to SUCCESSFUL for patch set 1 of =
this change ( https://gerrit=2Eopenvpn=2Enet/c/openvpn-rfc/+/2514?usp=3Dema=
il )=2E

All checks:
Successful: ubuntu-2604-openvpn-rfc

Change subject: e=
poch: strengthen recommendation to follow remote sending epoch
=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E
-- 
To view, visit https:/=
/gerrit=2Eopenvpn=2Enet/c/openvpn-rfc/+/2514?usp=3Demail
To unsubscribe, or=
 for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settin=
gs?usp=3Demail

Gerrit-MessageType: combinedCheckStateUpdate
Gerrit-Project=
: openvpn-rfc
Gerrit-Branch: master
Gerrit-Change-Id: I5c229bcce9e40ee0cabb=
d39cacf21865cc6a6087
Gerrit-Change-Number: 2514
Gerrit-PatchSet: 1
Gerrit-O=
wner: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-de=
vel@lists=2Esourceforge=2Enet>

--Hw+Z1+CAsSE=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>The combined chec=
k state has been updated to <strong>SUCCESSFUL</strong> for patch set 1 of =
this <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn-rfc/+/2514?usp=3De=
mail">change</a>=2E</p><p><u><strong>All checks:</strong></u><br><strong>Su=
ccessful:</strong> <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=
=2Ein:8010/#/builders/684/builds/4">ubuntu-2604-openvpn-rfc</a><br></p><p><=
a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn-rfc/+/2514?usp=3Demail">=
View Change</a></p><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2E=
net/c/openvpn-rfc/+/2514?usp=3Demail">change 2514</a>=2E To unsubscribe, or=
 for help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=
=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"=
http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemty=
pe=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn-rfc/+/2514?usp=3Demail"/><meta itemprop=
=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display:none=
"> Gerrit-MessageType: combinedCheckStateUpdate </div>
<div style=3D"displa=
y:none"> Gerrit-Project: openvpn-rfc </div>
<div style=3D"display:none"> Ge=
rrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I=
5c229bcce9e40ee0cabbd39cacf21865cc6a6087 </div>
<div style=3D"display:none"=
> Gerrit-Change-Number: 2514 </div>
<div style=3D"display:none"> Gerrit-Pat=
chSet: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: Ralf Lici &lt;ra=
lf@mandelbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openv=
pn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>

</body></h=
tml>
--Hw+Z1+CAsSE=--


--===============8832538852808391506==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8832538852808391506==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8832538852808391506==--

