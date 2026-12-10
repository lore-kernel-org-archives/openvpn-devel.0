Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A63E606A31A
	for <openvpn-devel@archiver.kernel.org>; Thu, 10 Dec 2026 08:28:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=YtKfdqOv;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=OEBKcjhN;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=QNQO4/8H;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=G36E+nz8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5qH01gLBHX6Wxl5b1D4dI/d93t4taOS52df7RxlCxns=; b=YtKfdqOvutlcrBOxOxgv9ajm/T
	m8222dz22mDbahESwrMvNhY3pmTAONcVrPWZwecArK7XIkHx0lZfaNQZVs4fQN1SIc2HxIIjjxCyZ
	mHZPeKxri66v2e7OMYdYjtrScjSGmN02B0jBQqWikXILrpJ+DsZLJXdhGskt6V+4X8yM=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xbZWL-000000003qL-2GMb;
	Thu, 10 Dec 2026 08:28:57 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xbZW6-000000003p8-3L2N
 for openvpn-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 08:28:42 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=hd7ZJaIIwKAwPK5ynWf1TIuewa/py041SPwrfwQD0rw=; b=OEBKcjhN+Fhwktd3cpDVtz2WV0
 1SgYzo9oDtG8ULHbL/mZwqkNLx+50UvNNYS3vxn4x7Ijs9jjRr/gi3GtXVEIK5d0sEma7OaPL1iJD
 BSxyCey/1X6pptdEaWXWfLRC+sJ2gDEOZVW6EGds68naKSvl6f7QQFDsWIKp/7d39c5U=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=hd7ZJaIIwKAwPK5ynWf1TIuewa/py041SPwrfwQD0rw=; b=QNQO4/8HRsj3BmnVC7IHP2i8PP
 lJw9TRSy/S/9oGKCcKZWFhyd5IWVuLV43S3PNmHUr+Uy+TTKmuhXsB1pWM0qs1pzjbEed+zn9WItA
 FMBAAvylZZVPRsvW8YCBteALl6e02/xbdVu0lWm6q+MN9BYTE8ceQ8DwvBFI/GEzcopc=;
Received: from mail-wm1-f46.google.com ([209.85.128.46])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xbZW4-000000006AE-3OST for openvpn-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 08:28:42 +0000
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4bc1c1fd5bfso3248915e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 10 Dec 2026 00:28:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796891314; x=1797496114; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=hd7ZJaIIwKAwPK5ynWf1TIuewa/py041SPwrfwQD0rw=;
 b=G36E+nz8qijUivhPwfQbjq2UG1//hPnfJ8cc14Rr2t+Aj8KqPpah4VJ9dGg/e1jaVH
 6ajKGtfvZn+JiYoZGwN1Rjt0V32jMs0Bor2Gaa35x04CIrxgtSRIbw5k1BM3HIrg4lZM
 wDeSGkCLhoi6OIYSDkSb+QAtKu8mzyMrKyaPkZxU+LaEjr4BBoRH5BQdwR5XfwCAgWgF
 nzmFJy1sgEmnh8noOOX9WIScYH36aqgK1s9dpOskpTv3EFXh6ZnHix5xcfCTieqgILwJ
 U9dC6kHTCEi8r0x8XueR/ODSIA/PCKPEwz4KW8/fbY1ns2SIFvj5jMvE9QImnXbH2jCV
 FF2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796891314; x=1797496114;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=hd7ZJaIIwKAwPK5ynWf1TIuewa/py041SPwrfwQD0rw=;
 b=G33eDLYZEOtcRqMUbMHpgtFulH4ooYCS1Wyiw4Du5otl9ps4hOE+U1iR2BpU11KyF8
 MJI7RuURAS0Ys+ya8xMVxt0Wh6IzEvIBjdhI5Xh63cRLE9BhaueOQwe8A08t/Geg04h4
 LZtNN5e/EQUXkfVVd6ytehQhenDpJ0OyQZx/a/2DGd8y9F8TLoIV0cbFa8wrBkYA4r7U
 NJIRdp1TzOVKk4kCYHVj6XombkG5aMubYQRJNoUkiL7z3MqMRTtfXF0Vo5aod4CANzeZ
 uPpcUadtcLE5YNHKGQTltrx2DSHVDUo4q3J8ZsmaR9SvE33on+Tcv1MgAusRoVXxPJMM
 Ef4g==
X-Forwarded-Encrypted: i=1;
 AL+hErFXSBwa0AtSqj1mUWx2ywCKCUBZ/soV7XssIRHA3B5/AvydM6VkzKJA2GRovibAi8nGQShsB/drLqHDyoKo@lists.sourceforge.net
X-Gm-Message-State: APuU4Z+3vYr4Q/5WZ7DuzZ6F9CNSBcs73LLEifKF2oqntQjuz+ZTHcLa
 2hyppqESZ4ZFtJ0MrG68FkFinDfnyHgqYmAxMNOyndsiqLi4IGpA8ZHsg8cshalccEfqZjhWMLZ
 /t2j1imn+CsQYlhgStC/GGIPkCcmZB2Jjkp8ViPq2QZyswmps/kYbIHWjC72gJEhtuL1t
X-Gm-Gg: AZFdTZdR6tY5DZBKdew9VYjM8diY7+QGJByp3Yrgqd8sMCQAAMjMjIGE/nih/LOvyuI
 4e+KOx7xgA91lWFP3uR2EAzE4fat5MMrlFZ56Ryei9FaFp0OGehZNw4hzPgEF1oQatGwZsR4eZ5
 6TinAO8Se/yHyQo6SkjMaraVMITQkyy31yQH5VQkgtnFOzCHGVMIonW/VVPAMOCYDfKp2clTrNB
 LBQRs8FWHCvKmCAlt4mg102LW43aCceVT/nrW2DbNgAQBKWum65vCGh5ZDOGP1kJU/5JgY0yrCQ
 3dIoarwZmdZneemjmFhCicmQRqjCY59X11EpQ4SiFCcbNicFklHWX458GkoIzasS4SMYhdujAwj
 DzzmStD4ynx1l4vCFjxf/0l8/yFkJEzro5Vntd28IBGGEsuMEXH40kTWBU0yFolOmuln0zYiGP7
 gynHO+uHap0C1kIXrpqqhqsH0JU1YjZ40/J4/KtpH0CjttrkcOf5WZ9ZSpdQCGFCebJwEBlfcJO
 fqnfMk7lbzldQJk4Cpgrz4Dk0krAiD5dFyFG0dAtkDrQjBKHqXK6cVFykOqdOpg2jewl2+f1dUK
 WkUBs2UpFWFgl21ffJx/CKlHfKeFvaJ5Bzf/fUkL+XRPFf3eE+woMKPH/fDF+P0Db0H2m3f54jE
 39jDPucXV250RY1RJBpPIuFygECzI4mDFWaSqKQlrk6J2i+n+w+Y084l2+nU3dKNUbrcDVqWV7u
 TgkQDoTY9Cg2SE5BYQb0NcHtG4RcFDNgHgon+8
X-Received: by 2002:a05:600c:cf:b0:4bb:6c71:b269 with SMTP id
 5b1f17b1804b1-4bc0ed3a190mr73782275e9.28.1796891314058; 
 Thu, 10 Dec 2026 00:28:34 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc1b4b6dcbsm41407445e9.6.2026.12.10.00.28.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 00:28:33 -0800 (PST)
X-Google-Original-From: "Marco Baffo (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 10 Dec 2026 08:28:32 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I75ba77fcbb11790c7cc86cc436fc75ff99bd1c9e
X-Gerrit-Change-Number: 2060
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2060?usp=email>
X-Gerrit-Commit: d05b45d95c175c9b892c157f6c4e3fa6283a7ba6
X-Gerrit-Comment-Date: Thu, 10 Dec 2026 08:28:32 +0000
In-Reply-To: <gerrit.1793194671000.I75ba77fcbb11790c7cc86cc436fc75ff99bd1c9e@gerrit.openvpn.net>
References: <gerrit.1793194671000.I75ba77fcbb11790c7cc86cc436fc75ff99bd1c9e@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzkzMTk0NjcxMDAwLkk3NWJhNzdmY2JiMTE3OTBjN2NjODZjYzQzNmZjNzVmZjk5YmQxYzllQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <6b79d3e5fdc7f59c24bb8149d29526975a04c94d-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 2.0 (++)
X-Headers-End: 1xbZW4-000000006AE-3OST
Subject: [Openvpn-devel] [M] Change in openvpn[master]: PUSH_UPDATE:
 centralize virtual address changes in update_vaddr
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Marco Baffo \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: marco@mandelbit.com, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Marco Baffo \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============1674873328916597383=="
X-Spam-Status: No, score=-1.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1674873328916597383==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="si+d3VtrUvo="; charset=UTF-8

--si+d3VtrUvo=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Marco Baffo has post=
ed comments on this change by Marco Baffo=2E ( https://gerrit=2Eopenvpn=2En=
et/c/openvpn/+/2060?usp=3Demail )

Change subject: PUSH_UPDATE: centralize =
virtual address changes in update_vaddr
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 2:

(1 comment)

File src/openvpn/p=
ush_util=2Ec:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2060/comment/af00=
e69f_aea95158?usp=3Demail :
PS1, Line 152:     /* Set canary values to dete=
ct -ifconfig and -ifconfig-ipv6 options in
> We are just using the current =
values as canaries but they are still canaries=2E=2E=2E [=E2=80=A6]
Done


=

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2060?usp=3De=
mail
To unsubscribe, or for help writing mail filters, visit https://gerrit=
=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-P=
roject: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I75ba77fcbb11790c7c=
c86cc436fc75ff99bd1c9e
Gerrit-Change-Number: 2060
Gerrit-PatchSet: 2
Gerrit=
-Owner: Marco Baffo <marco@mandelbit=2Ecom>
Gerrit-Reviewer: Arne Schwabe <=
arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@=
mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=
=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-=
Comment-Date: Thu, 10 Dec 2026 08:28:32 +0000
Gerrit-HasComments: Yes
Gerri=
t-Has-Labels: No
Comment-In-Reply-To: Marco Baffo <marco@mandelbit=2Ecom>
C=
omment-In-Reply-To: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>

--si+d3VtrUvo=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Marco Baffo has posted commen=
ts on this change by Marco Baffo=2E</p><p><a href=3D"https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/2060?usp=3Demail">View Change</a></p><p>1 comment:</p>=
<ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding=
: 0;"><p>File src/openvpn/push_util=2Ec:</p><ul style=3D"list-style: none; =
padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"marg=
in-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2060=
/comment/af00e69f_aea95158?usp=3Demail">Patch Set #1, Line 152:</a> <code s=
tyle=3D"font-family:monospace,monospace">    /* Set canary values to detect=
 -ifconfig and -ifconfig-ipv6 options in</code></p><p><blockquote style=3D"=
border-left: 1px solid #aaa; margin: 10px 0; padding: 0 10px;">We are just =
using the current values as canaries but they are still canaries=2E=2E=2E [=
=E2=80=A6]</blockquote></p><p class=3D"blocks" style=3D"white-space: pre-wr=
ap; word-wrap: break-word;">Done</p></li></ul></li></ul><p>To view, visit <=
a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2060?usp=3Demail">chan=
ge 2060</a>=2E To unsubscribe, or for help writing mail filters, visit <a h=
ref=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E=
</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div items=
cope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link =
itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2060?us=
p=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

=
<div style=3D"display:none"> Gerrit-MessageType: comment </div>
<div style=
=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:non=
e"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change=
-Id: I75ba77fcbb11790c7cc86cc436fc75ff99bd1c9e </div>
<div style=3D"display=
:none"> Gerrit-Change-Number: 2060 </div>
<div style=3D"display:none"> Gerr=
it-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-Owner: Marco Baff=
o &lt;marco@mandelbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-=
Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbo=
x=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &l=
t;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:=
none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </=
div>
<div style=3D"display:none"> Gerrit-Comment-Date: Thu, 10 Dec 2026 08:=
28:32 +0000 </div>
<div style=3D"display:none"> Gerrit-HasComments: Yes </d=
iv>
<div style=3D"display:none"> Gerrit-Has-Labels: No </div>
<div style=3D=
"display:none"> Comment-In-Reply-To: Marco Baffo &lt;marco@mandelbit=2Ecom&=
gt; </div>
<div style=3D"display:none"> Comment-In-Reply-To: R=C4=83zvan Co=
jocaru &lt;razvanc@mailbox=2Eorg&gt; </div>

</body></html>
--si+d3VtrUvo=--


--===============1674873328916597383==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1674873328916597383==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1674873328916597383==--

