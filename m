Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39E45606A31F
	for <openvpn-devel@archiver.kernel.org>; Mon,  7 Dec 2026 16:21:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=G/uIH4yF;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=ONvQpex7;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Bnz2vUG7;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=f/XoS1ps
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ecGf2KG3vWTJnMXQi2FFlsD27JgV7rTaa868FML6ebo=; b=G/uIH4yFRt+3k8965NipBIw6bA
	43K7BiK/zONeITjooMDr3ol72rU6Ii+W/KHAVElT44wHVXsULmWFg6jpgK0SFUnTUfNao6cfBb6cu
	FvcJ4pw3N0jpzuCgEWsPpJkoBS9ZLs3NYxtRoI62toBgxOFALvPN3rRixoGSPfEeP56Q=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xabSv-000000007O7-13St;
	Mon, 07 Dec 2026 16:21:25 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xabSt-000000007Nt-2fJp
 for openvpn-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 16:21:23 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=CIjgqsmqbV0yuqDk8HIJJ48OLSd7OUi72R3Cn3yNlLQ=; b=ONvQpex7r2ZpxvTUQ73QjdhtZS
 LNYm0hdBW6Svr6hNBiNa3wFCKpIC2yMxvLHxvPeCyhd5q7KN7mo+CEkr0sweOPae490E3MJClv+JX
 h6g+yj8RTjT6TXYPSlagDpe0Y/tFnZx7u0wC2g1KRfFO8tTwzukxikWUaPd3FTvwz6no=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=CIjgqsmqbV0yuqDk8HIJJ48OLSd7OUi72R3Cn3yNlLQ=; b=Bnz2vUG7mSeEyDJNI3RNxMWetE
 LcyJWCBkTs7FO+iSQvAZUSwpU5nsLln/fbFxgeHkJHkL4NeEDQyjhuf24MWp6VKdp/Y8YwM1rk11W
 1B6ZpXCkgfnI+iPnSDak6Pz23vWsQxL+FALQMEUy3bjlgTbVriOlsFcxgzs2M6MFuVfY=;
Received: from mail-wr1-f44.google.com ([209.85.221.44])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xabSr-000000005Rp-3A2i for openvpn-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 16:21:23 +0000
Received: by mail-wr1-f44.google.com with SMTP id
 ffacd0b85a97d-48dfc0421d9so2988555f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 07 Dec 2026 08:21:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796660475; x=1797265275; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=CIjgqsmqbV0yuqDk8HIJJ48OLSd7OUi72R3Cn3yNlLQ=;
 b=f/XoS1psCBqmjrfdq8HDL0DgWG6qRwjKoAt4mPM3zUCX4R6XyrnzNG3DoOVpgshpV9
 yM8bqqT4qAjRVEXq+yEUI6Uwnw8gioGDAsYvns+s9iBE4qenvBvoc8rxBR94Z1dw2dzT
 4Z6WbXELrk4KxPDTvkPSx7soaoQV/64Xp/Hpg4gJqYKCqNJ8s0cB47a2GoxI719vlxBf
 mzZMNdKo75rzcvMxlm9ur5vje8C1sNNVSIhmyfCBpSvASFwzH45h5t6g4oIwPcRU4AZD
 doWbZumacjbqf9wOp4YgqPZ9jv5xUX1JDpu36bKGtzpBI/h2EHMKCQpTb59nA7ybUPH0
 GPNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796660475; x=1797265275;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=CIjgqsmqbV0yuqDk8HIJJ48OLSd7OUi72R3Cn3yNlLQ=;
 b=FJ31Cecyy1bWAP6qMagDz7nOiFRRAQOTQWBKbuFbuzyQ+m2/Qel9NgXX08HAEXsjO9
 emkTDuvvDTBsC74itlUQHACeSwY+TbCDW/atO8MEymNpgf9f4e/7wsSnV6JGiJqkpAO/
 BzhYTwtJBy2OOfH744UW1kxTjAZFnROOE08VxaUS2tcbFDWN3B4Z8KGQTJGRLYYy67+F
 PRaIPhUr7e42Rcl8zmFofrt5VeF+WEtILwgetf58GLJqL6AuOgZh88NPB57RZDpNnB27
 8f8A1mDJn9WcOupYPgorU6dwFpRjVpIVYt8lNHFJtQKLpmt5FWJVqaUFB9NTN6o8u4js
 QAZA==
X-Forwarded-Encrypted: i=1;
 AL+hErE+fMcVOzoYhSIVaebLnkb40DpM1UMLUimMgA3n7aJLbW+AAzjHt7aZ2R3UltCCpayFvexhsySYXlHm84/o@lists.sourceforge.net
X-Gm-Message-State: AB4q+uHaW/+sZUyKmqOqDWCgq819H1qid3ZzOWscITUb0K8mOHMcc4v7
 X/OdXJ6pD6vgkiEjsC5ndCeyC2h82+XOTeC82hwO0HNRwvHGSYENV2UH4ocBJUAfeI58OPSnELD
 n/JGkuZPgHHCVdR11wgIthtnsjYgIpKAvxOgaB1fYaNjgJOP4apOCl/hT8fyHyq7osVT94MFXLA
 2jOwa2rw==
X-Gm-Gg: AZFdTZeQT1Q2IMc7hvc71uNui6x8vejDlvWMFnAzczev5eDQbRZ8CXbuk5lMbwJxOIC
 3Uhql058QDahyEpQx0SSkCbGq5r2zWS9e2zKjpP298PNMbAcrF/kwx8U3oOmdqLsT5GqnQ9UgvS
 T6MiogqrKm60VS4e4mmf3R5hpjAKgSM6TvlnRr8opVxgaj2UxJd5RV6frtPxsyG9NXcrEzV8lV6
 QCnIZQiupjeUAzt06ryFxMDHP5WjFyKuOnsOCf0slgjOkXRGbTLVRTX6jUpdzdisGi9RgbfXD15
 ACscW5KwzHfHGSok3gTzCmhlZ5IqE05qP9667K/9wrK0CQcDCgDjncct2F2eTNAM7pPDFSbayvG
 C4q5QNVhtnAZBXlUG0WgC0upbwYQaugcXcAJHuQHFh8tE9Sq9xGLOt4+/4fU+xZ+nnEqWdw87gZ
 0DxcOYCVjj9tPaH7gCgfpGUFE5qsmXqvfFTrvr2IGaErnWtQPOVeD4Zinv3Q9swoVrN2BsgflWT
 P3HmTQ15LOvIvOzJvfkDJA7+HYUJNkeZF9WavYBl8JsILVwDGZxLQgLOBsqiqp4QtDdQ+WD8Ac1
 pAX4bGN9fD8NH7wTlyqpm4USbK4wDu2xSmm96LCpve57YTNW81iqwiGAbcoVzQxifBy91wOgZhC
 dsYq/nkgqWXhAtFTT6dMUpNbgp0XAtIelXEnsi9mLBaZnpHOq0SlvbRdlisZt72ZGRGJtb1591n
 DVBD7OWeMUSPOsKw==
X-Received: by 2002:adf:e012:0:10b0:492:7efe:3fc4 with SMTP id
 ffacd0b85a97d-4d1e974d949mr16580328f8f.21.1796660474920; 
 Mon, 07 Dec 2026 08:21:14 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d17435d9e6sm23969973f8f.48.2026.12.07.08.21.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 08:21:14 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 7 Dec 2026 16:21:12 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I0fb10c5c922a437b0a7f06c99e2f692a8b3f86ae
X-Gerrit-Change-Number: 2383
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2383?usp=email>
X-Gerrit-Commit: 7c02e362deea801a43b2e3cfd3851a7565c72fa4
X-Gerrit-Comment-Date: Mon, 7 Dec 2026 16:21:12 +0000
In-Reply-To: <gerrit.1796074236000.I0fb10c5c922a437b0a7f06c99e2f692a8b3f86ae@gerrit.openvpn.net>
References: <gerrit.1796074236000.I0fb10c5c922a437b0a7f06c99e2f692a8b3f86ae@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MDc0MjM2MDAwLkkwZmIxMGM1YzkyMmE0MzdiMGE3ZjA2Yzk5ZTJmNjkyYThiM2Y4NmFlQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <cbc08e5dbfed87509ffc5a956355c25cb1a981c2-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 2.0 (++)
X-Headers-End: 1xabSr-000000005Rp-3A2i
Subject: [Openvpn-devel] [S] Change in openvpn[master]: domain_helper: add
 doxygen comments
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
 openvpn-devel@lists.sourceforge.net, heiko@ist.eigentlich.net
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============7275069776363122978=="
X-Spam-Status: No, score=-1.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7275069776363122978==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="XkzsfHU6ZL0="; charset=UTF-8

--XkzsfHU6ZL0=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Heiko Hund=2E

R=C4=83z=
van Cojocaru has posted comments on this change by Heiko Hund=2E ( https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2383?usp=3Demail )

Change subject: doma=
in_helper: add doxygen comments
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E


Patch Set 1: Code-Review+2


-- 
To view, visit https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/2383?usp=3Demail
To unsubscribe, or fo=
r help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?=
usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: openvpn
Gerrit-Bra=
nch: master
Gerrit-Change-Id: I0fb10c5c922a437b0a7f06c99e2f692a8b3f86ae
Ger=
rit-Change-Number: 2383
Gerrit-PatchSet: 1
Gerrit-Owner: Heiko Hund <heiko@=
ist=2Eeigentlich=2Enet>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=
=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerri=
t-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attent=
ion: Heiko Hund <heiko@ist=2Eeigentlich=2Enet>
Gerrit-Attention: Arne Schwa=
be <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Mon, 07 Dec 2026 16:21=
:12 +0000
Gerrit-HasComments: No
Gerrit-Has-Labels: Yes

--XkzsfHU6ZL0=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Heiko Hund=2E </p>
<p>R=C4=83zvan Cojoc=
aru has posted comments on this change by Heiko Hund=2E</p><p>Patch set 1:<=
span style=3D"border-radius: 3px; display: inline-block; margin: 0 2px; pad=
ding: 4px;background-color: #d4ffd4;">Code-Review +2</span></p><p><a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2383?usp=3Demail">View Chang=
e</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p>To view, visit=
 <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2383?usp=3Demail">ch=
ange 2383</a>=2E To unsubscribe, or for help writing mail filters, visit <a=
 href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=
=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div it=
emscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><li=
nk itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2383=
?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div=
>

<div style=3D"display:none"> Gerrit-MessageType: comment </div>
<div sty=
le=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:n=
one"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Chan=
ge-Id: I0fb10c5c922a437b0a7f06c99e2f692a8b3f86ae </div>
<div style=3D"displ=
ay:none"> Gerrit-Change-Number: 2383 </div>
<div style=3D"display:none"> Ge=
rrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: Heiko Hu=
nd &lt;heiko@ist=2Eeigentlich=2Enet&gt; </div>
<div style=3D"display:none">=
 Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<d=
iv style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvan=
c@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-=
devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"=
display:none"> Gerrit-Attention: Heiko Hund &lt;heiko@ist=2Eeigentlich=2Ene=
t&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &l=
t;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit=
-Comment-Date: Mon, 07 Dec 2026 16:21:12 +0000 </div>
<div style=3D"display=
:none"> Gerrit-HasComments: No </div>
<div style=3D"display:none"> Gerrit-H=
as-Labels: Yes </div>

</body></html>
--XkzsfHU6ZL0=--


--===============7275069776363122978==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7275069776363122978==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7275069776363122978==--

