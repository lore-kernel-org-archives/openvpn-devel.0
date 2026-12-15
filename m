Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7412E606A321
	for <openvpn-devel@archiver.kernel.org>; Tue, 15 Dec 2026 18:15:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=QybGRkMF;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=DxxouYKE;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=HbsnMQKy;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=cAHcmoLy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Yr0idVDGaySeZJwpqpO2nHBorHvWnXiNGZU+AqD/AYk=; b=QybGRkMFfKl9bPfbmCcVN/Oh2C
	LomSJsIGT/GSQFn+tCdPAkzYWJojyngL+WQiBs8kiGSGygzQTQFzfIeii45omRZK/Ebv2yfP9JQM7
	+XjTtJrltXLSxe52icqdUf9FEWx5rsv0Wq9XU5Rr3ZoPijnwfIqhYTuC7UzjjaS2dSuw=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdX3W-000000004dC-3NE5;
	Tue, 15 Dec 2026 18:15:18 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xdX3K-000000004cz-2MyZ
 for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 18:15:06 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=bYgZ8ygD1g5B2cdW4qKkmzfq+Mfym3lMWXx4bBBgtw8=; b=DxxouYKEYq/HD7lClsnbG1Kp3W
 5zEGWG0QYpp3jP0uExOWoiZJThocV2yfeudWrOfUPxZsV4R3Gum6hw34Mmhyp4t8GBjsP7nnuNriA
 ZB6B/7tAip1SOsbUUoHD9qMxp02oR+056yXKLknallomc5giOKOhP2UgtmcPVN8Zixck=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=bYgZ8ygD1g5B2cdW4qKkmzfq+Mfym3lMWXx4bBBgtw8=; b=HbsnMQKyVZHZlrhfsgtsCFgX0h
 QWh0TeUW02yhX0OSqVhEZUX5SwVyyLY2CdLLSMqxne2f1aFwwMll041NYmBrmtGMoxnxh4i6z/rE9
 Eu72JjGWNLKFQVSm8djDZnSa1rhAOkfgogr4wSIbkUj9aGzsEQ6j9CHSGsUw3FRdhc+k=;
Received: from mail-wm1-f50.google.com ([209.85.128.50])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xdX3J-000000004J4-0axc for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 18:15:06 +0000
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-4bc2532ec42so11025085e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 15 Dec 2026 10:15:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797358498; x=1797963298; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=bYgZ8ygD1g5B2cdW4qKkmzfq+Mfym3lMWXx4bBBgtw8=;
 b=cAHcmoLyveGw7P8Z7hRXRV/cMiLL/6TVmuuJNEXopWor3tsjzLKGz9r7QHVtWOc8W+
 pYXmqy61t4X6mFArq7ox57Cx8uhNu2EcIw/rMvnW9ABajHNy5hqv3ldMZiJCd7xi1fvA
 a8L0eHhO8trngmyF1229a0m5crBTECdEbsFWQeYkQDLyqfh4DD3RmF+o7TxGce1mFsMc
 IBF4A72Fx/Qirlu+APN/dKEgv87aV8h4zIWi175pW36FQDS/5J7DPCNifiSksrG4wYZq
 P2D+kquxt0HXpwpztHonSIaUYDHjA6ck9WMxtx2iW1FtzymRFkgX4mX6P++BqD5NtNA8
 Pe/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797358498; x=1797963298;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=bYgZ8ygD1g5B2cdW4qKkmzfq+Mfym3lMWXx4bBBgtw8=;
 b=Xd/2Av3pl4TBoH79r/QyM7Oshorn1Jv2D0E2ThkjjfZJBiGch2NaAd+02clUm6ERxO
 p/lXnXfJ2Y259vhNbw+fQWuycWdVuk7+YfPrTGc2yxOaWe7xDbWb/KC4lkFjoPAFfIP0
 brCqTT5i+1zBF80YPzJ5AGgT5QVYmJBxdR+MbgejaAn6Ku1cSFM8N9/m8egSdDTJ6+Fc
 wQCUfKMy9u1rlYuVkh42coSSP1/JZEXAdEktB2cM8qbz1NJQmJG0qJSknIMOdPtCikG6
 1elKND/4rgzlaohS7wS5aTwjFY6cVZrAQ2Eo2xjOmdDyKB48fnNmMNBPmiYbuCHPxHf8
 5jyA==
X-Forwarded-Encrypted: i=1;
 AL+hErElAQZBdpm/s3tiErQGObIEDn1yIGaGgCXvCItDSKC8s32VJ0ziU6i1HYFELfCsx8JWZpXfADjra1WlMLXf@lists.sourceforge.net
X-Gm-Message-State: AB4q+uFZi9A+t/CRjyERSsYwAdYuLs3Vqb5oTPerQjyYRnfzD+hJija6
 nj08PgeRLfL7gItdK06EtcqFHm7SMmwE1wkC/HfRTzx65ao9p5OWokWu7ByhILTzvMFSmclaYqP
 HCAOgsmDaepze1sKyq3Y/g7DGW8vXnnz2FHjCPcrkSzRgS7Ok9UhhEjtNJIdLoZPzBeNQ
X-Gm-Gg: AZFdTZfY4kpFWavwlGm4RPkBF13sqEmQ1IUsXkcNq+BbN3i6KINjDmJ0/Pmf4RP/BhQ
 mHTbg+gWQXLS5/gDX+JqVyjHRRJWKO5JeTEPMvUMAco7Y7259C4cAC35KXREo0LHec0Za7rN42P
 femrjUjDAreU5a58gahxN3opaBns0jKb8WFhkG+2qVWq5P8JJGj4JvDas2rC8vI2z/N3oY22jQo
 pHE+hfW1IdLVIxp6d5SU76ASMs0Ch/1I6V3TwRCMiGnMz7wvMfVjFlfz5j/5wF2/DbhxO1udWaR
 +Zo0Gup1A+mRN0vvBBVNTamYqUzN/C1X3satM2pb6nw6veTnESVYaty81YcyUNhivhWy1qMZIKF
 VBQcGn7rU2TbNFwAxal/UvQW4UHIvbHGl967XhZL7LXf7REDFek7TGmfm0XIDf15/oymPnkRzfI
 kOUYFpNeqrEQTRDMF9f6Szg+fBS5lf/e6o7+EUb52sbGiZKfWhofGgvTy2ZO0PO+LpqcJAaaG9U
 tzaEoSd8ILw3s2LPu8e0/xHdqSKNEcWS4OGV1geO4wk9Tnf8NulWn7tnHcVveZtbsbOq+mpdMSP
 7ZDNsbuBYZvziZCgclz6mE1jxnSwstWei4DOLIAVqsbtq4HAMxYJPO5H9FWoRmkNguaze6QKnVs
 m8wqF2H1GNaDhqWZ4nePn2OO8rtjKuvTK4lCUNzrN7aujq70TdP/41wKbyEceo2ttfxIfT4OADq
 eoAhpF/qomXWI+nsEFWrKbJeUifaOoQCYpHLRrHcQ=
X-Received: by 2002:a05:600c:a0b:b0:4a5:75d2:c104 with SMTP id
 5b1f17b1804b1-4bd92d222d2mr528455e9.22.1797358498346; 
 Tue, 15 Dec 2026 10:14:58 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8c775a68sm71900525e9.9.2026.12.15.10.14.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 10:14:57 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 15 Dec 2026 18:14:57 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Ic704eb660cacf26d0489df1f4fa05372e69554cd
X-Gerrit-Change-Number: 2428
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2428?usp=email>
X-Gerrit-Commit: 2d3a8158240f226f3b152d44dd50995d51724ee1
X-Gerrit-Comment-Date: Tue, 15 Dec 2026 18:14:57 +0000
In-Reply-To: <gerrit.1797264015000.Ic704eb660cacf26d0489df1f4fa05372e69554cd@gerrit.openvpn.net>
References: <gerrit.1797264015000.Ic704eb660cacf26d0489df1f4fa05372e69554cd@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MjY0MDE1MDAwLkljNzA0ZWI2NjBjYWNmMjZkMDQ4OWRmMWY0ZmEwNTM3MmU2OTU1NGNkQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <122f65bc197bc349bd8d021992233bc50eb77b45-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xdX3J-000000004J4-0axc
Subject: [Openvpn-devel] [S] Change in openvpn[master]: Fix sign conversion
 warnings in GCC 16 ASAN build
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
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============4239150610311748544=="
X-Spam-Status: No, score=-4.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4239150610311748544==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="Z+j0HlDIZ00="; charset=UTF-8

--Z+j0HlDIZ00=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld=2E

R=
=C4=83zvan Cojocaru has posted comments on this change by Frank Lichtenheld=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2428?usp=3Demail )

Change=
 subject: Fix sign conversion warnings in GCC 16 ASAN build
=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1: Code-Review+2
=


-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2428?usp=3D=
email
To unsubscribe, or for help writing mail filters, visit https://gerri=
t=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-=
Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ic704eb660cacf26d0=
489df1f4fa05372e69554cd
Gerrit-Change-Number: 2428
Gerrit-PatchSet: 1
Gerri=
t-Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne =
Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru =
<razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esou=
rceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>=

Gerrit-Attention: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Comme=
nt-Date: Tue, 15 Dec 2026 18:14:57 +0000
Gerrit-HasComments: No
Gerrit-Has-=
Labels: Yes

--Z+j0HlDIZ00=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld=2E </p>
<p>R=C4=83zva=
n Cojocaru has posted comments on this change by Frank Lichtenheld=2E</p><p=
>Patch set 1:<span style=3D"border-radius: 3px; display: inline-block; marg=
in: 0 2px; padding: 4px;background-color: #d4ffd4;">Code-Review +2</span></=
p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2428?usp=3Demail=
">View Change</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p>To=
 view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2428?usp=
=3Demail">change 2428</a>=2E To unsubscribe, or for help writing mail filte=
rs, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">s=
ettings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessa=
ge"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/View=
Action"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2428?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/>=
</div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment </di=
v>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=
=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"=
> Gerrit-Change-Id: Ic704eb660cacf26d0489df1f4fa05372e69554cd </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Number: 2428 </div>
<div style=3D"disp=
lay:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Ow=
ner: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D=
"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eor=
g&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojo=
caru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerr=
it-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>=

<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openv=
pn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: =
Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-Comment-Date: Tue, 15 Dec 2026 18:14:57 +0000 </div>
<div=
 style=3D"display:none"> Gerrit-HasComments: No </div>
<div style=3D"displa=
y:none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--Z+j0HlDIZ00=--


--===============4239150610311748544==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4239150610311748544==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4239150610311748544==--

