Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ED49606A322
	for <openvpn-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:53:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=HIGhhi7k;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=c2vIt7OB;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=nQ9S4wI1;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=CqkAT/Bf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2fpruw21exkbOWmrDLkYBj2p0iwL/9utZoXldOeV8dA=; b=HIGhhi7k5E7OWaLk0FWPiq5axT
	2lbnRBkeGpIVjKhxmpteOrqWjbJOFS6PKH5wiWg3b+ahSHia5oPV/0LCA/Z3w35K9WcjRdhS9SPX9
	Kp3T52AFmztthRvA9MnFDHiwBRT/yB3RVuthqyuAiuLfZGqLvnlUx2hivu5eFVAoJleA=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYhxu-000000004Sd-03LW;
	Wed, 02 Dec 2026 10:53:34 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xYhxr-000000004SW-3zRl
 for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 10:53:31 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=rPSEQksh8kYtMrk6+7SEQLgxKJ23DjGCJinhEXiVzl0=; b=c2vIt7OBPetkfHfUgrKuFkdnIO
 mP0U0NiJjI321o7yuo/diuX800/2q1gWrgXCWcz6Xuv7AnO9dN2FKx5aBzoFX9/InsQUfn2zWoqCj
 FfYB9Ib/VrX7TmEbljY5yQyFMgxkk2twHC+OyVTdWzfKPSW4WW/L3Xg6kKw1k7G9RfOs=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=rPSEQksh8kYtMrk6+7SEQLgxKJ23DjGCJinhEXiVzl0=; b=nQ9S4wI125eYrOGtwtMfl7jOOI
 fx2vAKsp0mSsnV0moGjXrAjfMTntHCbbWCN2mcIVKXDl4RPieKM0o/r7RTPf6UJBqtzYfQIiMikJI
 8JcMZPm/eNSLhIhsbqG0Uoo9FzgsST6Q5/QZJW587UpPfJZS54BVVj3UZKEiyS0Qpnbg=;
Received: from mail-wr1-f49.google.com ([209.85.221.49])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYhxq-000000007qV-3vYm for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 10:53:31 +0000
Received: by mail-wr1-f49.google.com with SMTP id
 ffacd0b85a97d-4a7b8abe209so9865294f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 02 Dec 2026 02:53:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796208804; x=1796813604; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=rPSEQksh8kYtMrk6+7SEQLgxKJ23DjGCJinhEXiVzl0=;
 b=CqkAT/BffQZM5xouHVcE09/0AnKYvD3mLpHz1sPc0VtU3WBs9MOSVCaBq1irHtMOcC
 DyzdJpCezfkowM+16o+w5hPszKFjSiwK2AL+OWKgd48UOrKjEQWQFk6HZBeM4FK7B2tP
 /4aJXMPy5iWs25do7PDS+VgFp7BCt/yzhJBg9u6s1Yl02mJcWRLFSprr/x0oAKeMBpLk
 O1pbYk0+d0vR+gxSb8ZLV8S3F++oAEswFF7XkVB4hy4QiWraSGmizuWOOY9UlA8VSz1T
 1KYWeAeNBXKuzVQSexXkm0NMYEyAEhxZ4WRSLpCBeq/qipFvFQAL8UOBbNQ0AFSvbXPc
 Vv6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796208804; x=1796813604;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=rPSEQksh8kYtMrk6+7SEQLgxKJ23DjGCJinhEXiVzl0=;
 b=14mAuCn905uVUqJvYqTw0sZLikuO6vIzrHYT6O+8f/kymXvgGi7/CZ1QMP3Dl+3Nzl
 o+8AlxCZyzPsbacqjPUgZ1tFHKC3Q0H2fw41Fm+2G8VsVaqjlTUX+bATaKq7h13+qtik
 6Z61ag+WlLgtSidMz06Zl98Zc3txkxNxeA49isoNOs4M6/dI7zkykwihLPCxrHAVnBNt
 dFyZka742uTKnj+5HJLF8lOoow/NBz8Vr8gkICTO8NLYNW6CBUVA+DzFN+9y1Cb2HMkJ
 oTxY94wGnPIFwtQgRIAiANUJ7XVWKXn8Dvb1CaehCl8GohRYirF15tKKvqGpXjIFyh5h
 iLGg==
X-Forwarded-Encrypted: i=1;
 AL+hErECT8qa9FnWnqLGAnjcWmgaNQCxI+YKGyr6nFipEF0r7S+EdnX0FJIPenLW3SnPhJw/4/azgK+0M7YAfJcO@lists.sourceforge.net
X-Gm-Message-State: APuU4Z+bEdB6NixBZjUwdYM7dMlQNhMYLlFhbUsUxWiFFI2164VhUHKE
 TCrZKO3vlQo9I/SuQH823mepi6V0V82U4eunyhL92QAcQzOX+DcntCKazYnKa43/HHQLGvhlXlK
 InO+lseyWq5tuze2SpToHVpesajHHT57zcopqt2mbzVzN9AmzCodappOcBWAMfQhIfdLB
X-Gm-Gg: AZFdTZco104k8vhfiNpRSecqfD0Sr0CYoOC0d0IgfrFw1RAoA57L4j3lhIiCfvus1Ik
 pRrQFLcEhh5c1SUlfJum4I1vWYtOLzXih8UZe3HIiYran4zWUrJ5IzkVs7XXgc7zd/HCJuJCTYp
 rplBHVV+z0hcAri9lKn5/FLQsp+9eg46uQeLjspcevfaAuywMZh5x5Mew3Kt6tbey3gIdngXfK+
 lDyIHdu/Gv8YAqVQ6oKdXe/UKvJPQ115AuckD6dtEwulFZKSlWsyCZBGy06nZJMkM7ATdT6h6gj
 0HCrbQfl9xrKBxZPOXO4SMRr/C292Ag9xjhCWCW1pD9rjunxMbDeBajGr5Rmg4OdOAptpX9rHLk
 0Yu74u9WTG8M4S/Z+OfD7A0mTAKPy7M3NQJVZyGLoq66QzF+ahFFyFgGebsfmiHRkMC9l/QbpIX
 cellqikczzfxDFZ16iY4KQ+AofaoLV8zXUmGcHMeHsBIGlA1a9q9rFiDDFYegW9u4XatPMt2ym0
 breN4BVxSq/fOyw8IQoSO9me86tDtA/bETT1SA/TEMj0C0gaTSBXfqj41IXIFO+Km09o+ko3bMC
 hDEjLK+oVXMsd/k8bGB/OhZjH3FUcvANQG8SkJ5pL6Rd53m3wNBtzdQTVGMnXRhBFOp455qGz4o
 Ro6ECz3hOt97+SIJWGUqgcPHXJaxuLjBQ2P9xC+hLFwL01QsopgeOevu0Tb8I1ate7evu4s7SW5
 lQu6spAm+PTsPQZIw=
X-Received: by 2002:a05:6000:4704:b0:4a8:5a5b:3b7d with SMTP id
 ffacd0b85a97d-4abb5eacf4fmr80177830f8f.56.1796208804212; 
 Wed, 02 Dec 2026 02:53:24 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf6804sm76431797f8f.10.2026.12.02.02.53.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 02:53:23 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 2 Dec 2026 10:53:22 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I8d424804372707a23fdc6fe77163cffabf72ea00
X-Gerrit-Change-Number: 2377
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2377?usp=email>
X-Gerrit-Commit: 04bb5c581e382bb4839c365c520f010b92285c40
X-Gerrit-Comment-Date: Wed, 2 Dec 2026 10:53:22 +0000
In-Reply-To: <gerrit.1796044369000.I8d424804372707a23fdc6fe77163cffabf72ea00@gerrit.openvpn.net>
References: <gerrit.1796044369000.I8d424804372707a23fdc6fe77163cffabf72ea00@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MDQ0MzY5MDAwLkk4ZDQyNDgwNDM3MjcwN2EyM2ZkYzZmZTc3MTYzY2ZmYWJmNzJlYTAwQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <bcc455027254e21a2d8ea5ede8a4d29f690dbc79-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xYhxq-000000007qV-3vYm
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
From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= via Openvpn-devel
 <openvpn-devel@lists.sourceforge.net>
Reply-To: razvanc@mailbox.org, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, antonio@mandelbit.com,
 gert@greenie.muc.de
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============1786191941074717807=="
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1786191941074717807==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="6v9oPRz5r8U="; charset=UTF-8

--6v9oPRz5r8U=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Gert Doering=2E

R=C4=
=83zvan Cojocaru has posted comments on this change by R=C4=83zvan Cojocaru=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2377?usp=3Demail )

Change=
 subject: multi: don't let compression corrupt queued broadcast packets
=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 2:

(=
1 comment)

Patchset:

PS2: 
> This is exactly what I'm doing, with 3 activ=
e clients=2E=2E=2E and this is what falls out of the ping=2E=2E=2E [=E2=80=
=A6]
LZO is the one variant that doesn't do the byte swap=2E =F0=9F=98=89

=
To reproduce, server and clients need one of the swap variants:

--compress=
 (stub, no argument)
--compress stub
--compress lz4 (not lz4-v2)



-- 
To =
view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2377?usp=3Demail
To =
unsubscribe, or for help writing mail filters, visit https://gerrit=2Eopenv=
pn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: =
openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I8d424804372707a23fdc6fe771=
63cffabf72ea00
Gerrit-Change-Number: 2377
Gerrit-PatchSet: 2
Gerrit-Owner: =
R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: Antonio Quart=
ulli <antonio@mandelbit=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@=
rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerr=
it-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Atten=
tion: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Attention: Gert Doer=
ing <gert@greenie=2Emuc=2Ede>
Gerrit-Comment-Date: Wed, 02 Dec 2026 10:53:2=
2 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: No
Comment-In-Reply-To: =
R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Comment-In-Reply-To: Gert Doer=
ing <gert@greenie=2Emuc=2Ede>

--6v9oPRz5r8U=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Gert Doering=2E </p>
<p>R=C4=83zvan Coj=
ocaru has posted comments on this change by R=C4=83zvan Cojocaru=2E</p><p><=
a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2377?usp=3Demail">View=
 Change</a></p><p>1 comment:</p><ul style=3D"list-style: none; padding: 0;"=
><li style=3D"margin: 0; padding: 0;"><p>Patchset:</p><ul style=3D"list-sty=
le: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p sty=
le=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/open=
vpn/+/2377?tab=3Dcomments&amp;usp=3Demail">Patch Set #2:</a> </p><p><blockq=
uote style=3D"border-left: 1px solid #aaa; margin: 10px 0; padding: 0 10px;=
">This is exactly what I&#39;m doing, with 3 active clients=2E=2E=2E and th=
is is what falls out of the ping=2E=2E=2E [=E2=80=A6]</blockquote></p><p cl=
ass=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">LZO =
is the one variant that doesn&#39;t do the byte swap=2E =F0=9F=98=89</p><p =
class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">To=
 reproduce, server and clients need one of the swap variants:</p><p class=
=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">--compr=
ess (stub, no argument)<br>--compress stub<br>--compress lz4 (not lz4-v2)</=
p></li></ul></li></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2377?usp=3Demail">change 2377</a>=2E To unsubscribe, or =
for help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2E=
net/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"htt=
p://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=
=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2377?usp=3Demail"/><meta itemprop=3D"nam=
e" content=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerr=
it-MessageType: comment </div>
<div style=3D"display:none"> Gerrit-Project:=
 openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<=
div style=3D"display:none"> Gerrit-Change-Id: I8d424804372707a23fdc6fe77163=
cffabf72ea00 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2377=
 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div style=
=3D"display:none"> Gerrit-Owner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Antonio Qua=
rtulli &lt;antonio@mandelbit=2Ecom&gt; </div>
<div style=3D"display:none"> =
Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<di=
v style=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt;gert@greenie=2E=
muc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &=
lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display=
:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; <=
/div>
<div style=3D"display:none"> Gerrit-Attention: Gert Doering &lt;gert@=
greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-D=
ate: Wed, 02 Dec 2026 10:53:22 +0000 </div>
<div style=3D"display:none"> Ge=
rrit-HasComments: Yes </div>
<div style=3D"display:none"> Gerrit-Has-Labels=
: No </div>
<div style=3D"display:none"> Comment-In-Reply-To: R=C4=83zvan C=
ojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> C=
omment-In-Reply-To: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>

</=
body></html>
--6v9oPRz5r8U=--


--===============1786191941074717807==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1786191941074717807==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1786191941074717807==--

