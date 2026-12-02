Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7BA8606A31A
	for <openvpn-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:22:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=lXpXt1nY;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=UnKoEcPd;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=CFjwFaOS;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=DQM76Bgj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tOZCg7hW/wxW7jiCDK+NiJkfeBOs9TMuBcy/b0ySgOY=; b=lXpXt1nYNBwoajXoy28C8SOZNZ
	IcsMSIehaXUVVlyMT2i2ce8vbnk+JwQ/Jm5JLmCfnhU04FCVpwzB8Cml5TJtxaZmZfGoWWlsExsae
	zO2gmNAXWoPUR1d3taYotIaRVzKRubl9ppzNsz+3eTJo1ua8Uslg6sYFGu3dZ2WzuUdA=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYhTi-0000000014W-1X4u;
	Wed, 02 Dec 2026 10:22:22 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xYhTS-0000000014H-41Xa
 for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 10:22:06 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ygsiyub+3LJQvkaYtHEJ7LMNnRDJgiXMf556gFE6rY8=; b=UnKoEcPduZX4QdZugk3i6Y/h+F
 b998BWl2trM0MY6aBcsgx6sbcD6JBgU6FKCqGDTq/M+JvfxDAjXznBsB9uVlqMT1dXa7uk3YEihuk
 B4ybT9y+kqcT6Dzmsk4595ONt8HsPvSD0ipu4Q9oJ7h8r25qxejh5LgObSFGwAC/Qiao=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ygsiyub+3LJQvkaYtHEJ7LMNnRDJgiXMf556gFE6rY8=; b=CFjwFaOS5X8yYL7sIC5OVLlJcG
 Qw1QVVApsUbjd+RPNHKDeJ6X0mUCjHnuIHFdqK0vgXtC6IQQ/17v746+R5pTfK6j0MmW7F7pLvFuR
 7Kyc5fnO66ivqXJppGDC3ha/WwPZDKcSJdC8ccgcJnzVjbBa5iQiyX9nUuC+KJHdquOE=;
Received: from mail-wr1-f48.google.com ([209.85.221.48])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYhTR-000000008DS-0dJB for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 10:22:06 +0000
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-491971ac844so11190820f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 02 Dec 2026 02:22:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796206918; x=1796811718; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=ygsiyub+3LJQvkaYtHEJ7LMNnRDJgiXMf556gFE6rY8=;
 b=DQM76Bgj+JeRCeSWTffDsSDAjdEt9AcFORxFlO/GkFpoM7SW2/ZEwp9PH5XojOuWid
 bt2O/dkEWDGhi1KymTWWo1VVJXwFVxCl6cEck6U7Trne0Sbi7mnwcvhUoUoN+JCQmaK+
 wgbi2XpU4BNVxY95Klv/ux3QXqHFy+sGWDgOJkcYBMJXWyfd2NMkkZp3Z/M58UmYqBr7
 sViLJYIiajDJS7SU/xdd6R6q1+qulfTZvzwmxTJj8CmT/CbSn9Rw4WxVzUUONS20/+pt
 btlQH0Aig1CSIVzMluyW/pUg+lRsCtbXREer/235bxHyAw3hvhefBE7/9pQEOULvXguX
 WPCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796206918; x=1796811718;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=ygsiyub+3LJQvkaYtHEJ7LMNnRDJgiXMf556gFE6rY8=;
 b=xOFhxyQvi8uAKv0prU98uBZDJAHEEuo5TacqyZM78Sw522NSkyUIdQsSV0x5aAojbZ
 4jTzTQObm4ENZfNm/ehfepxdCZyWKrPMw7+G28iziXiDeRxOI4+kDIubQLxJiLBvLwzV
 rW1GVNYGVXTjZfOdQo2QaveUyzUCa/fX0D12aR2rzXBceT5kKSgavcCXQe9hGBLboa+Z
 BoJLcI2mVjigPAo/5BWY5XOvu479kPewMYfDFATj5/J9MD3qPGwOr3Y3vTMa+rWLft7H
 +dPs7HsW6wsecD9Og+s1rWYAMT4djyGy/0uqACChMPlaGpW0apYgS46Dr2OJ83vywl6g
 CrJw==
X-Forwarded-Encrypted: i=1;
 AL+hErHB4acdwicx1J3VuTV9oyCTa2MBuUNHK78+tKjaQ/HPZe9tBInVrGjQdCze+3VbylmOQaIqX33ciLTzgn84@lists.sourceforge.net
X-Gm-Message-State: APuU4Z8OxW4Q4/iBIFgxjbIUj3WIeDXtxsQ65QdcrS1qMd+WQlkli218
 8bSFsXZdq592Is4InQVMA93CRBBVIgOtX2PceH1I3IK5FWMhe63PbqTM6/uX/XJ/SFARKvb97YD
 E5/Tr00duZqNIcG1eXKiBdkn6oBh4HxGJgvtu83i+dOzUhU/hqMpQ8mqaOUXgRHkbLjz/
X-Gm-Gg: AZFdTZcs7S7DwV3Jb0k3DZ+bZ/ZsFQ+vkqxnHFsQn/eCa+1xqqcuLCMxVUdyMdBQxSy
 LN0zyxuAF1Eqtlq31FywumQf1i2VDJS1BMfw7AE1AxnONdMejNJnxFh4JAUyA3uzz2ehkDpYMG4
 W7BPJ4XEbpL9CeG3m0MiaFNC52pdev9KO8pK+KUB8BoxZeGU0kJtmQ5H/gn+Sf2GP5elyvMclDc
 nZR79dq7QXnKdmjrjE5Dd684FousbrA005Lbx0uU3xN+8/T8/540k9n+ACwCPGVm8AAFgTpLroI
 xwSC+fZ+1WNed/LHE6azOqLUKX02spcOC56MUGgxHNM77DmtCIVXgHxvqT00FXkDPfeJalhzYYQ
 XWOTA8rYz0UWnnmKckMMcjswVqrIyK7nv+NsW5tYrlLa5hOr/xacbnLexPRtR6YB1YdhKbvmsG4
 x+j/oMO+T+tLIriOJAjR/+WDURbltTRLpym8r0pGu06jJrN7hocGGcYlZcr490LINQTse01kcyX
 qwxPsW8hmhwuHskN7wUF8gik1FY4odAYGHuw6LAtbYqF38Ae2otgHXDRnjs23YNdvnpMahrx1Uk
 JoFlVboAJ+XV7fiEnt+BHBq4tI+kapzOQK/IFsFcsnpLUr/ctBOigz1YzKhJxLpXLuMjVLklzB3
 +sVN5dqlsZIrZxESOuRbEoqaxh8XJjcJmqg+0QFhvqcPlLfadckWIclkCVAG2tIfY0wwkTxaXuN
 y6OSEt7WKMXh4kAZcmcA28NhMx5UQSlALmDKo=
X-Received: by 2002:a05:6000:4b17:b0:48e:7508:bc20 with SMTP id
 ffacd0b85a97d-4abaa9769c4mr76466964f8f.2.1796206918284; 
 Wed, 02 Dec 2026 02:21:58 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6bc8ce06sm72703933f8f.47.2026.12.02.02.21.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 02:21:57 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 2 Dec 2026 10:21:55 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I8d424804372707a23fdc6fe77163cffabf72ea00
X-Gerrit-Change-Number: 2377
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2377?usp=email>
X-Gerrit-Commit: 04bb5c581e382bb4839c365c520f010b92285c40
X-Gerrit-Comment-Date: Wed, 2 Dec 2026 10:21:55 +0000
In-Reply-To: <gerrit.1796044369000.I8d424804372707a23fdc6fe77163cffabf72ea00@gerrit.openvpn.net>
References: <gerrit.1796044369000.I8d424804372707a23fdc6fe77163cffabf72ea00@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MDQ0MzY5MDAwLkk4ZDQyNDgwNDM3MjcwN2EyM2ZkYzZmZTc3MTYzY2ZmYWJmNzJlYTAwQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <e62f091967e1437811cf22646e697998b1550162-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xYhTR-000000008DS-0dJB
Subject: [Openvpn-devel] [S] Change in openvpn[master]: multi: don't let
 compression corrupt queued broadcast packets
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
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, antonio@mandelbit.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============2920718470911585166=="
X-Spam-Status: No, score=-2.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2920718470911585166==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="F1ZCYpcHstw="; charset=UTF-8

--F1ZCYpcHstw=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E=


Gert Doering has posted comments on this change by R=C4=83zvan Cojocaru=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2377?usp=3Demail )

Change=
 subject: multi: don't let compression corrupt queued broadcast packets
=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 2: Co=
de-Review-1

(1 comment)

Patchset:

PS2: 
Postponing this for a moment=2E =
 This looks like a correct fix, but I can't figure out how to trigger the e=
ffect - tried a (tun/topology subnet) server with client-to-client, 3 activ=
e clients, pinging server->224=2E0=2E0=2E1 (mcast-to-bcast) or client 3 -> =
224=2E0=2E0=2E1 (mcast-to-bcast, client-to-client) and could observe the mu=
lticast packets correctly on all the hosts=2E  Broadcast never did somethin=
g useful *or* give me an error=2E



-- 
To view, visit https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/2377?usp=3Demail
To unsubscribe, or for help writin=
g mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

=
Gerrit-MessageType: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
G=
errit-Change-Id: I8d424804372707a23fdc6fe77163cffabf72ea00
Gerrit-Change-Nu=
mber: 2377
Gerrit-PatchSet: 2
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@m=
ailbox=2Eorg>
Gerrit-Reviewer: Antonio Quartulli <antonio@mandelbit=2Ecom>
=
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer:=
 Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-CC: openvpn-devel <openvpn-d=
evel@lists=2Esourceforge=2Enet>
Gerrit-Attention: R=C4=83zvan Cojocaru <raz=
vanc@mailbox=2Eorg>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2E=
org>
Gerrit-Comment-Date: Wed, 02 Dec 2026 10:21:55 +0000
Gerrit-HasComment=
s: Yes
Gerrit-Has-Labels: Yes

--F1ZCYpcHstw=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E </p>
<p>Gert Do=
ering has posted comments on this change by R=C4=83zvan Cojocaru=2E</p><p>P=
atch set 2:<span style=3D"border-radius: 3px; display: inline-block; margin=
: 0 2px; padding: 4px;background-color: #ffd4d4;">Code-Review -1</span></p>=
<p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2377?usp=3Demail">=
View Change</a></p><p>1 comment:</p><ul style=3D"list-style: none; padding:=
 0;"><li style=3D"margin: 0; padding: 0;"><p>Patchset:</p><ul style=3D"list=
-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p=
 style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/2377?tab=3Dcomments&amp;usp=3Demail">Patch Set #2:</a> </p><p cla=
ss=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Postp=
oning this for a moment=2E  This looks like a correct fix, but I can&#39;t =
figure out how to trigger the effect - tried a (tun/topology subnet) server=
 with client-to-client, 3 active clients, pinging server-&gt;224=2E0=2E0=2E=
1 (mcast-to-bcast) or client 3 -&gt; 224=2E0=2E0=2E1 (mcast-to-bcast, clien=
t-to-client) and could observe the multicast packets correctly on all the h=
osts=2E  Broadcast never did something useful *or* give me an error=2E</p><=
/li></ul></li></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2E=
net/c/openvpn/+/2377?usp=3Demail">change 2377</a>=2E To unsubscribe, or for=
 help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet=
/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http:/=
/schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"=
http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerr=
it=2Eopenvpn=2Enet/c/openvpn/+/2377?usp=3Demail"/><meta itemprop=3D"name" c=
ontent=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-M=
essageType: comment </div>
<div style=3D"display:none"> Gerrit-Project: ope=
nvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div =
style=3D"display:none"> Gerrit-Change-Id: I8d424804372707a23fdc6fe77163cffa=
bf72ea00 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2377 </d=
iv>
<div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"di=
splay:none"> Gerrit-Owner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&g=
t; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Antonio Quartulli &=
lt;antonio@mandelbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-R=
eviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt;gert@greenie=2Emuc=2Ed=
e&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;open=
vpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none">=
 Gerrit-Attention: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div=
>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-open=
vpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Da=
te: Wed, 02 Dec 2026 10:21:55 +0000 </div>
<div style=3D"display:none"> Ger=
rit-HasComments: Yes </div>
<div style=3D"display:none"> Gerrit-Has-Labels:=
 Yes </div>

</body></html>
--F1ZCYpcHstw=--


--===============2920718470911585166==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2920718470911585166==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2920718470911585166==--

