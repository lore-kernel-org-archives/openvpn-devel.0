Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20B04606A31F
	for <openvpn-devel@archiver.kernel.org>; Sat,  2 Jan 2027 00:10:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=bwHOh8pE;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=T+9CTLN8;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=jFr2XwvB;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=H2H1akRQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=sHprGToyimS4LmGH1e+JT3En55KuP6mtbrT/zg6VvPg=; b=bwHOh8pExABcTsJ4vydaz4XXaY
	Jtr4ULdK64NG9KD2MEpgnOZa8x4iMHJStcW0Ap+alAGyoHq8C4QZs9X3vJh1ylEpOt92iV1lIwERY
	wKEcQi43tllm/Mq/nk8zTVwOxraArfUCSTh82WSLHWS49Bkgm700rkkC8DGH9LRpl+f0=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xjmhr-000000007qZ-3Ewu;
	Sat, 02 Jan 2027 00:10:47 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xjmhq-000000007qS-13ra
 for openvpn-devel@lists.sourceforge.net;
 Sat, 02 Jan 2027 00:10:46 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=pk7xp6DeHhk5Rof75z5cwHKspcSfrJW/wn1lRkogs4Y=; b=T+9CTLN8a8xxpYYVHIeEkb2g89
 pIYfMi78s4qnHojRjUuWeYZAQP7MrVNrRnCdfdKdgRBEn73WurPiO/JKWTx3bgkpT39fx3Slu19yR
 GwqvytsYQDlxIymfYkLa19VE+a7UUaexJsF1Jsr0bqnC8aMIboA+S9+gyNGdMGBbaEkU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=pk7xp6DeHhk5Rof75z5cwHKspcSfrJW/wn1lRkogs4Y=; b=jFr2XwvBwUydfxGQWQluaBnZ1Z
 x71jYqM6AMRiWIHL4736fbqyYcqpa+BuVTgreT60oLWZVLLlPJIT2Axr3p2xdVYuNUbFRSBPiByWK
 EVxM+1MkdoLnrbT2L49nyD33K0sJsI63VKqWoLMqMfRMQRHRnkVmvdR1YhMit4pzck1A=;
Received: from mail-wr1-f45.google.com ([209.85.221.45])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xjmhp-000000000ZZ-1HNg for openvpn-devel@lists.sourceforge.net;
 Sat, 02 Jan 2027 00:10:46 +0000
Received: by mail-wr1-f45.google.com with SMTP id
 ffacd0b85a97d-4f21e863430so263103f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 01 Jan 2027 16:10:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798848639; x=1799453439; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=pk7xp6DeHhk5Rof75z5cwHKspcSfrJW/wn1lRkogs4Y=;
 b=H2H1akRQrZ8wm7VKzQHwX4ZA065DzwvmfsKQXvirD0WiUOtqBt6NFsipSuce4dyoNs
 ZexOccqd+YTyyfmpgUbNDTbKT9d4qNGOOhfijm1hASZIbwQgktPfdDzi6+b6kGBTx+YH
 G2B8MR1Eou0OGzWMp6K/ETQaUKY5yTYfFVv5wgJA4XVO1o3i2VMGTw15XDmJZ5J5Kxzo
 dL+6IQrZvphOuqwWScbyD5y42qlCN/VWI5Btm4cvi6l4n8IsSxGbbR6FOw2v3Ba7L5oF
 TuGxeZSTJjjP0qGDbepqLdttTr3S+UU1xQierqajouVabpa7kFrNC7q8Be4iaosLszRw
 Y0qQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798848639; x=1799453439;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=pk7xp6DeHhk5Rof75z5cwHKspcSfrJW/wn1lRkogs4Y=;
 b=DNWtLnr9uTYIXTltlOF2ykM4FyTRdW4xkpd1yGd4ZkPhpz+Aq25e4GpBIFlgR0ArfZ
 UbzO2M1NBxM0Nzy8Qua8cLTpcf98Vb8z2i1AHQpwjMioicfwj8i/1OUACO3/fh9IYVTI
 RxNDmVchzbLGZarb/AIcy0GoK8c7qurtlG3caoJWKXpaSv16fyx+F/FgqW0piHy818wy
 objfkGVCuUQGNY029TWSBovIunxy7ML+KtRP+3mygy5cst+mE6z8CjlrxUg2Q4a3zQO7
 ++Sk5tGyAOwrRqFusEXeLdVMrdBrr3E+xQtJCBOaH9TxEE4g+12XijJ/gRRe/lgoevDR
 ZjHA==
X-Forwarded-Encrypted: i=1;
 AL+hErFNsnw0DpM+UJ3b+fpcXk7pA41DRGskpVn1/dbBW34z/hoGTfOdoI9hn19LNiRtEDYS1TvRnOxrxa/XHGAn@lists.sourceforge.net
X-Gm-Message-State: AB4q+uFO2b4zGoKZpCoaWg/FaPGIO4Gl98sXu4pcUagAHfmo9TE43a4B
 ySkR5rI/ZQhfh04T/2iCdZNRGon7Z/TpBdcl+l47XJT8yh64p5jsFHU8YN/pM4s0SdiHwPhIvca
 CkNqAXyCqIpg+3E7WiemImeIg7L1QxCK3MtQKdQcI5HsV0ZqEVi/GBRFDk/VsRxsJyMXCtOBJmM
 GYqb62og==
X-Gm-Gg: AZFdTZfzcBnhDKCNNrfAZAPGca8hUBySCCMWCMOQE3p0qj7XKHt+WypaZob/2hAc6sX
 +qr2ZMVefhEly/f9oKvW8Nzlxw5p/YKIexRKoNTZGrLvsiIyu6+komCgfA1yISNkObq0d1au/Y8
 z+WLlf+YGmNfz0BCbXSt/srCG6XZ3ZfFbws46DqnELksFew1r/WJKghLerue8QHunJMPjdKMaKq
 aVdd68FrtVeNxKr03cV4yiujv+N/ch55/11dhYVKY7XSCzkltisWKb8kx1JZYKYMY57sBUin1Sr
 th/7+SmTyf1uj2dttt2mPCD4ANAP8a1StYmUdCmVoI9bh4O+rvD6boV3vnKMlJCc3/ni6g0og7N
 pMKThVsp6tyfQt2IExEqgVQpeCGP0OE1aY1p5svXTV0ZOHv49BV+2EDkOLXcjgSViJhIX1QAFGi
 m+rPyU9OIIvUFWC+pnC9oYa5ZPtuCZwmdScafA+e+PFH82+4J2ovXpnKisa0LplSYfqJgZ+FYEz
 X0xrvsMT4t4JP4UhGn042n74unTh7IJX1H31pA+HfF9PywvbLqLSdyU268Aen31Fim1Wuz657NS
 AO1S9ZjqBHY54oG5dNMprv02OQmPhasWyKTQQk2FpqSFfUO8FqPSWTlbn0LIiO0MtXeosBHibHV
 VsTXLSlzXEC+tM2wxrktKdx0yUaW0Uq0f+LHwqmnyaMvn/AtLdBpVx2MnJjyVfYzTbobtKT16hq
 j4OlPsTZJQWETdgWzF+77u9us1YknNnxPnPSfH
X-Received: by 2002:a05:6000:2681:b0:4ef:dbab:1696 with SMTP id
 ffacd0b85a97d-4effe8c38c1mr53633604f8f.18.1798848638221; 
 Fri, 01 Jan 2027 16:10:38 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efe6eb15bbsm78092190f8f.42.2027.01.01.16.10.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 16:10:37 -0800 (PST)
X-Google-Original-From: "Hansaem Wi (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sat, 2 Jan 2027 00:10:36 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: If7c43f55a8eafceacbad79e7b073b30624a46afe
X-Gerrit-Change-Number: 2523
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2523?usp=email>
X-Gerrit-Commit: 276fc029f96ad317c2330c6c331249afbc154477
X-Gerrit-Comment-Date: Sat, 2 Jan 2027 00:10:36 +0000
In-Reply-To: <gerrit.1798810322000.If7c43f55a8eafceacbad79e7b073b30624a46afe@gerrit.openvpn.net>
References: <gerrit.1798810322000.If7c43f55a8eafceacbad79e7b073b30624a46afe@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4ODEwMzIyMDAwLklmN2M0M2Y1NWE4ZWFmY2VhY2JhZDc5ZTdiMDczYjMwNjI0YTQ2YWZlQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <2fc9b9849724922d077d0a95f1826a2de1de31ba-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xjmhp-000000000ZZ-1HNg
Subject: [Openvpn-devel] [M] Change in openvpn[master]: buffer: keep
 gc_malloc() and gc_realloc() within ALLOC_SIZE_MAX
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Hansaem Wi \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: hansaemw@gmail.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, gert@greenie.muc.de
Cc: "Hansaem Wi \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============4781965639159082036=="
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4781965639159082036==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="Ib5o0CjsT4c="; charset=UTF-8

--Ib5o0CjsT4c=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hansaem Wi has poste=
d comments on this change by Hansaem Wi=2E ( https://gerrit=2Eopenvpn=2Enet=
/c/openvpn/+/2523?usp=3Demail )

Change subject: buffer: keep gc_malloc() a=
nd gc_realloc() within ALLOC_SIZE_MAX
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1:

No - I did not find any caller tha=
t can get close to that size=2E The allocations I checked are bounded by pr=
otocol or option lengths well below it, so this is purely defensive=2E If y=
ou do not think that is worth the extra code, I am fine with abandoning it=
=2E


-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2523?us=
p=3Demail
To unsubscribe, or for help writing mail filters, visit https://g=
errit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Ger=
rit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: If7c43f55a8eaf=
ceacbad79e7b073b30624a46afe
Gerrit-Change-Number: 2523
Gerrit-PatchSet: 1
G=
errit-Owner: Hansaem Wi <hansaemw@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwab=
e <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering <gert@greenie=
=2Emuc=2Ede>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2E=
net>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Com=
ment-Date: Sat, 02 Jan 2027 00:10:36 +0000
Gerrit-HasComments: No
Gerrit-Ha=
s-Labels: No

--Ib5o0CjsT4c=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Hansaem Wi has posted comment=
s on this change by Hansaem Wi=2E</p><p class=3D"blocks" style=3D"white-spa=
ce: pre-wrap; word-wrap: break-word;">No - I did not find any caller that c=
an get close to that size=2E The allocations I checked are bounded by proto=
col or option lengths well below it, so this is purely defensive=2E If you =
do not think that is worth the extra code, I am fine with abandoning it=2E<=
/p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2523?usp=3Demai=
l">View Change</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p>T=
o view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2523?us=
p=3Demail">change 2523</a>=2E To unsubscribe, or for help writing mail filt=
ers, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">=
settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMess=
age"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/Vie=
wAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/op=
envpn/+/2523?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/=
></div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment </d=
iv>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=
=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"=
> Gerrit-Change-Id: If7c43f55a8eafceacbad79e7b073b30624a46afe </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Number: 2523 </div>
<div style=3D"disp=
lay:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Ow=
ner: Hansaem Wi &lt;hansaemw@gmail=2Ecom&gt; </div>
<div style=3D"display:n=
one"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </di=
v>
<div style=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt;gert@gree=
nie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-d=
evel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"d=
isplay:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg=
&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: Sat, 02 Jan 2=
027 00:10:36 +0000 </div>
<div style=3D"display:none"> Gerrit-HasComments: =
No </div>
<div style=3D"display:none"> Gerrit-Has-Labels: No </div>

</body=
></html>
--Ib5o0CjsT4c=--


--===============4781965639159082036==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4781965639159082036==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4781965639159082036==--

