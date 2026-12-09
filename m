Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65621606A31D
	for <openvpn-devel@archiver.kernel.org>; Wed,  9 Dec 2026 10:04:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=M6vK3wt/;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=ikisCPqF;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=NfFfWiLo;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=JBMwCu3y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EqKRhCpQJ3OvBjv9yOva/OpIAEdFm5y/TAXoHn1GNfI=; b=M6vK3wt/jsCuELupxlCxgQIvJH
	oknfFAMpx9blquYzR1eC8c7KghjeTdUuARNbkAg5JnbXyBmPSdr/xk7eyHkpwOe52pBCHQIACQZ9o
	mCUUQXBZqIFMhC1kKAEkgCVbc7hLQaSjN7NEgd/tSgwDVsVv5iivROJaOicTegqOF6gY=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xbEWz-000000002HU-3FVi;
	Wed, 09 Dec 2026 10:04:13 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xbEWi-000000002Gy-0WE3
 for openvpn-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 10:03:56 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=oRFT/vKB9VDfCqEhUTP+/yHhcd64xNEwxPUYGVgRDRo=; b=ikisCPqFayDkXrxUGfYCkoLOTz
 7urrmDSRtjjictVaDiTUN+vqDTa826pGpnEBsKWcDGQ1d5U8QZI/qwAZPsm+TlOTMDH7Ysoz5355n
 6TetnmyE+yQGrXNIJbHKH5rUkLewpbJE0Uvyu989/nL0suBBrDSdmcskPUCvODfdwtRg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=oRFT/vKB9VDfCqEhUTP+/yHhcd64xNEwxPUYGVgRDRo=; b=NfFfWiLoXLNLWniDcoPYsXq+un
 18EpVZuZUjQ8bC/J/O52mbSUlQ46uTrfAqtpMOZ/AktviLNIl68jEBFAHXYd25tPs1wNJpfXDVLSq
 diFgaenwx0FTKkC1jWhgapyVjTg34SqBF3Z5Ou9cRwY7TSojAQ1bzGyZOfHmebeb8dRU=;
Received: from mail-wm1-f41.google.com ([209.85.128.41])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xbEWc-000000008Ig-1YRK for openvpn-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 10:03:52 +0000
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4bb6057b333so3317825e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 09 Dec 2026 02:03:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796810624; x=1797415424; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=oRFT/vKB9VDfCqEhUTP+/yHhcd64xNEwxPUYGVgRDRo=;
 b=JBMwCu3yh8E3pErPX3V4QwhEdEOqAnR8YNTnSTBRA4nVnZBPx4aGl7SOWWP3XtuGhN
 knvSlPnHmj257ns1saTlhbKBht7/06xpdK6/RvrhD/3EpTBu6+YB8FKBSSxuvQdXjQIK
 Ji9eM93BKSRatQi4DkobDcTeQPU2EuNZ90ylzHYTVrr5iZ+/UexEYOgXpa0OiYLpV4Yr
 opOUcR0KztAl1FhF97KndUs/6gLIOD9Y/9cm+sgfpHkg8d56b2vPHuk3yuxliXPdS7XQ
 9Cxw5zKWhdirNoEvVygPWe1Pi8oatPPBP1wg7dksHcsQdl5W2gBM89sG/6rVGp6S1cW0
 aUaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796810624; x=1797415424;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=oRFT/vKB9VDfCqEhUTP+/yHhcd64xNEwxPUYGVgRDRo=;
 b=QAcwOoQjZ2CMMgvX238pJZtj0ICOaUfchAHKUCai575sKmew4ji1IJjNXHPUuTRDeR
 qmiATW8AHPYmx8fGVpN4OTbllmQp40KyT08VoVgPkslMACp5IIrkZdSptYuZDZKRB46S
 DoHzvLy8oPlsFqQD9hV5Hw2vEJzqnuYK95mEObnnrtDjltBVEU6Ej1YArT/0VLapPeTZ
 x43Dg1r2QCfCaNFr7LvequpBtKoU/gwggL/tKavghSfu6RqkBlBIdHePeoesAr12tO59
 SxgunNo3at3/xYNaLY9uusAS5tmg06vcAkbiZyD9Ont7pUbJ+u7elMieTrt79L48w2BF
 ayog==
X-Forwarded-Encrypted: i=1;
 AL+hErGIfvjRtsi17Qa8uphY5VIHtFw/VAwoQv/c/uavXas5aFtpZcDxdya10SzvWztnb2Jzc6PKnIe49iuIYq0F@lists.sourceforge.net
X-Gm-Message-State: APuU4Z93huP2/ePf46KwncTBb/whUTChutkBKI32Ms7z0h5Ji5MpSNIe
 6QVijGM4MxIx24H7FXzi3nrX/v9kOHHaDQ8rRLcxck1dQdhg+m0PDnE3JZapHrKhTQlpRTuZ1Tt
 m5k11bBvKGETNEe4laNx06hKSGFRL3kOIKpN200pXMzjWp4PQvzWT1z713G+wKzLcrSM2vmUg/U
 Jjo0cNhw==
X-Gm-Gg: AZFdTZfUy/VpHiCXFkn2/gpPVjkaAfN36xdDCE0qc1F3MYf4n4BwvkcdcZL3zTr8jcd
 0+8cWhAaKTR5uv/jKMifgW+bW2p9kfkwIdewIWtt/wqcWvV+trSmXa/fq2sL6YJC2CZm7dYdRNO
 wxoOBzfNdLJifdhPng2DacCdaKFPUWOJmcFKPMBdgCyYWZIanQLv6Yvz4V3J7JQ/NwowZaEXtOq
 B6cm7kXgo8G8q4PoMp2lxNw5ivI6oTtutcvgu9Qj/FNuBxIuuEc+sYugEy6t+R+gLV6zXFIUdvf
 mJpu834muaY9OxrhUPNdUiKXfhRKnTaafox61Zj+Xse2TWKYikHh93hu+ceCEOE4EU5p0ljZOSs
 hlY0m8PZSdwUuuyWGHrTRdrKb1lun4FNau0gg3y1qysUBkwkGeqCeQTRVuLfmCCNUQy1uzxrNOL
 qWETZDGUP03slm9fj43v1Vxevm9qaph9AYN4Oond8nZ3gdDXmKEKkcIQ22DsRBNlXFSD+kxST+R
 EoooSfp13mgTjlbz36f9jIxpY4cbskdYD6yconoLgvnQDjwWHc1BFFrQpuxL/axnNnBgzwubXDT
 2L2kX/OlSgDxb0Y/mf12GQ54JTDMOu3W6Spe0qxHtzoWHi4qXd3/InGBQM7/CNnSkRQgouRveaV
 rv8+a/cvKJal8uyylBYvZYxABCCkUzcrMsmqMoPS90VfZc3x3xem++VSM6xyt/pVbv3Di9ZqfUM
 MLbYt9IGUfOdt6pQ==
X-Received: by 2002:a05:600c:8b10:b0:4bb:e7b4:31f0 with SMTP id
 5b1f17b1804b1-4bc0ec702d6mr46202785e9.0.1796810623513; 
 Wed, 09 Dec 2026 02:03:43 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc0ed0bfd8sm38522175e9.0.2026.12.09.02.03.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 02:03:43 -0800 (PST)
X-Google-Original-From: "Antonio Quartulli (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 9 Dec 2026 10:03:42 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: abandon
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Ia99aacf7ad7b6863b2f2a7297d0229faae529d9f
X-Gerrit-Change-Number: 2174
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2174?usp=email>
X-Gerrit-Commit: d03d45e235cc417983829e81c8a5d3ef98ff380d
In-Reply-To: <gerrit.1794388129000.Ia99aacf7ad7b6863b2f2a7297d0229faae529d9f@gerrit.openvpn.net>
References: <gerrit.1794388129000.Ia99aacf7ad7b6863b2f2a7297d0229faae529d9f@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk0Mzg4MTI5MDAwLklhOTlhYWNmN2FkN2I2ODYzYjJmMmE3Mjk3ZDAyMjlmYWFlNTI5ZDlmQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <f447fca55d4f2628c2ba6e18e9fe286a779dc624-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 2.0 (++)
X-Headers-End: 1xbEWc-000000008Ig-1YRK
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: openvpnserv: don't
 leave stale domains in unused NRPT exclude slot
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Antonio Quartulli \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: antonio@mandelbit.com, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Antonio Quartulli \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============7566346588982596516=="
X-Spam-Status: No, score=-1.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7566346588982596516==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="seZYIg1xEtw="; charset=UTF-8

--seZYIg1xEtw=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Antonio Quartulli has abandoned this change=2E ( https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2174?usp=3Demail )

Change subject: openvpnserv: don't l=
eave stale domains in unused NRPT exclude slot
=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Abandoned
-- 
To view, visit https://ge=
rrit=2Eopenvpn=2Enet/c/openvpn/+/2174?usp=3Demail
To unsubscribe, or for he=
lp writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=
=3Demail

Gerrit-MessageType: abandon
Gerrit-Project: openvpn
Gerrit-Branch=
: master
Gerrit-Change-Id: Ia99aacf7ad7b6863b2f2a7297d0229faae529d9f
Gerrit=
-Change-Number: 2174
Gerrit-PatchSet: 1
Gerrit-Owner: Antonio Quartulli <an=
tonio@mandelbit=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=
=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerri=
t-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>

--seZYIg1xEtw=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Antonio Quartulli=
 <strong>abandoned</strong> this change=2E</p><p><a href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2174?usp=3Demail">View Change</a></p><div styl=
e=3D"white-space:pre-wrap">Abandoned</div><p>To view, visit <a href=3D"http=
s://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2174?usp=3Demail">change 2174</a>=2E=
 To unsubscribe, or for help writing mail filters, visit <a href=3D"https:/=
/gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div items=
cope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=
=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"u=
rl" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2174?usp=3Demail"/><=
meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D=
"display:none"> Gerrit-MessageType: abandon </div>
<div style=3D"display:no=
ne"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Bra=
nch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: Ia99aacf7=
ad7b6863b2f2a7297d0229faae529d9f </div>
<div style=3D"display:none"> Gerrit=
-Change-Number: 2174 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 1=
 </div>
<div style=3D"display:none"> Gerrit-Owner: Antonio Quartulli &lt;an=
tonio@mandelbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Review=
er: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"di=
splay:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eor=
g&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;open=
vpn-devel@lists=2Esourceforge=2Enet&gt; </div>

</body></html>
--seZYIg1xEtw=--


--===============7566346588982596516==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7566346588982596516==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7566346588982596516==--

