Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F3D3606A31F
	for <openvpn-devel@archiver.kernel.org>; Fri,  1 Jan 2027 17:14:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=eDx7+OQW;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=NVC1Cosg;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=cPc+vCWk;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=SlO5kVd6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ke+aORNcKR1Z4gKsWmCy4UV+3wxXpgtGztLEyreRdHs=; b=eDx7+OQWtpup2A3kX7Sx0gRnm4
	WGDkmzQMR2PGE+U1LamQt45xMHY+BRnXRsmgaIIJ1gdnwVfQ01O/5CHhye8kcH5JZ2VDrBZYbWyng
	+oPydolswd2ZFYSgtd74vI7vlOuvm3D6mIuVGbd/c2HkM1g4F5D11mj7tH3gzhof+pCg=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xjgCT-000000004kj-2WhA;
	Fri, 01 Jan 2027 17:13:57 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xjgCE-000000004je-1ExU
 for openvpn-devel@lists.sourceforge.net;
 Fri, 01 Jan 2027 17:13:42 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=L2Sfuz3831bYt4SbKUC/i7Uqz/GpK5cRsmEj3uQzUD8=; b=NVC1Cosgfm0bsWaAYQShrFilaN
 cLAqPDT1OVYQKI+d1LIaKDDGH2G/taFH8WQ4fS2p92OHCs5pRbG9yG92hUaPnHr34wh8Btniu9cnG
 h6MPwzBIlLnEpCJEu1Hsoo78rrpMQCqo/55Bc12MMy1M2QKdW+5z62iL6ctdxt28Fogk=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=L2Sfuz3831bYt4SbKUC/i7Uqz/GpK5cRsmEj3uQzUD8=; b=cPc+vCWkS6ej+CwWut9FxjtLz5
 cs4UFkZqqtEU2c9o/NG6maSbm/ggj5ioW+2CRgdPwvuw0meo4bxJi6xBXXqx1O8oerq/KKIU7ps3y
 6EVyimle90n6gAILrded2zr98Tj7spVOYmXH7Sr2LGzVVP0+zyc7ZgY7Xy1TLxARecAg=;
Received: from mail-wm1-f54.google.com ([209.85.128.54])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xjgCD-000000006sO-2IBL for openvpn-devel@lists.sourceforge.net;
 Fri, 01 Jan 2027 17:13:42 +0000
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4bdb24bdafbso62533795e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 01 Jan 2027 09:13:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798823615; x=1799428415; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=L2Sfuz3831bYt4SbKUC/i7Uqz/GpK5cRsmEj3uQzUD8=;
 b=SlO5kVd6pkTiYEDAERLCRYbNUZnHqUZHU/RESJOHm7STWH5Xb4Q3/xBCSnrJGrUD3w
 DepqF5ryH+z6iyzA1F8D3I9B05tL2jfHmfB9wYrom1TQgVjFbAYOS9mWZEodFaRG9OlD
 37RNwMft4AiRuZV1owzw3ow8FpncHwnonBrBILMbSygKwisWQ+/YSnjMHsXnrRiiTNE/
 yLosNsJ/BuKhehqGgLB1dk85tEkT152grlI84Z1vdGT3inHXqFTVS2Fs+9YuYhiwTCU9
 wjuQ36PnuGNgRJxSALv0FyU00+43IvTUgxZipBPO53XBWDpnXwdkL0DXVQUn/qKN8D8T
 ij3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798823615; x=1799428415;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=L2Sfuz3831bYt4SbKUC/i7Uqz/GpK5cRsmEj3uQzUD8=;
 b=NfqlJYN3D6IQzNNP5XK/PJ6bJdJ2czf6qh53GF5ex8wURUBZ0wqrM26FU/YMiekp2Z
 /7NbIkAtQA1MMYU5sW/E4tonFiMnXN31+uyccoKFOL8YhxKo+81NkVZyy950qicnrJ6O
 5U7a0pLZ+a0BAb4Pmt77vFVbHkJs3U/CDyBo773bkjr/6rc7XQX/VOrR2+EFMYh87QVX
 3lCJ41wJTjf9r2RiOibEXrpb1UBu8KGp625DpHsM2jRB6rbCrVJu/n7/5zcMFt531eCM
 B5InsBTGWx67z1ga8aSgd/i/F8Wk+ct9XSCCtkb0vSqbtpk16iHULCKQ/E9ChayJV8GJ
 5BWQ==
X-Forwarded-Encrypted: i=1;
 AL+hErE3KQwxyGlBJ5/c4QTSkpSQ2JBFx2D/7P0GTYvdbKmLMmWGsS95vxlTXEu3nFtCdy0ZkyRKTwleQuoAJlsW@lists.sourceforge.net
X-Gm-Message-State: AB4q+uGMC5+I2UZ27k1PZMcfbB2tx8eddUupLZocg+hRmr4a+3mxpcSN
 8Gsg+h+2f7QJIThYBKQGmOs3qVH4WKzTrm9zbWFINzypZKOUZ99oW16kOKv/ZHaN+7FDjlywh3y
 sayjsubchq7k+173ILhgpaJ3zt15RsNiQ7sgel5chtNNhFFZLoDvSn3jIslpvQkq8tp+M0o2rUB
 EA/YlPrQ==
X-Gm-Gg: AZFdTZdJCVMNkKZWwznBu+YMXV8JXjgKtbyzqpXpzu6w0/8eiPHu9W9yH1muly30gOq
 LScueWQd94P4SQt9BGwP0DEe0QCcUu1LgqHa4jMPqF6i8bralOpi93f+67T3u451rFG8migPZB1
 X0txxdYHED+1Xyq+qOxde6LwlSZrvGHyHLMPdy46htaSWW+vuqYscDiIgBveSsQ/cK1NTQwOMpJ
 yM8LgCpcyOnF5XH7H07KozteRRFYOgAEAOa5GrSZtF64GmBpo/p/um7hLbCRdc25NL/3vUZvkdU
 bT0gpmqU8GfUJPnZCNQ6dPNvg8iPLjWBfjcIDkd0RFIcuPz9/1l5eliFYBpBA/LHo+msBvdQ7Dq
 0lUHLK7Cd2dy1iDUuVI1jZwzDttJY34AsSCfwNbqpXeth1WYw7dQ4C44oRUzJaPvFX5UQyfPVku
 /ybFqzNFF5us0dLDUG4PST1dCsFTUyzn/tdsf7Ay2hs85ECWk1QJseuoCBVJAwuLqO3VEvT3n1b
 l3Yhs1Q9NjkhW5/K2qI1O2UDvIKh6dOPvQMW9LT40C0hnOpJUghV4yvucnlWvcpKyBWbgBlFTBD
 h1nFW6ISNeGQCxl3ogtupW3xi9ZHMkkvA66iv1nktz8+qiO9BbqwKER1bRk3DfJIq+xMSsKz1Fq
 Sk/GKTAhk7tXx5OO0uKlSE+lOSRRCEMjxnk/PaF2ioobHMzNDzl45YtcdeyFCtZH6iuwbcV5pd7
 KQrt4BccnteT9on7JxgZQXFB4ef5TNrdcBcKIs
X-Received: by 2002:a05:600c:a00e:b0:4bd:98d7:bc3e with SMTP id
 5b1f17b1804b1-4bdcf8b222bmr541143275e9.24.1798823614718; 
 Fri, 01 Jan 2027 09:13:34 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f14e68a5c3sm52439266f8f.3.2027.01.01.09.13.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 09:13:34 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 1 Jan 2027 17:13:33 +0000
To: Hansaem Wi <hansaemw@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I4838639ab7883bb4f0abe2d409194e109185380f
X-Gerrit-Change-Number: 2520
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2520?usp=email>
X-Gerrit-Commit: c9be24f1b600851f6a2f39ed49086de235716b6e
X-Gerrit-Comment-Date: Fri, 1 Jan 2027 17:13:33 +0000
In-Reply-To: <gerrit.1798760624000.I4838639ab7883bb4f0abe2d409194e109185380f@gerrit.openvpn.net>
References: <gerrit.1798760624000.I4838639ab7883bb4f0abe2d409194e109185380f@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4NzYwNjI0MDAwLkk0ODM4NjM5YWI3ODgzYmI0ZjBhYmUyZDQwOTE5NGUxMDkxODUzODBmQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <11119e0455f38c89b10ae5575c2ae8ffd6da24ad-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xjgCD-000000006sO-2IBL
Subject: [Openvpn-devel] [S] Change in openvpn[master]: Replace the
 remaining strcpy calls with strlcpy
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Gert Doering \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, hansaemw@gmail.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============4028547482321028357=="
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4028547482321028357==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="dqpbV5VCICI="; charset=UTF-8

--dqpbV5VCICI=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Hansaem Wi=2E

Gert Doe=
ring has posted comments on this change by Hansaem Wi=2E ( https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2520?usp=3Demail )

Change subject: Replace th=
e remaining strcpy calls with strlcpy
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1: Code-Review-1

(1 comment)

Patchse=
t:

PS1: 
This does not improve the readability of the code, nor the correc=
tness, it's just "more tokes for the human reader to understand"=2E

A stat=
ic-string-to-static-buffer-strcpy()-overflow is actually something compiler=
s find and -Werror compiles will break on, so we're not gaining something h=
ere=2E



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/252=
0?usp=3Demail
To unsubscribe, or for help writing mail filters, visit https=
://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment=

Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I4838639ab=
7883bb4f0abe2d409194e109185380f
Gerrit-Change-Number: 2520
Gerrit-PatchSet:=
 1
Gerrit-Owner: Hansaem Wi <hansaemw@gmail=2Ecom>
Gerrit-Reviewer: Arne Sc=
hwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering <gert@gree=
nie=2Emuc=2Ede>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=
=2Enet>
Gerrit-Attention: Hansaem Wi <hansaemw@gmail=2Ecom>
Gerrit-Attentio=
n: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Fri, 01 J=
an 2027 17:13:33 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: Yes

--dqpbV5VCICI=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Hansaem Wi=2E </p>
<p>Gert Doering has =
posted comments on this change by Hansaem Wi=2E</p><p>Patch set 1:<span sty=
le=3D"border-radius: 3px; display: inline-block; margin: 0 2px; padding: 4p=
x;background-color: #ffd4d4;">Code-Review -1</span></p><p><a href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/2520?usp=3Demail">View Change</a></p><=
p>1 comment:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"ma=
rgin: 0; padding: 0;"><p>Patchset:</p><ul style=3D"list-style: none; paddin=
g: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bot=
tom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2520?tab=
=3Dcomments&amp;usp=3Demail">Patch Set #1:</a> </p><p class=3D"blocks" styl=
e=3D"white-space: pre-wrap; word-wrap: break-word;">This does not improve t=
he readability of the code, nor the correctness, it&#39;s just &quot;more t=
okes for the human reader to understand&quot;=2E</p><p class=3D"blocks" sty=
le=3D"white-space: pre-wrap; word-wrap: break-word;">A static-string-to-sta=
tic-buffer-strcpy()-overflow is actually something compilers find and -Werr=
or compiles will break on, so we&#39;re not gaining something here=2E</p></=
li></ul></li></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2En=
et/c/openvpn/+/2520?usp=3Demail">change 2520</a>=2E To unsubscribe, or for =
help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/=
settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://=
schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"h=
ttp://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerri=
t=2Eopenvpn=2Enet/c/openvpn/+/2520?usp=3Demail"/><meta itemprop=3D"name" co=
ntent=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Me=
ssageType: comment </div>
<div style=3D"display:none"> Gerrit-Project: open=
vpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Id: I4838639ab7883bb4f0abe2d409194e109=
185380f </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2520 </di=
v>
<div style=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"dis=
play:none"> Gerrit-Owner: Hansaem Wi &lt;hansaemw@gmail=2Ecom&gt; </div>
<d=
iv style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@r=
fc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Gert =
Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none">=
 Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; <=
/div>
<div style=3D"display:none"> Gerrit-Attention: Hansaem Wi &lt;hansaem=
w@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arn=
e Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:n=
one"> Gerrit-Comment-Date: Fri, 01 Jan 2027 17:13:33 +0000 </div>
<div styl=
e=3D"display:none"> Gerrit-HasComments: Yes </div>
<div style=3D"display:no=
ne"> Gerrit-Has-Labels: Yes </div>

</body></html>
--dqpbV5VCICI=--


--===============4028547482321028357==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4028547482321028357==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4028547482321028357==--

