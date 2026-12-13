Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D7FD606A31D
	for <openvpn-devel@archiver.kernel.org>; Sun, 13 Dec 2026 00:48:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=R2aeMjwl;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=IgE2OWvu;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=en6DT2UN;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Q2CtaBa8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0En+UnC8Npfu4ScP/hvR1zerb4QHWxfJ/SNDSuzO5vo=; b=R2aeMjwlkqmxrFUy1ipJ/qj3+n
	sz3gS0ytJGwB/X6BRk+dWby9AjsCCjgwplJlyafXQomo47Bwh2q/w4aiOdhZao7I/TD9XNLOCpY4v
	WughETcl6LBIyek3nftBKQ6voUNk4AIfA+M8xYTY6ciVoWhMqhTNpQ5RxqZNPxn+l9Sc=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xcXkt-000000006CF-36d0;
	Sun, 13 Dec 2026 00:47:59 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xcXks-000000006C8-2FuG
 for openvpn-devel@lists.sourceforge.net;
 Sun, 13 Dec 2026 00:47:58 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=8lnBjbVEwYS2Tu+5AvBv1tIO0BQeeIiT6+JNzhzKDlg=; b=IgE2OWvu1ePWhQBQrSiaylr9iw
 ZEFzXswq8dNuAYcFANTzQoOFK1B5aQMH+PuusYtnQCMQnEYof1kUzB4wmvztPaBP1VZQWQ67+/bqF
 sSOggxf8Iqwr1Ef8AVmkQ3PrzaqSBTicGup65sDaswHcUD0Nfqq2JxanJ3h+s1Rb2FRU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=8lnBjbVEwYS2Tu+5AvBv1tIO0BQeeIiT6+JNzhzKDlg=; b=en6DT2UNxmd2ImWxfA7yvyduX6
 UlgmrbpDaTn9WghtZSt4ndj0sVp+3dU+sC5drTSN705C8F8nLSzuH9v1xv5TiBRPJK0UvMwBvbQ5B
 BVnRUz+5iSGplx6vitjiGHsA52zLMN0nr4kEosDR8N3AGwnRLjPojDSkvmYcT0ICn9aU=;
Received: from mail-wm1-f48.google.com ([209.85.128.48])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xcXkr-000000006t9-1BsO for openvpn-devel@lists.sourceforge.net;
 Sun, 13 Dec 2026 00:47:58 +0000
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4bc35989ec3so6257675e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Sat, 12 Dec 2026 16:47:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797122871; x=1797727671; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=8lnBjbVEwYS2Tu+5AvBv1tIO0BQeeIiT6+JNzhzKDlg=;
 b=Q2CtaBa8kcC0SowZo71UTTU+oPnI/MjyONN2EcNEXsniMP09W8xdqCpvuAZASChHWc
 w3RUbX5+HHeXXCfNLMgPofCjoxnkHPOINEhCJgOj3/AFPUN/SP/yeqnG9t+JjAOqagV7
 /kxKQP8CXo9wWEudy4PpcMsTYuCSF+GHXwZIqH//Vvu07JpID3lkLe03itjDkkWVe4EI
 3L2Hl3IKPImPqv/9Ds7gX/WpAn1SISuDjvzfu7im+mbGzvg7hUFFBDPqvqGTe66CAQfC
 Jy6mv+Fa4wuqgzKmZN9K+zZvD81eIjQIXrdxatkvTbneQWhr1SyC596m11q0zNmWVDGw
 yCmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797122871; x=1797727671;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=8lnBjbVEwYS2Tu+5AvBv1tIO0BQeeIiT6+JNzhzKDlg=;
 b=OSMRULjFqXjb+FoOu0azy8wuCBzN6bxGcNtlxaTWnQ2+jj8vGX7oya5ZSk+1byHY0i
 piBZ2TbgKcU6jwQC/kRM51obfqPc+aNIB8ruEqn+S4hvxNl3JZM96TW5Vcsfa8IQu62p
 v78rtAls7PSjrBiOW4vQQhhrlvKAjA4kdq4jzYOSvSDk921SE2yy8Ny4aReMpUEGA3+I
 7l9ffOKVzB9tjNkRIYMtOgLJsFEYfY7cTcUe1cN8rCwMvLlKuBDxOitvlC4vbJONvCLh
 48vZYTSckdNV9/+FtvP/JIGeRXn1ja3zzwzJ0mP3ncg9URg8aJxh+oc6/tpoyos8363t
 z26Q==
X-Forwarded-Encrypted: i=1;
 AL+hErHcGJxoSqhsoL6bbi871gIAbezJlzP1u4O3/BWmuTADPNSucQvSYt9lW6uE0IjZl1B6WdRJxnf/57BvPmZA@lists.sourceforge.net
X-Gm-Message-State: APuU4Z+deqFNwppT8QkoNraWuzULkpi4eQunqqy96VD+cP8Hvd9JDz/l
 +1RGUrA81xLnYr5YniKUm6l+j2cbGuoi4nxyysLErQj9ZmgpA4gaP57UqoqzQ2enp/KC3+hMiqU
 KJ2ONgoiZy1d/IluLkgdInBYgaPvbIbZwx3FDXI+5UhF2X724PnUu3dZzACL9HS2XSjBs
X-Gm-Gg: AZFdTZct6Yq4Shv4N4xPKYgXy5AHC3RRZYavt/CEGmAGLokcKda7Ms4XKapQhImTrd0
 teqDIDBdlyiVFjKog0hhB3vvahVzsj2WA8Z4nis3FD/znh0G6V44Uc5DfuckykINdRnuh+21NUS
 MhCqnXdMkcnnho9gffyG1A0inX82UBvgvvQLf2/272Dfxd3h2UOkTFkX3sRjxeatIK+pG1MJEb+
 azrCvCf4nUIxMtMMBY94jHiuatwkIQz962pSGZuDmMvGITa5MzSp0pX5CU6shj4ghgxn5J4HSZG
 0YQcoWpLgVJiCGHSEKYnc3M1EHSNUHUjL0oZ13yQN/Tx9ZszluPluy1gpFN/B49ywbrhgDMpYMQ
 FfgHUBVLp3W2sJ1oMQlL9MdAqHe5E2opPqTj7SMPzjZmrV8NfscMoO1ENVPA9NYxqKsN4RoLRgg
 2a3bmWufxD8gfPfzFOx1VMGfRFJboXKVSyzefrEA5+/x1VtdLoioRep4+21c6FVUujaUduO9ruK
 4mfrOw1eE0PT+M+mE+IURe4yCSdYeYpTc+tQmRUx5NPgIujZz8HcFkL7E3s1sCi2cB9O/QuANX3
 eJ48Ff2KfaCcxptNffgVoWGYfoYZJID/uqRCaVXS+6j/34EtyJA4SKyKODi6zlgZ0J0CbdYMt6b
 QC34+YTFSSlIc8WsLDl/dlxv94muz4smn/YFRBUI3gWFHY583yi9VkZ6A+eHBCEV/Iu11Wz9EpB
 ChqnTOMn3G0QbNjKkDMzQU1HqX+3J+kKVBJAeS
X-Received: by 2002:a05:600d:82d0:b0:4bc:1347:f92d with SMTP id
 5b1f17b1804b1-4bc34d1a350mr67013845e9.8.1797122870518; 
 Sat, 12 Dec 2026 16:47:50 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64c6d91cdsm718200f8f.23.2026.12.12.16.47.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 16:47:50 -0800 (PST)
X-Google-Original-From: "Nayf305 (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 13 Dec 2026 00:47:48 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I4571033af79092d85657b176044497245faf5e39
X-Gerrit-Change-Number: 2219
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2219?usp=email>
X-Gerrit-Commit: d159055ede16e322548e46d154523e2fc31ccf74
X-Gerrit-Comment-Date: Sun, 13 Dec 2026 00:47:48 +0000
In-Reply-To: <gerrit.1795023922000.I4571033af79092d85657b176044497245faf5e39@gerrit.openvpn.net>
References: <gerrit.1795023922000.I4571033af79092d85657b176044497245faf5e39@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk1MDIzOTIyMDAwLkk0NTcxMDMzYWY3OTA5MmQ4NTY1N2IxNzYwNDQ0OTcyNDVmYWY1ZTM5QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <4fbbf521bdd971c3ae8a031b1a346fbbbfc3e238-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xcXkr-000000006t9-1BsO
Subject: [Openvpn-devel] [S] Change in openvpn[master]: options: let the
 interactive service add routes again
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Nayf305 \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: nauefy@gmail.com, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, heiko@ist.eigentlich.net,
 gert@greenie.muc.de
Cc: "Nayf305 \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============4365129240108542077=="
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4365129240108542077==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="VuOTz5v9jSI="; charset=UTF-8

--VuOTz5v9jSI=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Nayf305 has posted comments on this change by Heiko Hund=2E ( https://gerri=
t=2Eopenvpn=2Enet/c/openvpn/+/2219?usp=3Demail )

Change subject: options: =
let the interactive service add routes again
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 2: Code-Review+1


-- 
To view, =
visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2219?usp=3Demail
To unsubs=
cribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2En=
et/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: openvp=
n
Gerrit-Branch: master
Gerrit-Change-Id: I4571033af79092d85657b17604449724=
5faf5e39
Gerrit-Change-Number: 2219
Gerrit-PatchSet: 2
Gerrit-Owner: Heiko =
Hund <heiko@ist=2Eeigentlich=2Enet>
Gerrit-Reviewer: Arne Schwabe <arne-ope=
nvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Nayf305 <nauefy@gmail=2Ecom>
Gerrit-Re=
viewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-dev=
el <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Comment-Date: Sun, 13 D=
ec 2026 00:47:48 +0000
Gerrit-HasComments: No
Gerrit-Has-Labels: Yes

--VuOTz5v9jSI=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Nayf305 has poste=
d comments on this change by Heiko Hund=2E</p><p>Patch set 2:<span style=3D=
"border-radius: 3px; display: inline-block; margin: 0 2px; padding: 4px;bac=
kground-color: #d4ffd4;">Code-Review +1</span></p><p><a href=3D"https://ger=
rit=2Eopenvpn=2Enet/c/openvpn/+/2219?usp=3Demail">View Change</a></p><ul st=
yle=3D"list-style: none; padding: 0;"></ul><p>To view, visit <a href=3D"htt=
ps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2219?usp=3Demail">change 2219</a>=
=2E To unsubscribe, or for help writing mail filters, visit <a href=3D"http=
s://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div it=
emscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itempr=
op=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D=
"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2219?usp=3Demail"/=
><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=
=3D"display:none"> Gerrit-MessageType: comment </div>
<div style=3D"display=
:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-=
Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I45710=
33af79092d85657b176044497245faf5e39 </div>
<div style=3D"display:none"> Ger=
rit-Change-Number: 2219 </div>
<div style=3D"display:none"> Gerrit-PatchSet=
: 2 </div>
<div style=3D"display:none"> Gerrit-Owner: Heiko Hund &lt;heiko@=
ist=2Eeigentlich=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Revie=
wer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"d=
isplay:none"> Gerrit-Reviewer: Nayf305 &lt;nauefy@gmail=2Ecom&gt; </div>
<d=
iv style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvan=
c@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-=
devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"=
display:none"> Gerrit-Comment-Date: Sun, 13 Dec 2026 00:47:48 +0000 </div>
=
<div style=3D"display:none"> Gerrit-HasComments: No </div>
<div style=3D"di=
splay:none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--VuOTz5v9jSI=--


--===============4365129240108542077==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4365129240108542077==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4365129240108542077==--

