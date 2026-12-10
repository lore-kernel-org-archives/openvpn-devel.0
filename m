Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBB92606A329
	for <openvpn-devel@archiver.kernel.org>; Thu, 10 Dec 2026 22:00:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=OQW/KA8t;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=R0l3GBpi;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=IcncQrZw;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=AqKFUxmf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4SDu/ku13LtaQgwtmch80Ap9004sl4q+Go6epDG3FxE=; b=OQW/KA8tFpzxjIYXcQysK+X+Pn
	hlGHk8QKFlx+eQAaHf0VsthFV2VG/cOKXaFKzuGDgoQgIC3/RdkcPUXd/WhN0MuBGhQ0HHwOCjGVk
	McTe2DitLi+rsjEnqWnHVRXoJA+XicCR6QMLHelKDhy/egCqfASMPMtV+3VjuaRilfFk=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xbmBF-000000000Ch-3BpQ;
	Thu, 10 Dec 2026 22:00:01 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xbmBE-000000000CT-0VZT
 for openvpn-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 22:00:00 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=TROq54eVhANPL7UayYQLK0AY90UXFLTwNAmtIkHyVRQ=; b=R0l3GBpiB1JpYXBOsJoxQa9kY9
 bJV7WTi8HHAnki+AZoKldyShMseT05uO5QWAfxlxtmwZk3x/mjgOnXfjMd/DKomvfWR0a5aBu7rtJ
 GM9OBiKnFxwwnG8RqNZ3izowAIa8xGA+QMRmbaMBGLrb0lTlz4ehOAvA6S3C/E6yuCJw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=TROq54eVhANPL7UayYQLK0AY90UXFLTwNAmtIkHyVRQ=; b=IcncQrZw4bgUmykPIqOealgFo/
 /MimEfQOO/QFLpJCibt4as69MFssK1wnPqHtsDsSWH2r7upC9oWiPE6ru+N+vqdl1JR8T0F5VdbZt
 oa0OoYzUR1d12zMl0N39PAbhQQFSQ0bQ4luyWncSKgqQCY2e1/+tE3pDkJDYA8nh6PuI=;
Received: from mail-lj1-f172.google.com ([209.85.208.172])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xbmBC-0000000076B-35vm for openvpn-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 22:00:00 +0000
Received: by mail-lj1-f172.google.com with SMTP id
 38308e7fff4ca-3b023d545d6so2468931fa.3
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 10 Dec 2026 13:59:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796939992; x=1797544792; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=TROq54eVhANPL7UayYQLK0AY90UXFLTwNAmtIkHyVRQ=;
 b=AqKFUxmfmI6L17g3I9DEag4TWqbUUsPE5BApKZirVdj8kWZJt0rgdCjNePSUZJkFkv
 bw0BmrbIWMj41uh4v5tpXWxJrWpRM/lTRKpJ9+66tQThrMBJ7Q6CrtnkGWLss7I4Zy/I
 tCf3BqQBw46H2ZoZkgSYmmL49S6Gfv+4V0n4/H44eifqd0ZkfXBWJD1NGna65Lk5QLvU
 Ucs9D3ZIsoO30xyAj5rW9bJFnTgDVmTXC/bmu77vkHR31hlCjQpEeoUNHfsrX6GD2u2N
 DnnTkhLKYrX8BVPjST3GDpbX/lP/ZjN6fMRAEfvVhJGwnR7T80TKPWReE9ochEFwioKg
 IfYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796939992; x=1797544792;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=TROq54eVhANPL7UayYQLK0AY90UXFLTwNAmtIkHyVRQ=;
 b=SPzJhWJCqg/IjniW+DqYw6ut03mcCJR03sj/s27W+byVtz+6uBcz52YzWuymIUxbNw
 gFK/9USGn/iUM18iw2rMFxAMNq73GCxRIC8yLbQsQNN3PyjotVdr3T8xXKFJUYfc1qvO
 xL/FWN8OFZl2aFMRI+piam8Z+JnTiwdH1e/i8Yw8JfrZIQofMhsELCiO3AF0LAy8Bl1/
 I+Ex1DU4CSciS9faMzl3dGDHtf0ygiOAICN7jndabheG4wIyu+wuQbY22kD43yzLY/ei
 jPO29Gg1Jjdmpb69myKC28H5ajrx/WFR7Z8oJTv5bIApYfd2Ebt8YwgF8oLz7Vqs6DrT
 QVKQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFr2GzZdobYJDwVzKCoaEM5DbK6hUMKz6No+nxeGKPteOHCm9qCsrIafHgob6fXyo6mzQDF8KRRRi2Cg6gm@lists.sourceforge.net
X-Gm-Message-State: AB4q+uF/5oe9CZtXomwF/IZ9jQ8xizm5vxf0YAZikMAkS8HGSuYAWlxt
 ZYArAQvO6dCvhfewlKOYX+ABCOMLAC+oQrUgAJMonWjNkKJ0B+Z8fKpFjES27qp7L/bB6TXNqYQ
 huXUCYxTdtOzsrJTczIqICnz8qGZplnzcSxYhxqJ7mN7LIw881zxPbYISXdf8L36cFbH+WNAaEb
 KKrAWVVA==
X-Gm-Gg: AZFdTZcXdVD3UHZwFtDGfudpuX0wNLhKuWgW9Kyif5/fQhsROUXM0mxz58eoQgff+JW
 c59VzDAnqk9b//y+59K87vHu1vTeplijQ1hXF7JP/EsBNr5wv1kQh/9258Zxc0bcjleM44DSC5M
 QCFo6WZmezHeCb/yMjcNcgUHZ5cnzEpupYTQBDU0a0LH/Kgai3L/AQopl9ANEEd4vTKRQK8rlzi
 VEh2nYzNZxgnM+jDm8XrmRbJ8RWO7lpQpVZnNQEcGLGnvySjGqXH5YEdU7MP2BY6jArVWMe0/JM
 MWlpDBKozu2HQH8C1RSObH3/U0Lc/VJbnXjO5h2fEaO3ewIs+orIs61uL3sG5fZBFlUmi7OFUWR
 QH/lHt/unm31XJcUxdJs0Jo3058Eb0A/zMfbh5cYjIvME8DWMNnzBNhzC7MxPRwATAxnpd3ta/6
 eInYMi0hmJ3uygtYGOuIkqXs6L6VUWE0EGujfU5HdBth8uSHLhwew+I/K9xJ7DxJRyKRDZ9XYWw
 iI0bIIscyHqtZnTcNwtTlbRqENAdBdhaMTiOmgwdQBgBBtSJVWNKb8qtvzA3TPMAtC5b7liOOYV
 dogklqCVPZHfaDnvVCeowtf7lHtTvrO8S/FQilo6ecf2RJY6LaLm88wjqUR7UTCZH4GnQpIy0WI
 Utg3qJHIVEmC2Ub8qXiZBG/ChH8S06M5tuvDv8+fp76bMlEL784AlwN2ZtB+4wkPeKteLDaGmqd
 QjviM3XWUvL1NgHgIq
X-Received: by 2002:adf:ff90:0:b0:4a3:8b21:51c1 with SMTP id
 ffacd0b85a97d-4e33f9d22e2mr602165f8f.53.1796938234851; 
 Thu, 10 Dec 2026 13:30:34 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e34243cae4sm1103450f8f.36.2026.12.10.13.30.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 13:30:34 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 10 Dec 2026 21:30:32 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I950417b78593c5a04d94112e22cae21419bdc425
X-Gerrit-Change-Number: 2392
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2392?usp=email>
X-Gerrit-Commit: de1dd87b7ca182beb481583af77056239af81c3b
X-Gerrit-Comment-Date: Thu, 10 Dec 2026 21:30:32 +0000
In-Reply-To: <gerrit.1796223614000.I950417b78593c5a04d94112e22cae21419bdc425@gerrit.openvpn.net>
References: <gerrit.1796223614000.I950417b78593c5a04d94112e22cae21419bdc425@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MjIzNjE0MDAwLkk5NTA0MTdiNzg1OTNjNWEwNGQ5NDExMmUyMmNhZTIxNDE5YmRjNDI1QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <dac90bb8e3088fc7b696b4da3d2e8ea79a907bed-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 2.0 (++)
X-Headers-End: 1xbmBC-0000000076B-35vm
Subject: [Openvpn-devel] [M] Change in openvpn[master]: event: clean up
 function po_wait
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
Reply-To: frank@lichtenheld.com, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Frank Lichtenheld \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============7220862663506513246=="
X-Spam-Status: No, score=-1.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7220862663506513246==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="A3YSG9bYTuM="; charset=UTF-8

--A3YSG9bYTuM=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E=


Frank Lichtenheld has posted comments on this change by Frank Lichtenheld=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2392?usp=3Demail )

Change=
 subject: event: clean up function po_wait
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 2:

(2 comments)

File src/openv=
pn/event=2Ec:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2392/comment/1ad7=
e87a_701407b7?usp=3Demail :
PS1, Line 842:     if (stat < 0)
> Should this =
be `if (stat <=3D 0)`? That would keep the early return equivalent to the o=
ld code=2E
Done


https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2392/comment/7=
30a42c4_5766e566?usp=3Demail :
PS1, Line 873:                 pfdp->revents=
, pfdp->fd);
> `revents` is a `short`, so it gets promoted to `int`, but AF=
AICT `%x` expects `unsigned int`, so `-W [=E2=80=A6]
Done



-- 
To view, v=
isit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2392?usp=3Demail
To unsubsc=
ribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Ene=
t/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: openvpn=

Gerrit-Branch: master
Gerrit-Change-Id: I950417b78593c5a04d94112e22cae2141=
9bdc425
Gerrit-Change-Number: 2392
Gerrit-PatchSet: 2
Gerrit-Owner: Frank L=
ichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-op=
envpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=
=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
=
Gerrit-Attention: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Atten=
tion: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Thu, 1=
0 Dec 2026 21:30:32 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: No
Com=
ment-In-Reply-To: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>

--A3YSG9bYTuM=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E </p>
<p>Frank L=
ichtenheld has posted comments on this change by Frank Lichtenheld=2E</p><p=
><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2392?usp=3Demail">Vi=
ew Change</a></p><p>2 comments:</p><ul style=3D"list-style: none; padding: =
0;"><li style=3D"margin: 0; padding: 0;"><p>File src/openvpn/event=2Ec:</p>=
<ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding=
: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2392/comment/1ad7e87a_701407b7?usp=3Demail">Pa=
tch Set #1, Line 842:</a> <code style=3D"font-family:monospace,monospace"> =
   if (stat &lt; 0)</code></p><p><blockquote style=3D"border-left: 1px soli=
d #aaa; margin: 10px 0; padding: 0 10px;">Should this be `if (stat &lt;=3D =
0)`? That would keep the early return equivalent to the old code=2E</blockq=
uote></p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: bre=
ak-word;">Done</p></li><li style=3D"margin: 0; padding: 0 0 0 16px;"><p sty=
le=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/open=
vpn/+/2392/comment/730a42c4_5766e566?usp=3Demail">Patch Set #1, Line 873:</=
a> <code style=3D"font-family:monospace,monospace">                pfdp-&gt=
;revents, pfdp-&gt;fd);</code></p><p><blockquote style=3D"border-left: 1px =
solid #aaa; margin: 10px 0; padding: 0 10px;">`revents` is a `short`, so it=
 gets promoted to `int`, but AFAICT `%x` expects `unsigned int`, so `-W [=
=E2=80=A6]</blockquote></p><p class=3D"blocks" style=3D"white-space: pre-wr=
ap; word-wrap: break-word;">Done</p></li></ul></li></ul><p>To view, visit <=
a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2392?usp=3Demail">chan=
ge 2392</a>=2E To unsubscribe, or for help writing mail filters, visit <a h=
ref=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E=
</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div items=
cope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link =
itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2392?us=
p=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

=
<div style=3D"display:none"> Gerrit-MessageType: comment </div>
<div style=
=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:non=
e"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change=
-Id: I950417b78593c5a04d94112e22cae21419bdc425 </div>
<div style=3D"display=
:none"> Gerrit-Change-Number: 2392 </div>
<div style=3D"display:none"> Gerr=
it-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-Owner: Frank Lich=
tenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none">=
 Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<d=
iv style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvan=
c@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-=
devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"=
display:none"> Gerrit-Attention: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwa=
be &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> G=
errit-Comment-Date: Thu, 10 Dec 2026 21:30:32 +0000 </div>
<div style=3D"di=
splay:none"> Gerrit-HasComments: Yes </div>
<div style=3D"display:none"> Ge=
rrit-Has-Labels: No </div>
<div style=3D"display:none"> Comment-In-Reply-To=
: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>

</body></html>
--A3YSG9bYTuM=--


--===============7220862663506513246==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7220862663506513246==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7220862663506513246==--

