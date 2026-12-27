Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBCCD606A31A
	for <openvpn-devel@archiver.kernel.org>; Sun, 27 Dec 2026 02:27:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=I53+dlKP;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Bbb3U+VB;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Kk1VSVmF;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=e1Vmi+Ms
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=keZHH+jNC1gqZfQ6Abf2fQ2GVbhKTb3GI1Kufo2IpsM=; b=I53+dlKPuuEoBeFCH0oZ+w2mgA
	U/k41ROJowlHJB2yLi75nPCMFesZNtE8QWRDHrAxwfE8k07Qx6QFACLgEkzEAWaZVFxBRYpNCeHJk
	9yRlN/c3EgpDCYXp/p0LgLxpiFDCvzFGU+mGabPucuJOfIxMKNW7S6ydVRR4mTcelRUo=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xhdyf-0000000075F-4BUi;
	Sun, 27 Dec 2026 02:27:18 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xhdye-00000000759-2nTu
 for openvpn-devel@lists.sourceforge.net;
 Sun, 27 Dec 2026 02:27:16 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=K1LiXQyws1wYNixFL80vm20wgB7Aj450H2LOHGsq0Ek=; b=Bbb3U+VB3Syn4sevXBnTjfYwR4
 hTfLDHSOGqQoCJLiK2Wfcu2MxUBhI8lbHrrB+vRX9BKMz1EfBxeVeduy2UXkcjulXEE9EskPWLkP8
 x0OAwlkjo7QTvvbGqoY5VUl7UcrgvTT48SjseR+IWyyIVcp59XRrJBhHB4Zy7tRjcTBc=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=K1LiXQyws1wYNixFL80vm20wgB7Aj450H2LOHGsq0Ek=; b=Kk1VSVmFhib4WPmmbA5HcQ6LH5
 Xgq7yY+jWaHiE52A0StBZPd0GqGGuW9b3XpDPVc8tUMbKuIhTNT+4vMdsDs219Yg0KLgH+i2D07Qr
 /aVmnPMZwM+t2BIKjywa0+OFZYgzleUF1vs4UbUJyZjIG2hYxnpPqAk1uCeWuulIAs1k=;
Received: from mail-wr1-f51.google.com ([209.85.221.51])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xhdyc-0000000071H-21r4 for openvpn-devel@lists.sourceforge.net;
 Sun, 27 Dec 2026 02:27:15 +0000
Received: by mail-wr1-f51.google.com with SMTP id
 ffacd0b85a97d-4ed62c3bb67so2516156f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Sat, 26 Dec 2026 18:27:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798338428; x=1798943228; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=K1LiXQyws1wYNixFL80vm20wgB7Aj450H2LOHGsq0Ek=;
 b=e1Vmi+Ms8OUk1ejPs0qPNa8nx/rFFONiD6hzQdOYcGHryGbS7BmXC2gfTsyKO5cMPt
 bbGSHx9teL5gO9Xh1h1n3d5BK6wT1u43r72CoVua9Qcb9YrGB6N+HD+L+Pi6N2RgInXR
 yAqzxzj+dIu0+nAoMA8wDyIzuAdaYsutbntoXcQj8ngc/vVme6ecsQnSVYxzcYllgg+b
 bF9lYKpeUkiV9QGwTMPO857XASniFWG/DieZZeZzNUfKXAC8yHL+7TcAg9EKfStBd/kC
 +af6j/UhMZvq7z5kv8NO1nZGbGQmmIpo8f6hA/Kw22gPAgS3TGsrnBhTBaNsB+wG9qeb
 6E0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798338428; x=1798943228;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=K1LiXQyws1wYNixFL80vm20wgB7Aj450H2LOHGsq0Ek=;
 b=m7DPiesjS3qS5hZfYflREQlWx6b81P8T+bu2aS9waX68R5Dcl9Cu8rrl50in0cxsJc
 /PpU8PLRz86lRrQrXfdjxyy+HpoRDAMvsYHndZwx6NUNe5cArMEIF0jFEEjN/Auu8R6A
 UNa4ZP3a49XdHWthPnnk8/YUyvlM93DqoWkj9cNqUOkC8bdCEt5/WKqt/1LorIiEYnhm
 I30XkmM4ZmN73y0gkJLaMymuv+WBbNau/lVhKsOYgGfl8vP2PFFi5CmOuGwXqY96fJyx
 6hpGtbh/oQk5fkg+1QFnmHgIj4fo6lpgNrZ8Df6EJaBJr+AdTMIoybH8+Bv4RIwcJ5ol
 jMtA==
X-Forwarded-Encrypted: i=1;
 AL+hErHOzfAXGB6bjTyPVkb+6Vz8aRy5/91Ywk5JfkXp5UssSjcz02z6njUflBp6xEA7eXSelEwB5pTRUdBB4DK+@lists.sourceforge.net
X-Gm-Message-State: AB4q+uEBhfu+tCSZfIWb/cPCGw7MXIpfHh5uLQRHUMG21K3WYRx/Phgg
 hEFAdiAf955JFYQifHZdZfKx8uyM3npcUFRXT/sfTsxYRa8901wI5AIxKpou/6SIOkx3IC0b6zL
 /X+h72pJ1fPOHsMF8z1smjZltSbEPfGUDxNz2mrIlnmfyzAvL5wvrILl+guv4z1ejyC1b
X-Gm-Gg: AZFdTZclpPma/5rBLsplT8g4vsTkEQthaTbf8YZCu/58QT6WjLUHijjhClED6L9KN2N
 ZJGJ7zjxGD2fkMx9MoJMkm3WRV6W80i6E3Ru9fYUscae8uOw5IpKMv2d+lr1mSO0ySLAfEdQvcI
 322o1T5D73haVyH765uBOerYdBHdbmOX+ryf8H+QoF2Z2dc+GxebmyGmAhTdDs+70ogm7vy+P5Z
 ttsxDnHall2KmDYMOlz6FX7BZNafbPolD3ui51ZmR6XBETw6T3NkhqQoWyTczBfca5JMYvntYGO
 R5IVk+XvzI9KgGySLGWI670Q2HyGsJmxDWoKiSKidKMp5tcwXLdvSFXR2noZQbP2RtCxjFZkTNH
 HEwzFTEk2PmOEubUdDMVHBjpHqRbfZwYAEuc5uiyC7dnpik3PW8vytLz9Cz8UgxmV+xyj85Af9R
 wSDsiqDJwr1kzvQ17AC78FltKVmB2zG+ZkhjlqdRKtWOXTIDGD8hADqdZtowexvQ66oXpS4uBwS
 DJpO9d1dMZ0Uhjd4X0OpGsHLhl5EyS86jjjdaFLRJjZluG5ErekFYlQfLxXqvagEJdu8b7dz07r
 0C+w1uwaQBhKk50ZxZlLHED7jU+yrEZRLUwfPaAlRP6dTHMEQpLX2dkWh8b7c++1P1peVtSD56Z
 kwaDOUj7x+U3gpG4k9Ltam1CHFU4Tc9vbV+dfljhWqtx2q6TVZsuTKkRguc2aK7j6TWDW7zGUgv
 tyHhv9u5cDws/AGPFu6n66i4UzcX6crDIYaqXpMw==
X-Received: by 2002:a05:6000:1a86:b0:4ee:1de7:eb66 with SMTP id
 ffacd0b85a97d-4effbcc8690mr26877867f8f.27.1798338427804; 
 Sat, 26 Dec 2026 18:27:07 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f0e76c8086sm28975067f8f.55.2026.12.26.18.27.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 18:27:07 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?Camilo_Andr=C3=A9s_Mendoza_Pava_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 27 Dec 2026 02:27:06 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: Iaa4d83de0a18a871c188fd717ddb8825f8fdd119
X-Gerrit-Change-Number: 2493
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2493?usp=email>
X-Gerrit-Commit: f4de514121b53cdce4b5b06fa5572ccd76263038
X-Gerrit-Comment-Date: Sun, 27 Dec 2026 02:27:06 +0000
In-Reply-To: <gerrit.1798288143000.Iaa4d83de0a18a871c188fd717ddb8825f8fdd119@gerrit.openvpn.net>
References: <gerrit.1798288143000.Iaa4d83de0a18a871c188fd717ddb8825f8fdd119@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4Mjg4MTQzMDAwLklhYTRkODNkZTBhMThhODcxYzE4OGZkNzE3ZGRiODgyNWY4ZmRkMTE5QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <b535d952032d6b64aa76e7851d774f167b147f26-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xhdyc-0000000071H-21r4
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: init: do not
 overflow the remote index with "remote SKIP n"
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: =?UTF-8?Q?Camilo_Andr=C3=A9s_Mendoza_Pava_=28Code_Review=29?= via
 Openvpn-devel <openvpn-devel@lists.sourceforge.net>
Reply-To: camilomendoza.dev@outlook.com, arne-openvpn@rfc2549.org,
 selva.nair@gmail.com, openvpn-devel@lists.sourceforge.net
Cc: =?UTF-8?Q?Camilo_Andr=C3=A9s_Mendoza_Pava_=28Code_Review=29?=
 <gerrit@openvpn.net>, openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============6457334914105773177=="
X-Spam-Status: No, score=-3.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6457334914105773177==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="qerl6LG5L3Y="; charset=UTF-8

--qerl6LG5L3Y=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Selva Nair=2E

Camilo A=
ndr=C3=A9s Mendoza Pava has posted comments on this change by Camilo Andr=
=C3=A9s Mendoza Pava=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2493?u=
sp=3Demail )

Change subject: init: do not overflow the remote index with "=
remote SKIP n"
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=



Patch Set 3:

Thanks, that is better: a large count now wraps around the=
 list like any other=2E Patch set 3 uses your form=2E

With four remotes, "=
remote SKIP 2" followed by "remote SKIP 2147483647" now offers the second r=
emote instead of crashing=2E I also compared it with the old code for lists=
 of 1 to 64 remotes, with counts from 1 to 200 and the 200 below INT_MAX: t=
he result is the same wherever the old sum did not overflow=2E


-- 
To vie=
w, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2493?usp=3Demail
To uns=
ubscribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=
=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: op=
envpn
Gerrit-Branch: master
Gerrit-Change-Id: Iaa4d83de0a18a871c188fd717ddb=
8825f8fdd119
Gerrit-Change-Number: 2493
Gerrit-PatchSet: 3
Gerrit-Owner: Ca=
milo Andr=C3=A9s Mendoza Pava <camilomendoza=2Edev@outlook=2Ecom>
Gerrit-Re=
viewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Selva Na=
ir <selva=2Enair@gmail=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=
=2Esourceforge=2Enet>
Gerrit-Attention: Selva Nair <selva=2Enair@gmail=2Eco=
m>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comme=
nt-Date: Sun, 27 Dec 2026 02:27:06 +0000
Gerrit-HasComments: No
Gerrit-Has-=
Labels: No

--qerl6LG5L3Y=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Selva Nair=2E </p>
<p>Camilo Andr=C3=A9=
s Mendoza Pava has posted comments on this change by Camilo Andr=C3=A9s Men=
doza Pava=2E</p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wr=
ap: break-word;">Thanks, that is better: a large count now wraps around the=
 list like any other=2E Patch set 3 uses your form=2E</p><p class=3D"blocks=
" style=3D"white-space: pre-wrap; word-wrap: break-word;">With four remotes=
, &quot;remote SKIP 2&quot; followed by &quot;remote SKIP 2147483647&quot; =
now offers the second remote instead of crashing=2E I also compared it with=
 the old code for lists of 1 to 64 remotes, with counts from 1 to 200 and t=
he 200 below INT_MAX: the result is the same wherever the old sum did not o=
verflow=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2493=
?usp=3Demail">View Change</a></p><ul style=3D"list-style: none; padding: 0;=
"></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvp=
n/+/2493?usp=3Demail">change 2493</a>=2E To unsubscribe, or for help writin=
g mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?us=
p=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eor=
g/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://schem=
a=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2493?usp=3Demail"/><meta itemprop=3D"name" content=3D"Vi=
ew Change"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: =
comment </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
=
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"dis=
play:none"> Gerrit-Change-Id: Iaa4d83de0a18a871c188fd717ddb8825f8fdd119 </d=
iv>
<div style=3D"display:none"> Gerrit-Change-Number: 2493 </div>
<div sty=
le=3D"display:none"> Gerrit-PatchSet: 3 </div>
<div style=3D"display:none">=
 Gerrit-Owner: Camilo Andr=C3=A9s Mendoza Pava &lt;camilomendoza=2Edev@outl=
ook=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Sch=
wabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none">=
 Gerrit-Reviewer: Selva Nair &lt;selva=2Enair@gmail=2Ecom&gt; </div>
<div s=
tyle=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Es=
ourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: =
Selva Nair &lt;selva=2Enair@gmail=2Ecom&gt; </div>
<div style=3D"display:no=
ne"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </di=
v>
<div style=3D"display:none"> Gerrit-Comment-Date: Sun, 27 Dec 2026 02:27=
:06 +0000 </div>
<div style=3D"display:none"> Gerrit-HasComments: No </div>=

<div style=3D"display:none"> Gerrit-Has-Labels: No </div>

</body></html>
--qerl6LG5L3Y=--


--===============6457334914105773177==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6457334914105773177==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6457334914105773177==--

