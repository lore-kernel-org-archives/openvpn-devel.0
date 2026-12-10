Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CEEF606A31A
	for <openvpn-devel@archiver.kernel.org>; Thu, 10 Dec 2026 11:10:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=CpivSJG9;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=kgjPJ6FV;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=gSDPfNuN;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=GIH7tfsX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hCC20QbHoMA8JX5nQ91kONRaugF7D+GVH5koXBTW3Yo=; b=CpivSJG9h8s3FdbK+RR+qApcaF
	fvICm7hFUuH6BbUuEHT9qpbU8KQMrNsS2IT1Qjkhqm9fFmUrAbOMVcn8k1xm5W6jOPpZOCxhoI1pZ
	IUVzcBw089+tocEsSkkCzD/Zg246C8EWm1DubvRWSUIYPOOSjKemUk6ZsnFmo56g7KXI=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xbc2J-000000004OK-2FJg;
	Thu, 10 Dec 2026 11:10:07 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xbc2H-000000004O8-2cDN
 for openvpn-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 11:10:05 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=MxP8yY+G8NtTp0FAms5GbhUQAJiRqL9G6BYWDP3/QDA=; b=kgjPJ6FVNmTAxUI2GRPFJ6i3dH
 hpOMv8lMc+PboxyjQfwE7RAw3aK9GDRaRHWTok3MBYjwWPnyBhKnXUJZ6q/zLhYovaWiaXiDLjmQj
 qarwTqOyT5hg0k0iiypLFnMVjhdVIL1gKvE/2JpMYqAsLwWlBxO2yA5SZ7RcCc9VkJJU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=MxP8yY+G8NtTp0FAms5GbhUQAJiRqL9G6BYWDP3/QDA=; b=gSDPfNuNCA5Q5EnwryCsmrB01+
 U6sXufw06lVW+pzF3vkobsmjhF8iQ4sQ9RXVhdIzys4hqbHD6uTjmYlTH9w3RcHp5vKzUQ4Tutyfh
 ygXZn1En9cHOFBCIxCbNSsFdyD/NrHYyLWrEDRW++k0L3P9YHoNpv63f99xu0xMzKjeo=;
Received: from mail-wr1-f41.google.com ([209.85.221.41])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xbc2E-000000004So-1oj0 for openvpn-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 11:10:05 +0000
Received: by mail-wr1-f41.google.com with SMTP id
 ffacd0b85a97d-4aa5833c263so391472f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 10 Dec 2026 03:10:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796900996; x=1797505796; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=MxP8yY+G8NtTp0FAms5GbhUQAJiRqL9G6BYWDP3/QDA=;
 b=GIH7tfsXX36IkjwxiIK84rqdvAka5LBmqaI3pLw7MVNQrLF1heNujLGZZ66YQnm1i3
 uJqRCo88eCS65gDueak7gavk4QbJBJc5vdIfB8hpV2nkAoVjekXXvnJvFff7vwbhM/0D
 rIHwbPMSsvAHUAfAV5k+xNsljxF/QuvKuC7PkjQZFZjogavQrLTW93yNR6IMZkxssEQs
 /7BfRtpHT9/MN2rzecxmBggBKlNBVa3YYfxm2IxVkzxQ+n4dnJlP3hBL4dw1xfsBg6os
 ek2i/zEE5HvuycFKzoROpC2cC+zh7gEFJm2+Y6gpCLUKnpjB7U9wcY/f84U2Zaq20zoc
 2ZqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796900996; x=1797505796;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=MxP8yY+G8NtTp0FAms5GbhUQAJiRqL9G6BYWDP3/QDA=;
 b=M9jEZn76b+YHSJ84078gNECbhlCFjRA3QspZuLoc34ma78dCC82NTwhYpHyYlq7KpT
 IWqK/vF5Jo56L0B4dXAsWrIbB5IcOHf5V4aEyLmAg+mZdo/FVcgnZOgLBkWj6W9T4Wzx
 /FCBXvhEcxKmeDf5CK0MGTTxzyCNoUH5UFLfB9ZDGKazONwzb8L6vnlmVL39/tL7jpGu
 pyPvJeHQr34KvymcrhsHnCLtojbC2csdyrCy6Uo90syjKi6OxDXY0/Ea3OhcxKag1Pe4
 y/6iFFuNQX6FuuGRRYjNhqFrJVMjbhAohaqwD/E55ZuXkYicfaqnqx0jToUwkzONPbVd
 fZBQ==
X-Forwarded-Encrypted: i=1;
 AL+hErF1R5W5TTNXnmf8NSHT/ZlnOSkHM2tHjlYaSO5HrennabaQB8PgTNU3vsc0hr7uiE3t2otkWWMaaqwr4rb/@lists.sourceforge.net
X-Gm-Message-State: AB4q+uHCng35W9DPWLIUfkbV81Kqb+7i+lTU/pVPuvkgg34/CcLVstJe
 Cqd3F/p7xXfeED9NAogxnpKaNS+/dhJJ7zBtP8426h3YKgbadtXZVwiI3VeWH5m7HWKqyG+XPV1
 XUEnWqXf2B/JLEAc0u8vAlZqNm/paqNxqxJfQLWyFpzAKR/28KeQ+TkZeHFuG4x1GvmKE
X-Gm-Gg: AZFdTZdMF/4wA61dQ6yLhloOmFO0owqboLV11oGtFqGU07n20SGYqT+0SNNupERRGVy
 Rgi53b1YXI9UqErqLD7+bnf037XFuE7OhkX2zH+3/FxXMW9l/tZKRdUkMKLggvob5c3B1AQ69B7
 HqAIPHUabq56AiC1PLeoy5Rck1YXT9qAw/d/heICSjPaNd/xhFTYqhw82Qgqdx9YJZHPpRK+90I
 /ifExYmtpRdPPa1xWJEg7kTetxNnuJ8/dSLVgfa05Sca19N6ett4ob0CCP6jBjYoWUjBGfIzD8P
 g3byvMgsl5MDDMmbs8gDVyOm0fw+exUzmQoXJfb4V6gZJ5kPxN9nlhGNKliHXznbMNnyAkhfGER
 yU8uoWx6uTSrJCPlZ1HWLgZ3mxngpidWp+kfBI1V3aA7zvRHuRy29j6hVo1cBHZfI3hTH3dmDgX
 e8xPFA9fMSO4dDjs+BwuUCSJzsmRBChqKJlsbCKIhW21XuEMZJVZOWkiGb5jVQ6xCRExQrqNvXk
 uJgy/w7sftExGk9UFwFboBI8+O2OYH0kLasyzXrWAjjXct6vKbgEbmIwVB+Uz3T/ExyDjlHfruH
 o0BdS9dyF+8qB4TDUSEUor+08FXizjnosHixQOxOc8+NWaBfmF6bnvOd5VXY4658GBPXurYFIkq
 8mW9mLCB9i9AFYBUiCYCnwSIu3r4yjdkjOjh4L/5bMyS0ah8bfoDTMx5Fl2cJ78sUfv1Ah9kfBj
 rMMyHixhGGWUJ+aI8=
X-Received: by 2002:a5d:4691:0:b0:4ad:d65:aaf9 with SMTP id
 ffacd0b85a97d-4e04afd7e0amr6863344f8f.56.1796900995442; 
 Thu, 10 Dec 2026 03:09:55 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e02a338d12sm12397290f8f.56.2026.12.10.03.09.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 03:09:55 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 10 Dec 2026 11:09:53 +0000
To: Aravind O R <aravindor@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: I5c2b3d0ff3b9a8bbbfe605b2805b9af178c84d9a
X-Gerrit-Change-Number: 2410
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2410?usp=email>
X-Gerrit-Commit: 5e09c18a613d8c2e09f44cb7a879651802687460
X-Gerrit-Comment-Date: Thu, 10 Dec 2026 11:09:53 +0000
In-Reply-To: <gerrit.1796571151000.I5c2b3d0ff3b9a8bbbfe605b2805b9af178c84d9a@gerrit.openvpn.net>
References: <gerrit.1796571151000.I5c2b3d0ff3b9a8bbbfe605b2805b9af178c84d9a@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2NTcxMTUxMDAwLkk1YzJiM2QwZmYzYjlhOGJiYmZlNjA1YjI4MDViOWFmMTc4Yzg0ZDlhQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <63aa8ff6ebbbf5f82ad70413092132b52cd96af5-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xbc2E-000000004So-1oj0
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
Content-Type: multipart/mixed; boundary="===============1302597834486145537=="
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1302597834486145537==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="dS6B9IcwwC0="; charset=UTF-8

--dS6B9IcwwC0=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Frank Lichtenheld has posted comments on this change by Aravind O R=2E ( ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2410?usp=3Demail )

Change subject=
: configure: compile the hardening flag test with -c first
=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 3:

(1 comment)

=
Patchset:

PS3: 
Yes, I would welcome a similar change for CMake=2E While t=
he unix builds are "unsupported" for general use, they are very much used b=
y developers and it would be helpful to be able to reproduce those builds t=
here=2E So I would be happy to test and review such a change=2E



-- 
To v=
iew, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2410?usp=3Demail
To u=
nsubscribe, or for help writing mail filters, visit https://gerrit=2Eopenvp=
n=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: o=
penvpn
Gerrit-Branch: master
Gerrit-Change-Id: I5c2b3d0ff3b9a8bbbfe605b2805=
b9af178c84d9a
Gerrit-Change-Number: 2410
Gerrit-PatchSet: 3
Gerrit-Owner: A=
ravind O R <aravindor@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-open=
vpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <frank@lichtenheld=2E=
com>
Gerrit-Reviewer: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-Reviewe=
r: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: openvpn-de=
vel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Comment-Date: Thu, 10 =
Dec 2026 11:09:53 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: No

--dS6B9IcwwC0=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Frank Lichtenheld=
 has posted comments on this change by Aravind O R=2E</p><p><a href=3D"http=
s://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2410?usp=3Demail">View Change</a></p=
><p>1 comment:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"=
margin: 0; padding: 0;"><p>Patchset:</p><ul style=3D"list-style: none; padd=
ing: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-b=
ottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2410?tab=
=3Dcomments&amp;usp=3Demail">Patch Set #3:</a> </p><p class=3D"blocks" styl=
e=3D"white-space: pre-wrap; word-wrap: break-word;">Yes, I would welcome a =
similar change for CMake=2E While the unix builds are &quot;unsupported&quo=
t; for general use, they are very much used by developers and it would be h=
elpful to be able to reproduce those builds there=2E So I would be happy to=
 test and review such a change=2E</p></li></ul></li></ul><p>To view, visit =
<a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2410?usp=3Demail">cha=
nge 2410</a>=2E To unsubscribe, or for help writing mail filters, visit <a =
href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=
=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div it=
emscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><li=
nk itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2410=
?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div=
>

<div style=3D"display:none"> Gerrit-MessageType: comment </div>
<div sty=
le=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:n=
one"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Chan=
ge-Id: I5c2b3d0ff3b9a8bbbfe605b2805b9af178c84d9a </div>
<div style=3D"displ=
ay:none"> Gerrit-Change-Number: 2410 </div>
<div style=3D"display:none"> Ge=
rrit-PatchSet: 3 </div>
<div style=3D"display:none"> Gerrit-Owner: Aravind =
O R &lt;aravindor@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerri=
t-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div sty=
le=3D"display:none"> Gerrit-Reviewer: Frank Lichtenheld &lt;frank@lichtenhe=
ld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Gert Doer=
ing &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Ger=
rit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<di=
v style=3D"display:none"> Gerrit-Reviewer: openvpn-devel &lt;openvpn-devel@=
lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Co=
mment-Date: Thu, 10 Dec 2026 11:09:53 +0000 </div>
<div style=3D"display:no=
ne"> Gerrit-HasComments: Yes </div>
<div style=3D"display:none"> Gerrit-Has=
-Labels: No </div>

</body></html>
--dS6B9IcwwC0=--


--===============1302597834486145537==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1302597834486145537==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1302597834486145537==--

