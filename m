Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F0CA606A31F
	for <openvpn-devel@archiver.kernel.org>; Wed, 30 Dec 2026 04:14:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=VDFpCtir;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=YWtjdVc2;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=L3kD8dyO;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=UU/EmGZL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VGDLU2490G+YHRqANgbi2sjyR5wIO6piI5MgjWIDJm8=; b=VDFpCtirUWnoZXY2cdt1yN004n
	r2WnI/0yTfeNtgmVpA4JDrZD6EXVUnjDDKVnkiKWwgtLnKPqznG7gJXYwAobFmxCFrN52oJ+8Yrsw
	Matxo7UrvbyQeg9UY+teCjvapCjfRfKFaVdE4kWNPVfPK/WTGKT3dnpTkOuG0cklf/P8=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xil4e-000000005Od-0dnU;
	Wed, 30 Dec 2026 04:14:04 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xil4c-000000005OW-3n3B
 for openvpn-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 04:14:02 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=DbEUnUKohD1I77AG7jXDialFzwSJQi2WllERbokKC0Q=; b=YWtjdVc2qfz30AJoI8xMUu1qWd
 WVx/fAgnQq2uC6df2SVOo7wRL2ky7F8tI8jhLcmrX5Y4KPUlHrd+Sc899v0nBGpwdcRZFPLzNCRz5
 ZN/LrdPEOU+XlvE7Oubvduuyt02tgVas6sQ7c/wT+ubW6rP4Thi9oHEHZi6viMYYN5Gs=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=DbEUnUKohD1I77AG7jXDialFzwSJQi2WllERbokKC0Q=; b=L3kD8dyOPaoVPdJXUguuMdxVbq
 Kdh86ucGzIqPhLK94pPI3WgAZItXwMZFRs6HYBuXSIQQCN76PfgJ9OknQRgeMOTLcEscQhBOtffZo
 vJd27sTbh41Ez8aBnb4xwMVYdHcxu96zA7ye+aFdGfhBH3CqCo7saE//N6h9lUQl1uus=;
Received: from mail-wm1-f50.google.com ([209.85.128.50])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xil4b-000000005od-2HhR for openvpn-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 04:14:02 +0000
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-4bdc22dc8efso65482085e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 29 Dec 2026 20:14:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798604035; x=1799208835; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=DbEUnUKohD1I77AG7jXDialFzwSJQi2WllERbokKC0Q=;
 b=UU/EmGZLsRcTLLD4VHrNSJ8iiGcmmPcz0ZjRoTRRlg4OfJI8TOvHy7Cky7slW/n5YQ
 VeuEcjQa1O0Ef2ZxghccZFlXmo/RA6rfRimwtFumqtJkyLtbskgEN6/vGNYvFUwyVSe+
 ua9s3srWR2Jd0p3mZjGLRDBCBa7zr/2WzSsOMIM7zhMazAsli/lrptSW/RmnVHhEJFZh
 k5jC+gik1w56g/nVlMOfF7+kI/40Lqa+j0eaMDG2jk0w9lWhFwOkFiHMIsfX78fRfDRo
 Fi0+t2PMNbChJJBEN/aaVTFKVfM0oqzHGCNn0/0pMY0KWhgVsC8kO7iis8W1j4k2ruW7
 cjQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798604035; x=1799208835;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=DbEUnUKohD1I77AG7jXDialFzwSJQi2WllERbokKC0Q=;
 b=lOg8L6wMe7aT88yRO8lHwHFB3rkcJRwtGE1A1+CV44ASvdUxSby2/JH0tMGTZ8XZVA
 Ndy5cBVcvzNBHLW5/neEpQXmwCjcZOo5yh7CsCkhA08i4EtHmkP01oG8NbeBRPaNIejK
 +Uqr11dfceM/zOk4OWoKcoCZci931RKC3Zvaev1g3ZJG+B5th0Fhk4xfOyvtWKAhyGn7
 BZAc4cVWcQZNCxUQDO9zlFHO9sz6B/dvnHCfxgFMm9WVa2m8pkiJaBV/N0VN60oelDME
 QECMNVgFItzuJwpd3xak9kicNuphD+vB1LsYC73DxbooDYnjPQg++/fBncQOOZvQVILV
 7YjA==
X-Forwarded-Encrypted: i=1;
 AL+hErHzq+EepAMFYcTdHpM3keSMQYfjDcgnwbKL5A99jEiTMkGuTrx1N4s+M8P+0UYUTkdpY7WOXJgUCVj3jS24@lists.sourceforge.net
X-Gm-Message-State: AB4q+uEDgisel+sWPIjIC1r6suOunQHWviof5vhCqcJkKIQA91dzEwCG
 RwqtoygU5UmpEnoWlH0lIDWNHq28xSQXz4AcI8bxNECXOFjc1M38exyaZ/aQyoYH0gX8/gFTrRR
 qNmWfI+eIan8Td18UFOTpoXonOAser9gqMjWijgqi+XfkjUqVj2s54z94MLVl3Gc5G96z
X-Gm-Gg: AZFdTZcLpRaTQmNnHIkXeBjUUDN/I81garyVFLPf3oFAQsKF5azL+jqOfJ4cmLBHA2M
 aDG+MWndZdasOyP+4U+NkfXDI9JK5YwUvtYNPxXwwMyOMoaXSroyCPPxlPrPP0hkh9UwwBZKigQ
 TMqU+JnMtJPzP9VlZ01pU0Nz98rmHwXX4v/PSwrYml40Zhx8l9v8urMMS4OABvno2gyHxBgEDpI
 n5ehbNSivZLRQ8iJq84HkJuGjJk+yyP6Ttl76VbpnyI3AjeNsp8/QUyyMsS+QwmEnjE2UzCite2
 7W5WBKA4cuTOdEgitBTzTS5IQB5CP8os1d5DZ8rj3+s8U+QF/yD+IMqP8FyiWvwEjy8cpZRKAIu
 PMYR51O+grVEjNMUo1iWKkOQxXPQ6FT396hWr4hyoOj43YcHtBw+5fY0JoL+t9R1mPgjzB5nL+X
 LBiqDzio2EAfZl0dRVVqLMcLvbLscIdEKTH+q14ECPMuP/N3aNB0PyE3y8v8fiLHEjjRavHBG4T
 55Zd3wsYkhxdObZi1ZGWvSTuBExYa63423MHsYie2CUxK5oDQRwQD40EX3fp9dh9AtA/D5+3SFh
 +7CkBqwyfe0hjdxr2uIm7XnY9L/spiK0YdvBr5gB8kaPFG9IFH/p24YJq36iy/P496Cm5KbROLC
 zwmnwZSIZ48zmxHDnE25ONsAxgk8IPBwKNAGmN8thdHrc7qEsk0GBN6jMdYT2HaBhtHmTzYt7JI
 H/aOvBeXgJ88UI5QbNtGXvxHhkJgoEBAqD108gZbU=
X-Received: by 2002:a05:600c:37c7:b0:4bd:9fe0:fa2f with SMTP id
 5b1f17b1804b1-4bdcf8dc9b0mr412981615e9.30.1798604034502; 
 Tue, 29 Dec 2026 20:13:54 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda3a8ccb2sm562971045e9.1.2026.12.29.20.13.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 20:13:54 -0800 (PST)
X-Google-Original-From: "Hansaem Wi (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 30 Dec 2026 04:13:53 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 6
X-Gerrit-Change-Id: I69b33fb29ea91fa010430de3ae357608fc780ac1
X-Gerrit-Change-Number: 2448
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2448?usp=email>
X-Gerrit-Commit: af1049ea4f2e6e55bd2602929aaf99b4f2e8777e
X-Gerrit-Comment-Date: Wed, 30 Dec 2026 04:13:53 +0000
In-Reply-To: <gerrit.1797643608000.I69b33fb29ea91fa010430de3ae357608fc780ac1@gerrit.openvpn.net>
References: <gerrit.1797643608000.I69b33fb29ea91fa010430de3ae357608fc780ac1@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3NjQzNjA4MDAwLkk2OWIzM2ZiMjllYTkxZmEwMTA0MzBkZTNhZTM1NzYwOGZjNzgwYWMxQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <478810578a5c61f008f8a1c9e32ba10764b144d8-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xil4b-000000005od-2HhR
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
From: "Hansaem Wi \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: hansaemw@gmail.com, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, gert@greenie.muc.de
Cc: "Hansaem Wi \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============8327207420132737771=="
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8327207420132737771==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="Aaqu5X3ojDA="; charset=UTF-8

--Aaqu5X3ojDA=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Gert Doering=2E

Hansae=
m Wi has posted comments on this change by Hansaem Wi=2E ( https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2448?usp=3Demail )

Change subject: Keep crede=
ntial, key and config file contents out of stdio buffers
=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 6:

Patch set 6 is r=
ebased onto current master, so the parent is merged now and the two Code-Re=
view+2 votes carried over as a trivial rebase=2E The Build-Request vote did=
 not carry over, and I do not have permission to set that label=2E Could on=
e of you add Build-Request+1 so CI can run on this patch set? Thanks=2E


-=
- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2448?usp=3Dema=
il
To unsubscribe, or for help writing mail filters, visit https://gerrit=
=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-P=
roject: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I69b33fb29ea91fa010=
430de3ae357608fc780ac1
Gerrit-Change-Number: 2448
Gerrit-PatchSet: 6
Gerrit=
-Owner: Hansaem Wi <hansaemw@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <ar=
ne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering <gert@greenie=2Emuc=
=2Ede>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit=
-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attenti=
on: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Attention: Gert Doerin=
g <gert@greenie=2Emuc=2Ede>
Gerrit-Comment-Date: Wed, 30 Dec 2026 04:13:53 =
+0000
Gerrit-HasComments: No
Gerrit-Has-Labels: No

--Aaqu5X3ojDA=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Gert Doering=2E </p>
<p>Hansaem Wi has =
posted comments on this change by Hansaem Wi=2E</p><p class=3D"blocks" styl=
e=3D"white-space: pre-wrap; word-wrap: break-word;">Patch set 6 is rebased =
onto current master, so the parent is merged now and the two Code-Review+2 =
votes carried over as a trivial rebase=2E The Build-Request vote did not ca=
rry over, and I do not have permission to set that label=2E Could one of yo=
u add Build-Request+1 so CI can run on this patch set? Thanks=2E</p><p><a h=
ref=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2448?usp=3Demail">View Ch=
ange</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p>To view, vi=
sit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2448?usp=3Demail"=
>change 2448</a>=2E To unsubscribe, or for help writing mail filters, visit=
 <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</=
a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div =
itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><=
link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/24=
48?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></d=
iv>

<div style=3D"display:none"> Gerrit-MessageType: comment </div>
<div s=
tyle=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display=
:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Ch=
ange-Id: I69b33fb29ea91fa010430de3ae357608fc780ac1 </div>
<div style=3D"dis=
play:none"> Gerrit-Change-Number: 2448 </div>
<div style=3D"display:none"> =
Gerrit-PatchSet: 6 </div>
<div style=3D"display:none"> Gerrit-Owner: Hansae=
m Wi &lt;hansaemw@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerri=
t-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div sty=
le=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt;gert@greenie=2Emuc=
=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan =
Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> =
Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </=
div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-o=
penvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attenti=
on: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"displ=
ay:none"> Gerrit-Comment-Date: Wed, 30 Dec 2026 04:13:53 +0000 </div>
<div =
style=3D"display:none"> Gerrit-HasComments: No </div>
<div style=3D"display=
:none"> Gerrit-Has-Labels: No </div>

</body></html>
--Aaqu5X3ojDA=--


--===============8327207420132737771==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8327207420132737771==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8327207420132737771==--

