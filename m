Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0B04606A31A
	for <openvpn-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:22:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Y4bgetQf;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=h1ZQt/0m;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Lezom296;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=BkhQrQoD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=c4rnPPqbRQT5Caa0oAmTfGNRJ7ANE78xHrtm7d751Hw=; b=Y4bgetQfgW+pkebyHCpvj3Se/T
	1xsOKixfFE80KuGJE1+X/wxzDMx90CIqcITWk9VYyYKrsAQClxEIAN8MV1yvqkVBZa1ZFN7YCoHkc
	Yaak0bHFgkm3khu3hrpsMEWpl66LrNfZna3ZWmQxDhxAQrKz6R59zJ+f6H1Ln+iyWbIg=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYhU0-000000007Gi-2BgD;
	Wed, 02 Dec 2026 10:22:40 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xYhTz-000000007GY-2Goo
 for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 10:22:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=IEp0lqySkglKLT2A3+bwtmGwK+3Q9DtelQ4xB5TdLlA=; b=h1ZQt/0m0Y+mVkQiZT6NxHcJy4
 zcit6VKnpalAjhMSxBDIsYtr2Dek8y4Vjw9Few8SKieyD2M3ZWgLCmyogKE3NKDJXmiWcoO0+Urg2
 mwEktJzrshpLMyHaoUisZLguLaI1JhwfpCnGIQm9ZvM+pACRKMC1M/ryVfYuK+gW2Jdg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=IEp0lqySkglKLT2A3+bwtmGwK+3Q9DtelQ4xB5TdLlA=; b=Lezom296BYy6hOFMUfrd7S1WSh
 4H4meiyr3CI9H5HjTeFXkqkQInzeM+xgYcGww0ufzYJxrAawH+JIibu3V0jE3pi7Azfq0A3FT/Hkv
 mCY6CxPqr1BIUDmXZ8jEIr9S9ktOE6sBHXXYC3r1qZYk6hBJ2oI+koUJ9ltptVRfxmCk=;
Received: from mail-wr1-f50.google.com ([209.85.221.50])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYhTy-000000004dO-3M4d for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 10:22:39 +0000
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-4a42b34e930so11404669f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 02 Dec 2026 02:22:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796206952; x=1796811752; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=IEp0lqySkglKLT2A3+bwtmGwK+3Q9DtelQ4xB5TdLlA=;
 b=BkhQrQoDt2fKPlYlarkT7ypxQzaf/hjL47q5yHdM3aR3PfkB2EwHs9EHQw6clxPFgK
 6a4E1+OLbO+rqsc+RUA3T/N2C5VoHmRRiDJ6L2PSi7wRq1HLoXVSM2zVup+5+9yOGLtI
 Cikpax4E8NZSOyqWM8a1AG3CKb0ne0yZoNWAhn4NsdChZG4LtInuQSZidDfsKBiUqi+9
 GYehxIbJ4QXNZ0vHPZGjCbQKA+e+BWXjMscFDSq4Js4TjH0zqxVvUUlLJ5CozQp6wq2T
 bc2eidzQupD4m+aQcgGNKKK6VS30PZ7NrVlv6gq/cyax00d4k8Uhf2A1tfdaBu2ueEh1
 +cgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796206952; x=1796811752;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=IEp0lqySkglKLT2A3+bwtmGwK+3Q9DtelQ4xB5TdLlA=;
 b=r2bWFpVyU3DX4/hvRzOsla+t9VuCYPWKL483+Air+sCHMQXSzS/+kuN/iAvSJaCTz6
 hlgwzt4xZof2eQvGjM7odUWspDB12JQ9I0PgnEygk9ak92AD4L6WkiTnUB4BfWe9pLXl
 TUbC2hT6Ty0HRmslPq2rjbnfWbeW4rnvnU4qttxeNPGpQyT/F/bqrYWy4vuOU0xyfWEZ
 TdA3G9MIPclkM7gR2ILL22gxhqwpW+5Rf+XcFGtkxbTzqsCedwGqfIBsfgtoZh58+W+O
 wjtMz2AKGn1EYkdEy+yRKRvd0RPuA1TGyHlAhlK9O/V2dKhKo4b6cWXK1dnSfTR3wdkh
 x9yA==
X-Forwarded-Encrypted: i=1;
 AL+hErGFI0BbyxRrbCJ5UjOM0yREdU01w5W1se5y0bwuf/OfK/+3ddMkCfn5jANLuacz6NpO7uFuwBYB38TsNU1A@lists.sourceforge.net
X-Gm-Message-State: APuU4Z8EChddmGJx6GC1xmcwGVH0GuZcyvVxutQtNQ9ajuOWCm6xT9oB
 19dne/TAViCa0nra/VHzJt3YS0C3/rvB5tMusVDUSosqES7EOzsWqpfYJMWFKYEVMGpDL4rFuJx
 KQQgzzBaOncAcZ/fRCWmyx9UrURyh+7uASDpAXFHdQDFBDyKGX1BtwT7oaBZ8lr6IVmbs7DWvjz
 BM7BCVaQ==
X-Gm-Gg: AZFdTZfLSEy7LVt3sYRjr+uoI1NkblnXP/atZao2LwryCRqy2iUsfYpVRn7UzjSRnCz
 domsUhshKGE9be2BBXynzvQMmostUhVD1uLpnegqhXXc58jpRcum1iDeeXOXQGxKn/EYZEp7nMB
 W2xfhILZGcIDzzyIl8gE8YgBb4Qp7+pgI82zt0EgjWVj4exPdMnJ3MENdLZG+rzAHphFPYvPiqn
 ERokc+i0ouIuN0tfxL2ke0T6oflfWx4QfS3+KX6cLnz1CJfUrpDyODAbHlbTkfqutNWHerCPqXT
 PrglIsU6gnxzltaiQSHJlXEHdMMCvUoL+BUsSM/ICWHrpHjiUuo90dBXcDJOUM6dvdKZ5+uUanp
 C2jYiCoTaYmwGR8tzFfEsb6z8Yz5TTg1XPTWXf9n2sUyRwggTwsFS+0AlKmJ+294jG6OCoMFmE4
 W4PFrLNt+82IGw7hURva7nL5Lu8LA37B4uR2GskquR3EOS0Le4QKexahx+TRGpYNxGSgEuVoRvU
 wz8W9XKLUevP004+OsW/z9Wq5BBovpt5XWqef9Fb1/hnjEKImuQXbmgkkIvvD5jK42OfT7uWHUL
 9kYe4l4diOlcN9Ckai0WE8bVuCeme089c++y/cSb8zpAZy+y4laVJoIOuCEAzHdNdMIlmRtYNxi
 Wp2hUk0yBMcl2CEwJKnjj+D/FpUHspxBcSQfd9rbft20RBXwU6Hzj+m0VndBwskrhlusdFZ0x4E
 3XXxO/LgxEWd8cVg==
X-Received: by 2002:a05:6000:2506:b0:48d:ba3b:af36 with SMTP id
 ffacd0b85a97d-4abb47b0f64mr91797217f8f.37.1796206952015; 
 Wed, 02 Dec 2026 02:22:32 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf6804sm76255853f8f.10.2026.12.02.02.22.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 02:22:31 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 2 Dec 2026 10:22:30 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I8d424804372707a23fdc6fe77163cffabf72ea00
X-Gerrit-Change-Number: 2377
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2377?usp=email>
X-Gerrit-Commit: 04bb5c581e382bb4839c365c520f010b92285c40
X-Gerrit-Comment-Date: Wed, 2 Dec 2026 10:22:30 +0000
In-Reply-To: <gerrit.1796044369000.I8d424804372707a23fdc6fe77163cffabf72ea00@gerrit.openvpn.net>
References: <gerrit.1796044369000.I8d424804372707a23fdc6fe77163cffabf72ea00@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MDQ0MzY5MDAwLkk4ZDQyNDgwNDM3MjcwN2EyM2ZkYzZmZTc3MTYzY2ZmYWJmNzJlYTAwQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <cf8698486f4e290aca2afef643385f1a4c441cbc-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xYhTy-000000004dO-3M4d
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
Content-Type: multipart/mixed; boundary="===============7978151165890243290=="
X-Spam-Status: No, score=-2.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7978151165890243290==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="CrMF5r9DhTw="; charset=UTF-8

--CrMF5r9DhTw=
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


Patch Set 2:

(=
1 comment)

Patchset:

PS2: 
> Postponing this for a moment=2E [=E2=80=A6]
=
tun/topology subnet/active "comp-lzo"/client-to-client



-- 
To view, visi=
t https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2377?usp=3Demail
To unsubscrib=
e, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/s=
ettings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: openvpn
Ge=
rrit-Branch: master
Gerrit-Change-Id: I8d424804372707a23fdc6fe77163cffabf72=
ea00
Gerrit-Change-Number: 2377
Gerrit-PatchSet: 2
Gerrit-Owner: R=C4=83zva=
n Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: Antonio Quartulli <anto=
nio@mandelbit=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2E=
org>
Gerrit-Reviewer: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-CC: ope=
nvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: R=C4=
=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Attention: Arne Schwabe <ar=
ne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Wed, 02 Dec 2026 10:22:30 +0=
000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: No
Comment-In-Reply-To: Gert=
 Doering <gert@greenie=2Emuc=2Ede>

--CrMF5r9DhTw=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E </p>
<p>Gert Do=
ering has posted comments on this change by R=C4=83zvan Cojocaru=2E</p><p><=
a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2377?usp=3Demail">View=
 Change</a></p><p>1 comment:</p><ul style=3D"list-style: none; padding: 0;"=
><li style=3D"margin: 0; padding: 0;"><p>Patchset:</p><ul style=3D"list-sty=
le: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p sty=
le=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/open=
vpn/+/2377?tab=3Dcomments&amp;usp=3Demail">Patch Set #2:</a> </p><p><blockq=
uote style=3D"border-left: 1px solid #aaa; margin: 10px 0; padding: 0 10px;=
">Postponing this for a moment=2E [=E2=80=A6]</blockquote></p><p class=3D"b=
locks" style=3D"white-space: pre-wrap; word-wrap: break-word;">tun/topology=
 subnet/active &quot;comp-lzo&quot;/client-to-client</p></li></ul></li></ul=
><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/23=
77?usp=3Demail">change 2377</a>=2E To unsubscribe, or for help writing mail=
 filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Dem=
ail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/Emai=
lMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eor=
g/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet=
/c/openvpn/+/2377?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Cha=
nge"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: commen=
t </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div s=
tyle=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:n=
one"> Gerrit-Change-Id: I8d424804372707a23fdc6fe77163cffabf72ea00 </div>
<d=
iv style=3D"display:none"> Gerrit-Change-Number: 2377 </div>
<div style=3D"=
display:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"display:none"> Gerri=
t-Owner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div sty=
le=3D"display:none"> Gerrit-Reviewer: Antonio Quartulli &lt;antonio@mandelb=
it=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schw=
abe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> =
Gerrit-Reviewer: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div s=
tyle=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Es=
ourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: =
R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"dis=
play:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&g=
t; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: Wed, 02 Dec 202=
6 10:22:30 +0000 </div>
<div style=3D"display:none"> Gerrit-HasComments: Ye=
s </div>
<div style=3D"display:none"> Gerrit-Has-Labels: No </div>
<div sty=
le=3D"display:none"> Comment-In-Reply-To: Gert Doering &lt;gert@greenie=2Em=
uc=2Ede&gt; </div>

</body></html>
--CrMF5r9DhTw=--


--===============7978151165890243290==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7978151165890243290==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7978151165890243290==--

