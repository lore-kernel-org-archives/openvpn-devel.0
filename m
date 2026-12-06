Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62D58606A321
	for <openvpn-devel@archiver.kernel.org>; Sun,  6 Dec 2026 19:25:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Jm7vKXfP;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=ME1hDKtB;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=LVcXmySE;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=GDSngyz8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=78OzaSNg5i+RCEw2qhIZsN9syZQ2LS9JQCebvfU2L9g=; b=Jm7vKXfP8iDkDXOKKcjUrJ5EMT
	eMlDqurA8WnDrIupZCvtMwMjgd7oG45FzgRZ8+P0K2UF6aMAV72Ku6bEyA4dJ6vUWwNfp+9dC335n
	0Z6OuH8zNMI+GLXzQTKqemWKj3pyw75f054uFETJa/xCwt+v85mHm6WNO9TkJZJhCgOU=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xaHrp-000000001B2-0S1F;
	Sun, 06 Dec 2026 19:25:49 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xaHro-000000001Aq-27pe
 for openvpn-devel@lists.sourceforge.net;
 Sun, 06 Dec 2026 19:25:48 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=yQ1aPB6bGy4JFcZM4wjPMengEk+u0xM/gtUou/Cmv4A=; b=ME1hDKtBGzOd6OwI0kdANaGRol
 FRmXsWadjT3jff6gWE7HkZPpZszV4Jdp6Oqs5pHSxXNCrVJY3PqwKzGrrJcwDVQZYWd69FlKGVux5
 2up0I9mbzCT5uxIYoVP44wfn3PLqQncnO6yvaamtRS+L1j4knnZNhWRLAmjAuoHpRoeE=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=yQ1aPB6bGy4JFcZM4wjPMengEk+u0xM/gtUou/Cmv4A=; b=LVcXmySEtBLfwp9RpXiNaez0Y8
 I56iN93/QrH/J/C3Uz5KYiFhbjv+lZOW2QdnoNMWcjKAFhVQ3Sx4nCdaaCMJRhK24z4w5iT0QRpkV
 mFc9mOAzj9SlCshRq8omN8280bRpXoKSwVv6geY/5OZ+fMfjhe57VNY0f7jjVT9iWKYo=;
Received: from mail-wr1-f47.google.com ([209.85.221.47])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xaHrn-000000002yS-3Qj3 for openvpn-devel@lists.sourceforge.net;
 Sun, 06 Dec 2026 19:25:48 +0000
Received: by mail-wr1-f47.google.com with SMTP id
 ffacd0b85a97d-48dee593f18so2823310f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 06 Dec 2026 11:25:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796585141; x=1797189941; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=yQ1aPB6bGy4JFcZM4wjPMengEk+u0xM/gtUou/Cmv4A=;
 b=GDSngyz8Swaf1CY+95gIJOA8JGIA/F59ErUSYkLqCbcTYylueWHJqs2UxhoXNvSE84
 h3J0uxTH+V/ZY8nVqzY5jDvPst5iW3byVLyrgH6VC96HATosI0sTOG3zi0DfxJkpew5G
 ae3MEPIW9P3idyk/yOFJcek01b5Zv5R5hMjJIifikfD2UxmN0jgze+DY6wTAX1+EmT9I
 T3ppZFUOO+RjTKaW5PtwEgwQUKstQn4r4GuYkcVL0PO5UZZszVlttjX/O633y5UEPYj8
 bQReW7eLb0myjySovPexwQtUsT1iPxPbJmnJRb9N2QHGgKSpeNWy5uppBnbREESJn2LJ
 wAHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796585141; x=1797189941;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=yQ1aPB6bGy4JFcZM4wjPMengEk+u0xM/gtUou/Cmv4A=;
 b=Hl7HMXM5MkI2EbmFJehFW175LhlBX6mXyQNGGkQLuQaoBn8L+Jqp1iXXvAo6j3BOLF
 L6GACoR3H8lE4SqfndL6XXtTXSc88XBnDNj9iYrIqSaQrErSLjWaSNV/Wju03NlADaOs
 2DRKC50nsSz4slBI64HJb4puXM5DLenFUOcok4psFpxe7nhfwOZQrLinqoeBNu+PHBUE
 UD0uwAxz40QlhKasfobvzGtU9Lfgl8DTORo/lwGzdmRlkQ+dJt9XZQikK1nfXfJz2oTk
 LLZtM7MFmLtBkH+8qfVBweaJUIidKMVR66Nyro5nZgOhP4TJVXdCCVNewG6sCJ+x5Efg
 75Qw==
X-Forwarded-Encrypted: i=1;
 AL+hErGuWkv5M0D4cgvB9/p+dAtvulKbRjySSuKe8WHR++wxC7hrLau4mE6wiLqPNfJ1Jt9XId30hDfQFltRfP2z@lists.sourceforge.net
X-Gm-Message-State: AB4q+uGsDP8yh8ETnaqh+qIVWMeBMqwG7pW67IRCLzxTa8afJW9yAxQk
 NWjBKhOWsB4VhOPLWekE6JM/7SkrtoGZ+Wd3vvHvaNaQaQ+unkVHedZvd9NqWpDl/ProDXiuAqo
 dD9u2WpWLWcP3xlcSxDWokkvhoi831vm7wu/MCf1wjt284u1Wl73ahSWurPXKSgN0irW7
X-Gm-Gg: AZFdTZfWP36aeJ7bkmK62l4i766vvYSmhYIdthjpJjtbGzht4N5llQP4LiStaeJCfuK
 jxrkNOV3CIBNghZfiDntGs8x7rKXSnb+jYpLrQG4ojbNAldb7G+NtlVC+yovSCH2O93IFkbuWrM
 ZXm1U8mtvfsQmo3H+QNHhwVtiPNrvZsnuY2azv7/wzMNEsO0Hmu9ySocIce5tdZGykelkasYnod
 bVrpxUeoAG/DQolF468N8wzyWSOBNVxn7TTMWRq5JFiGp2mxTIi1wjkOJkoyCSFkeQOp563SZZS
 fhV9adrXmvqSMEr6mc1iikyxg8/SOm31U+rCfKvEss9BooD3AlZ2rzL443AuC10NxVkDXcO6NvY
 E17anys8BSftO8VE5knJ+vJFPbXeEvLK1noOqD5Nxbc6k3nCwQRfh74z4jTyh4PrxG4VnnIjLVE
 7wdycZaZa2e+qJMcn8rPSmppfMCwEE2ZbjGDzkfrEEnTpG8mVYa45ZisjrycPAo2OpTdTQEXc7p
 /bG14wfylty6t/qhNkvLwdC9gOUbV3lptMWHbtHxUcvHL+Lifnood3qxS9Ez5E7N61DpGMpCfKm
 SfJKHS/ZRxLShZFm3n4tek5f475LUv6EWJ6+c55gAWRy4vW6L4d+JRlEME4XFgg2eyaf/OouXjG
 +PIgrP+4rSZpwbNe85+duqA0d18AimSc9IT6okGNbh220VBiE+SjpeGELkcaLlCNXnQhCptwXHB
 mRGiF+mxjvW+0Sww==
X-Received: by 2002:a05:6000:27c1:b0:49d:7da6:7d4a with SMTP id
 ffacd0b85a97d-4d1ead4f51dmr12127545f8f.34.1796585141182; 
 Sun, 06 Dec 2026 11:25:41 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d168a63852sm18596462f8f.0.2026.12.06.11.25.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 11:25:40 -0800 (PST)
X-Google-Original-From: "Antonio Quartulli (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 6 Dec 2026 19:25:39 +0000
To: Marco Baffo <marco@mandelbit.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: Ib20f4965f25472f47b98981d54eaf4e2269d7408
X-Gerrit-Change-Number: 2360
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2360?usp=email>
X-Gerrit-Commit: d126bf6523147d534a5f6f4c31ff989476cd733b
X-Gerrit-Comment-Date: Sun, 6 Dec 2026 19:25:39 +0000
In-Reply-To: <gerrit.1795779011000.Ib20f4965f25472f47b98981d54eaf4e2269d7408@gerrit.openvpn.net>
References: <gerrit.1795779011000.Ib20f4965f25472f47b98981d54eaf4e2269d7408@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk1Nzc5MDExMDAwLkliMjBmNDk2NWYyNTQ3MmY0N2I5ODk4MWQ1NGVhZjRlMjI2OWQ3NDA4QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <ea8e671d1bf36bf881d78c468860418c60abd74e-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xaHrn-000000002yS-3Qj3
Subject: [Openvpn-devel] [M] Change in openvpn[master]: options: preserve
 local DNS across PUSH_UPDATE
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Antonio Quartulli \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: antonio@mandelbit.com, arne-openvpn@rfc2549.org, marco@mandelbit.com,
 razvanc@mailbox.org, openvpn-devel@lists.sourceforge.net,
 heiko@ist.eigentlich.net
Cc: "Antonio Quartulli \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============6311120241250810653=="
X-Spam-Status: No, score=-2.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6311120241250810653==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="CPcsOmp6DEA="; charset=UTF-8

--CPcsOmp6DEA=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Marco Baffo=2E

Antonio=
 Quartulli has posted comments on this change by Marco Baffo=2E ( https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/2360?usp=3Demail )

Change subject: optio=
ns: preserve local DNS across PUSH_UPDATE
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 3: -Code-Review


-- 
To view, visi=
t https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2360?usp=3Demail
To unsubscrib=
e, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/s=
ettings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: openvpn
Ge=
rrit-Branch: master
Gerrit-Change-Id: Ib20f4965f25472f47b98981d54eaf4e2269d=
7408
Gerrit-Change-Number: 2360
Gerrit-PatchSet: 3
Gerrit-Owner: Marco Baff=
o <marco@mandelbit=2Ecom>
Gerrit-Reviewer: Antonio Quartulli <antonio@mande=
lbit=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerr=
it-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: Heiko =
Hund <heiko@ist=2Eeigentlich=2Enet>
Gerrit-CC: openvpn-devel <openvpn-devel=
@lists=2Esourceforge=2Enet>
Gerrit-Attention: Marco Baffo <marco@mandelbit=
=2Ecom>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-=
Comment-Date: Sun, 06 Dec 2026 19:25:39 +0000
Gerrit-HasComments: No
Gerrit=
-Has-Labels: Yes

--CPcsOmp6DEA=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Marco Baffo=2E </p>
<p>Antonio Quartull=
i has posted comments on this change by Marco Baffo=2E</p><p>Patch set 3:<s=
pan style=3D"border-radius: 3px; display: inline-block; margin: 0 2px; padd=
ing: 4px;background-color: #ddd;">-Code-Review</span></p><p><a href=3D"http=
s://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2360?usp=3Demail">View Change</a></p=
><ul style=3D"list-style: none; padding: 0;"></ul><p>To view, visit <a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2360?usp=3Demail">change 236=
0</a>=2E To unsubscribe, or for help writing mail filters, visit <a href=3D=
"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><d=
iv itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope i=
temprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itempr=
op=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2360?usp=3Dem=
ail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div s=
tyle=3D"display:none"> Gerrit-MessageType: comment </div>
<div style=3D"dis=
play:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Ger=
rit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: Ib=
20f4965f25472f47b98981d54eaf4e2269d7408 </div>
<div style=3D"display:none">=
 Gerrit-Change-Number: 2360 </div>
<div style=3D"display:none"> Gerrit-Patc=
hSet: 3 </div>
<div style=3D"display:none"> Gerrit-Owner: Marco Baffo &lt;m=
arco@mandelbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewe=
r: Antonio Quartulli &lt;antonio@mandelbit=2Ecom&gt; </div>
<div style=3D"d=
isplay:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&=
gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojoca=
ru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit=
-CC: Heiko Hund &lt;heiko@ist=2Eeigentlich=2Enet&gt; </div>
<div style=3D"d=
isplay:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforg=
e=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Marco Baf=
fo &lt;marco@mandelbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit=
-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div sty=
le=3D"display:none"> Gerrit-Comment-Date: Sun, 06 Dec 2026 19:25:39 +0000 <=
/div>
<div style=3D"display:none"> Gerrit-HasComments: No </div>
<div style=
=3D"display:none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--CPcsOmp6DEA=--


--===============6311120241250810653==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6311120241250810653==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6311120241250810653==--

