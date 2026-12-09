Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97E59606A330
	for <openvpn-devel@archiver.kernel.org>; Wed,  9 Dec 2026 12:31:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=OzTqsNal;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=jUR7wck6;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=YcBVwJ/x;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=T5yrF3Pn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0xjiEHuxp7c5VxZtsVN6NPfI7yyRjCkxxyNttkDvHn8=; b=OzTqsNal9Yz61zdze+1uM+m9us
	VnetYNF986j0q7RhrDvbC+w35Iw67b+obn5rHo+XFBULgnn9wjGqTd/NCROCLTUbCW+IgDWh9tAwh
	IS+956mnBsuaflBvoBjIV8+OSgUE4nDwkdiEwbeInr8U8L3a5PG8NxNxqehQ0jP+gE1k=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xbGpL-000000005Ur-2Onb;
	Wed, 09 Dec 2026 12:31:19 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xbGpK-000000005Uk-1Rtr
 for openvpn-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 12:31:18 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=cJh2e7/vUJ7EkENtrWIr0MB0Lp4R/SC4Q6DoHK7ly5U=; b=jUR7wck6lIUtVGc89bONLvzdCx
 OdCjjMqC0fMFyzHH2n0pOQkjkqdD0Jzrp8BcA55oU1UaZ51T7p6geAdBevNXgWeq944nKejDFKsB5
 p6u87JUDMkQduhJ/rMZ2nCEdrv8KHNoqB4oFraX6SZZQdWz+wc8L9EKVKn4yNVJUCyMc=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=cJh2e7/vUJ7EkENtrWIr0MB0Lp4R/SC4Q6DoHK7ly5U=; b=YcBVwJ/x5mZoSKjkmRZwuaqJ6X
 /vGcFzdGmfnEMuJPqHodkHIZoE2CuXfWIcWCBPuE+k7DnaWJbY9dFyv6ivk7pjL0p/F+P1INZbg/V
 /kQ4d0Ygc//5lstZYZ//rCkHlOcjr+E1OYh0Dz19iiwD46Udl4PJBW/7N9a+kdqIrR7w=;
Received: from mail-wr1-f43.google.com ([209.85.221.43])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xbGpF-000000000wS-0dzy for openvpn-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 12:31:18 +0000
Received: by mail-wr1-f43.google.com with SMTP id
 ffacd0b85a97d-491971ac844so744902f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 09 Dec 2026 04:31:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796819466; x=1797424266; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=cJh2e7/vUJ7EkENtrWIr0MB0Lp4R/SC4Q6DoHK7ly5U=;
 b=T5yrF3PnTvy93Ay+0+HPv7NA3NeiQqmv60jDFBu/xSUuFPAjFIyOaKjwvplVmlGFSf
 52+dj8ZQaFvoofmVr3GD3iDcRVo0IaG4+XUQUtgvvdX+rpbmo1nrO0uxZFJ7yNGMKE2u
 uZWEym/9obDznN9PD1M1aH6Wfiy5eY3hMRq0rXfuRSuQfvKyhVaI0lnFLW+vqt/iqZiJ
 ArRBVyAKOUIEZsCXetZk/MD9cOqXEY1W4RnWaBQpMnCazVWKM17zUNLr7KaNZXg+KGF+
 lmp9WFZ94Yk+aJcnIm6kKe0XQpwqcL78aHP6rxKIQ+xEXPnnW4EkYlNOnjtmAhLiPrLV
 rAfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796819466; x=1797424266;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=cJh2e7/vUJ7EkENtrWIr0MB0Lp4R/SC4Q6DoHK7ly5U=;
 b=M+wcFWI9NdjfK5eSOg6jar0sZtblN3H72GDd56uM4454ELvd+SZMXGMXHBapX43Gen
 yA8stkQ2lyKrqYenVrbKX0rUEy4N29x75fwG5huByvzIFYEylAuBCCQvcv2cVG7R/M63
 se+q2W7nKI1V3TOIBxAcuUQXV/9FEAm6BJ4W0CESKoZxlGb1CnEvJfFQ+cTz2cA6xtDo
 /3+wXRNtCH+HoBeu67VOIVzsKnQDhX5qNA5pza5yde/XhGKwFVEdXL2SJwU3z5YoGrKn
 X73Q28yzzfd/hjJMe9OHwBDKdK0Qs29TM4ZxMG/aKEjsf0w1rigpxu3NUvHZZ/Pi9xIB
 dlZw==
X-Forwarded-Encrypted: i=1;
 AL+hErExHoJ4Xg1RfE58dFbkoHuzh4+QizEtA64WMnovUOfS5qAJBYUUr8wcB8MG5x60MlXOtva9y0EPtJP8gS9s@lists.sourceforge.net
X-Gm-Message-State: AB4q+uGHCED8S2UlyMYoEmVwITjwjjsWAC4gMuKTZnYsE9y34CnBIRis
 5KYm5hbyw8WEM/cKbew0WTEINLM4bnCeqZFZE1BgWBDRuOMB82gbp26eIxJc1/0nJ6eKRXL0qCO
 zCCkvZkYunuHX0oQVv2bhxC94LKkhPE8hfS46ZJd2DqsVjF3rW25fHoEFT/4xMyBouKfg
X-Gm-Gg: AZFdTZfghsbT4GfH9zoC14yUPjtttX1LlQXmZquzyRppFa+0SAFqp1nIypjnsqqN96b
 rBDGLXmJ41XLZeiUCS1BvEMXW+Psopy0qt2lUL+thSW8S7ggVuP07gr44+qIB30I7SDYEcNgcsA
 quZBTM9eL9e6yswMoqdfKf6WsNVN+WIOfpCKA3UcSzSFKfDsG5RbUp/FRLnyKBT8EuhPMzIigLL
 DGMFW9Esg3lCUWaYSlFxOW/dWcy2h6OIcj+YHu3aLc38JFuedj62sQf0TMg8+pv4KtQfE/9OK09
 x0dtXaFS0nCZKY4pBDVEKtv8DGSeuB5hg1t1KWTsO7B/5suKul7HQGPeVHMD3oGbw4iI9FR04NR
 7HH5NHkKe3UaRoiDCNjA7AvGa5PSOZNNq1hKkz3kWlaxb7FWDUnBTjxS0OaofqfsZManUhuisoh
 bL3xQox0zCLQ8eMG4OMXfR6TKyeBTMOfTsOJhyEbnPo7UNwaKJKVUvIqBQsPsxnoBelzV0BPauG
 NtRpmb+Ca8TKHfwYmvferadxei1vKzFrQiQwAAk8jhCns3x5fzr5gcrdl0aDrGM7KM0uQDF2vDh
 smGNjkl35NM3hTDHj6+e2Rn6Nz/mh5ffV1IQMQ4nFWNdoBDY1ZGeiV4rDmo0NfQnWaIYw6G9HEn
 86SnlNelt6Bsy9ZarTAxG75mIvtUaE1A6DB+Lr8MjtudAntBgJEgiYkXZfsJkG3Q+mFsOYisox7
 oQ5WhgUZvrftUJSQ==
X-Received: by 2002:a5d:5e81:0:b0:4c6:e973:cf27 with SMTP id
 ffacd0b85a97d-4e048983e8cmr4476561f8f.35.1796819466176; 
 Wed, 09 Dec 2026 04:31:06 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e0298adfc2sm6030773f8f.48.2026.12.09.04.31.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 04:31:05 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 9 Dec 2026 12:31:04 +0000
To: Aravind O R <aravindor@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I5c2b3d0ff3b9a8bbbfe605b2805b9af178c84d9a
X-Gerrit-Change-Number: 2410
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2410?usp=email>
X-Gerrit-Commit: 2eafa9242c7f0b4b90b4e7e038098f2fd7489668
X-Gerrit-Comment-Date: Wed, 9 Dec 2026 12:31:04 +0000
In-Reply-To: <gerrit.1796571151000.I5c2b3d0ff3b9a8bbbfe605b2805b9af178c84d9a@gerrit.openvpn.net>
References: <gerrit.1796571151000.I5c2b3d0ff3b9a8bbbfe605b2805b9af178c84d9a@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2NTcxMTUxMDAwLkk1YzJiM2QwZmYzYjlhOGJiYmZlNjA1YjI4MDViOWFmMTc4Yzg0ZDlhQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <f24fcca8c8baa8da616575eca33121ead78cf26e-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xbGpF-000000000wS-0dzy
Subject: [Openvpn-devel] [S] Change in openvpn[master]: configure: compile
 the hardening flag test with -c first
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
Reply-To: frank@lichtenheld.com, aravindor@gmail.com, arne-openvpn@rfc2549.org,
 razvanc@mailbox.org, openvpn-devel@lists.sourceforge.net, gert@greenie.muc.de
Cc: "Frank Lichtenheld \(Code Review\)" <gerrit@openvpn.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============1774887868675301244=="
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1774887868675301244==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="5bilVWtNLMo="; charset=UTF-8

--5bilVWtNLMo=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Aravind O R, Arne Schwabe, Gert Doeri=
ng, openvpn-devel=2E

Frank Lichtenheld has posted comments on this change =
by Aravind O R=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2410?usp=3De=
mail )

Change subject: configure: compile the hardening flag test with -c =
first
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch =
Set 2: Code-Review+2


-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/2410?usp=3Demail
To unsubscribe, or for help writing mail filters=
, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-Message=
Type: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-I=
d: I5c2b3d0ff3b9a8bbbfe605b2805b9af178c84d9a
Gerrit-Change-Number: 2410
Ger=
rit-PatchSet: 2
Gerrit-Owner: Aravind O R <aravindor@gmail=2Ecom>
Gerrit-Re=
viewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Li=
chtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Gert Doering <gert@gre=
enie=2Emuc=2Ede>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eo=
rg>
Gerrit-Reviewer: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet=
>
Gerrit-Attention: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>=

Gerrit-Attention: Aravind O R <aravindor@gmail=2Ecom>
Gerrit-Attention: Ar=
ne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Attention: Gert Doering <ger=
t@greenie=2Emuc=2Ede>
Gerrit-Comment-Date: Wed, 09 Dec 2026 12:31:04 +0000
=
Gerrit-HasComments: No
Gerrit-Has-Labels: Yes

--5bilVWtNLMo=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Aravind O R, Arne Schwabe, Gert Doering, openvpn-deve=
l=2E </p>
<p>Frank Lichtenheld has posted comments on this change by Aravin=
d O R=2E</p><p>Patch set 2:<span style=3D"border-radius: 3px; display: inli=
ne-block; margin: 0 2px; padding: 4px;background-color: #d4ffd4;">Code-Revi=
ew +2</span></p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/24=
10?usp=3Demail">View Change</a></p><ul style=3D"list-style: none; padding: =
0;"></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/open=
vpn/+/2410?usp=3Demail">change 2410</a>=2E To unsubscribe, or for help writ=
ing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?=
usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2E=
org/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://sch=
ema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/2410?usp=3Demail"/><meta itemprop=3D"name" content=3D"=
View Change"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType=
: comment </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div=
>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"d=
isplay:none"> Gerrit-Change-Id: I5c2b3d0ff3b9a8bbbfe605b2805b9af178c84d9a <=
/div>
<div style=3D"display:none"> Gerrit-Change-Number: 2410 </div>
<div s=
tyle=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"display:none=
"> Gerrit-Owner: Aravind O R &lt;aravindor@gmail=2Ecom&gt; </div>
<div styl=
e=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Frank Licht=
enheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> =
Gerrit-Reviewer: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div s=
tyle=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@ma=
ilbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: openvp=
n-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=
=3D"display:none"> Gerrit-Attention: openvpn-devel &lt;openvpn-devel@lists=
=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attenti=
on: Aravind O R &lt;aravindor@gmail=2Ecom&gt; </div>
<div style=3D"display:=
none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </=
div>
<div style=3D"display:none"> Gerrit-Attention: Gert Doering &lt;gert@g=
reenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Da=
te: Wed, 09 Dec 2026 12:31:04 +0000 </div>
<div style=3D"display:none"> Ger=
rit-HasComments: No </div>
<div style=3D"display:none"> Gerrit-Has-Labels: =
Yes </div>

</body></html>
--5bilVWtNLMo=--


--===============1774887868675301244==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1774887868675301244==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1774887868675301244==--

