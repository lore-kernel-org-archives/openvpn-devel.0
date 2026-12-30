Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0746C606A31F
	for <openvpn-devel@archiver.kernel.org>; Wed, 30 Dec 2026 16:00:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=X3/vRaXh;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Ia6AOOA4;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=OIgYTTQh;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=RejiECGp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Visf0iqYMaFBrqZyoXxeEcO7fXUb3lvMfm45mAHYx9I=; b=X3/vRaXh2R/HXfOfsLyVGL1fgz
	xOlAZXs0vsnRR+p5xqhloNkpXQS94aTHIXIbxH4heJ0MO1q0E/AwDam1dzWIMiAfQWuEwKb0YttG8
	1A6trg6JpctNp504QKU2JHbihk38UijJT67PDd7oN8gO2FTp+fNfaFnpXPHjbDA9EFqY=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xiw6R-000000004sY-1kOM;
	Wed, 30 Dec 2026 16:00:39 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xiw6Q-000000004sS-2mDT
 for openvpn-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 16:00:38 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=1hHGVUj0cs35sy66j7nCyPn0Mn5qypfcBj6J28eW8QE=; b=Ia6AOOA4wnjDR063eO8/tvyDxh
 BeCri0kvAszJLLvkPTDnuuPeJlRMwQ3+1ZVdMnIaP6QUNcJ5aOYxSSVnrLTSUL2sj7Wvm7zeRrbLu
 cZeooHtnw4b/gjm7Hsr5gkNgp/nLFF5tKii9FML7roY86tM6MBkajX+KgOvgIcsLGxg0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=1hHGVUj0cs35sy66j7nCyPn0Mn5qypfcBj6J28eW8QE=; b=OIgYTTQhCFtTQDzbppeOdZTdbt
 YdxZDvtyAs2pNI97XW/F6EOWBe3ts4lhiVPs726j54GogS6sDmT30BXHNsSCOQt4PrHSuteg1S532
 UUAtLoqsoQoha91Nmyzt05GlY5wVVE594whqJWt8sVDAUu22F1SMhjVSQc31K9NX+WLc=;
Received: from mail-wm1-f44.google.com ([209.85.128.44])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xiw6O-000000004SE-42rx for openvpn-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 16:00:38 +0000
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4a2000d5fb1so38606895e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 30 Dec 2026 08:00:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798646430; x=1799251230; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=1hHGVUj0cs35sy66j7nCyPn0Mn5qypfcBj6J28eW8QE=;
 b=RejiECGp35b9lqxVjUaKziBM/y0Q+Lcd78N4S2ZgBMB2AnB5B2oVmp6jvln5VZYAT1
 u/UmqBPvN7Dk2ZXSsiYicxofqFOJxF7hbXD+vfepip0XTBBwlh5UfHrpyWPik8eIA7Yj
 Ti3uI07zfeiRC+z6ouZxh9gBbY/Ab2CSAocVhJnwClxll/8qd7t2fFBzeqKngyU/yTSH
 LOr4yrzI1o1n+Y3QJb3+BCSFk7XzgZsrg08FSjx9g3FptN8BUd4EqoaUgVsyHNQGZ1Qa
 jGV5V4CIvPmkIvhQaMdc0ZeHBl9h48mnzgRVVpncwlTtGwcdHv7iaOJBM2h9iqbDpyYY
 gB+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798646430; x=1799251230;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=1hHGVUj0cs35sy66j7nCyPn0Mn5qypfcBj6J28eW8QE=;
 b=CFWKd7RGw7wZCmLE2Tk4/cEhJRxYiP2rnGlJY2h09XZW03ixB9AOj4wVSKk64cQfiL
 eljuxLNZELFHYdUpQ02jCq8FY+U+AncasvrpKMiBU0eE1RzHwYFlMRCd10DXdd8BuJS3
 HrXI14ZH/6j4Lo6llZH0mbaZ1UbmTEZ06PKrrMgOzKjeAkJu1AGNr+EUoUv+P43V24i3
 offBL4uVVHwqHs8fulcSCB2PAf7oRfh//bzDPo1sbTemKux3r614U0Ocoep5l/bmXKsr
 y1zochGEyeTG8PgYtmjasQe8r9/IhsnET2nj7wifwMcmeu5j88sGpMWWHYc7crfwHzoz
 qCKQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEBUQiZPQAmt3JhoymElmYHVU9eys5laNuJvnHU5tpcke1h7d0x+QW7GsdqClIryYPYRkTF4ZMsG7yb4e0v@lists.sourceforge.net
X-Gm-Message-State: AB4q+uHssZDupjFVAizEaclBJnI4/mgy205mhPDqxak7J/JHS/VmjcC9
 yT2CgAqg4UnytswU4ppA946NYGhBna9iIHM3/inXlV70D456NAR4bju4BYgalzJjMRPG33hWcNi
 JgW3fE8oweCgwo2wQYVseCtCLcQ4HavZRmOng4lpuJqV6C/uuGKfp8/ycl0kZtimeCI9B
X-Gm-Gg: AZFdTZfEmRf0k7d4IKhhs9DUOCKOsGWwI2an57PkNOYKUX1wIJvkCOeQ/y6xyDnVagv
 aXHkkbIj9kVLDTEnL9bjxzipV2ccx8A2rROwF90FMr8UqAPxKdq3IjCt4RpKIKX6KLOzqjoj6uB
 NM9SJTo46Dm6/qnkarlPCR8ujVPKDw5US6yd0MuXyvLB3Lb1yLQFqCPQo81vrnFHhA7Oqxyhc0o
 LtmkbmwwSKHM9Np+MBzOcknFuc3aR5tYzZPn7HZkOL5WfHEvZruDghfYxR0TAQXBm9IrdfmIXQl
 xooyJsfvj4ZrwKl8SqUMkZXN26CMqjg/oDg/XgfjVVghYXqs2N5rka7pAgrl59Z3rNR+7JaBMk6
 sEFrQhYqpki2++n/jfngH6XRoTyEb4eYB+vdfIfZkQ9wfuD/2ww0C0TuGmG53hkFDaZh/wsRs5W
 hWx3i176Ph8Qqj6V4EM23yOYo+XS3iT2WWOl2oMAlblcHqIKX4Ikr9AssRx0cAiSGWWJw8NApKX
 wsgKyWLmsn6VnsI01ppFmClt9Pfodvo5l1Bjt6C/fsfdKyvrL2v1x2CMDQbKoVOLTxhiQ4dM75j
 H48XTl+DZd81raVIo2F3sOvXSncr+28QyKjpApDemchJ8BZmS/gN2BAfneAykLgmUoF7O7+zXL9
 BtksyfWBzvOqs//h4H3pTega4gl+UbWnN86TVBtKmjkJUV0ka7Hx3u1nsp9bDPDtz+Fg06WxI9l
 gHwAZu5XkYCYvqgqh2+vvgR2xK5IyS2mEznUCxcQ==
X-Received: by 2002:a05:600c:a00e:b0:4bd:98d7:bc3e with SMTP id
 5b1f17b1804b1-4bdcf8b222bmr452339975e9.24.1798646430228; 
 Wed, 30 Dec 2026 08:00:30 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2a5171sm1059432085e9.2.2026.12.30.08.00.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 08:00:29 -0800 (PST)
X-Google-Original-From: "Steffan Karger (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 30 Dec 2026 16:00:28 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Ica7bf6b06145a2fb944ae6eb40741611d60e2ffb
X-Gerrit-Change-Number: 2513
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2513?usp=email>
X-Gerrit-Commit: f209e2283a171a7c7c2bbb475cc8d76a1cedc4d6
X-Gerrit-Comment-Date: Wed, 30 Dec 2026 16:00:28 +0000
In-Reply-To: <gerrit.1798639605000.Ica7bf6b06145a2fb944ae6eb40741611d60e2ffb@gerrit.openvpn.net>
References: <gerrit.1798639605000.Ica7bf6b06145a2fb944ae6eb40741611d60e2ffb@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4NjM5NjA1MDAwLkljYTdiZjZiMDYxNDVhMmZiOTQ0YWU2ZWI0MDc0MTYxMWQ2MGUyZmZiQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <fe072b0dbc13edc2c94f2480217c33c4905ed5cc-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xiw6O-000000004SE-42rx
Subject: [Openvpn-devel] [M] Change in openvpn[master]: Add a security
 policy and threat model
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Steffan Karger \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: steffan@karger.me, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, gert@greenie.muc.de
Cc: "Steffan Karger \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============4465094837654950021=="
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4465094837654950021==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="82wg2fMvNFk="; charset=UTF-8

--82wg2fMvNFk=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Gert Doering, R=C4=83zv=
an Cojocaru=2E

Steffan Karger has posted comments on this change by Steffa=
n Karger=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2513?usp=3Demail )=


Change subject: Add a security policy and threat model
=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 2:

(3 comments)

Co=
mmit Message:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2513/comment/2eb7=
63e2_ac863b4a?usp=3Demail :
PS1, Line 21: Change-Id: Ica7bf6b06145a2fb944ae=
6eb40741611d60e2ffb
> Oops, fixed=2E
Done


File THREAT_MODEL=2Emd:

https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/2513/comment/c7f2fe32_df3448f1?usp=3De=
mail :
PS1, Line 27: * crash a client or server
> They should, fixed!
Done
=


https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2513/comment/8bae4228_7a3802b7=
?usp=3Demail :
PS1, Line 85: the interactive service on Windows=2E
> Yeah, =
that makes sense=2E Fixed=2E
Done



-- 
To view, visit https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/2513?usp=3Demail
To unsubscribe, or for help writin=
g mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

=
Gerrit-MessageType: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
G=
errit-Change-Id: Ica7bf6b06145a2fb944ae6eb40741611d60e2ffb
Gerrit-Change-Nu=
mber: 2513
Gerrit-PatchSet: 2
Gerrit-Owner: Steffan Karger <steffan@karger=
=2Eme>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Re=
viewer: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-Reviewer: R=C4=83zvan=
 Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@l=
ists=2Esourceforge=2Enet>
Gerrit-Attention: R=C4=83zvan Cojocaru <razvanc@m=
ailbox=2Eorg>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
G=
errit-Attention: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-Comment-Date=
: Wed, 30 Dec 2026 16:00:28 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels=
: No
Comment-In-Reply-To: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Comm=
ent-In-Reply-To: Steffan Karger <steffan@karger=2Eme>

--82wg2fMvNFk=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Gert Doering, R=C4=83zvan Cojocaru=2E <=
/p>
<p>Steffan Karger has posted comments on this change by Steffan Karger=
=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2513?usp=3D=
email">View Change</a></p><p>3 comments:</p><ul style=3D"list-style: none; =
padding: 0;"><li style=3D"margin: 0; padding: 0;"><p>Commit Message:</p><ul=
 style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0=
 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/2513/comment/2eb763e2_ac863b4a?usp=3Demail">Patch S=
et #1, Line 21:</a> <code style=3D"font-family:monospace,monospace">Change-=
Id: Ica7bf6b06145a2fb944ae6eb40741611d60e2ffb</code></p><p><blockquote styl=
e=3D"border-left: 1px solid #aaa; margin: 10px 0; padding: 0 10px;">Oops, f=
ixed=2E</blockquote></p><p class=3D"blocks" style=3D"white-space: pre-wrap;=
 word-wrap: break-word;">Done</p></li></ul></li><li style=3D"margin: 0; pad=
ding: 0;"><p>File THREAT_MODEL=2Emd:</p><ul style=3D"list-style: none; padd=
ing: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-b=
ottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2513/com=
ment/c7f2fe32_df3448f1?usp=3Demail">Patch Set #1, Line 27:</a> <code style=
=3D"font-family:monospace,monospace">* crash a client or server</code></p><=
p><blockquote style=3D"border-left: 1px solid #aaa; margin: 10px 0; padding=
: 0 10px;">They should, fixed!</blockquote></p><p class=3D"blocks" style=3D=
"white-space: pre-wrap; word-wrap: break-word;">Done</p></li><li style=3D"m=
argin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2513/comment/8bae4228_7a3802b7?=
usp=3Demail">Patch Set #1, Line 85:</a> <code style=3D"font-family:monospac=
e,monospace">the interactive service on Windows=2E</code></p><p><blockquote=
 style=3D"border-left: 1px solid #aaa; margin: 10px 0; padding: 0 10px;">Ye=
ah, that makes sense=2E Fixed=2E</blockquote></p><p class=3D"blocks" style=
=3D"white-space: pre-wrap; word-wrap: break-word;">Done</p></li></ul></li><=
/ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+=
/2513?usp=3Demail">change 2513</a>=2E To unsubscribe, or for help writing m=
ail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=
=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg=
/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=
=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2513?usp=3Demail"/><meta itemprop=3D"name" content=3D"Vi=
ew Change"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: =
comment </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
=
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"dis=
play:none"> Gerrit-Change-Id: Ica7bf6b06145a2fb944ae6eb40741611d60e2ffb </d=
iv>
<div style=3D"display:none"> Gerrit-Change-Number: 2513 </div>
<div sty=
le=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"display:none">=
 Gerrit-Owner: Steffan Karger &lt;steffan@karger=2Eme&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Gert Doerin=
g &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerri=
t-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div =
style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2E=
sourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention:=
 R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"di=
splay:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&=
gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Gert Doering &lt;=
gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-Comm=
ent-Date: Wed, 30 Dec 2026 16:00:28 +0000 </div>
<div style=3D"display:none=
"> Gerrit-HasComments: Yes </div>
<div style=3D"display:none"> Gerrit-Has-L=
abels: No </div>
<div style=3D"display:none"> Comment-In-Reply-To: R=C4=83z=
van Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:non=
e"> Comment-In-Reply-To: Steffan Karger &lt;steffan@karger=2Eme&gt; </div>
=

</body></html>
--82wg2fMvNFk=--


--===============4465094837654950021==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4465094837654950021==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4465094837654950021==--

