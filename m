Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2638606A327
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 13:55:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=LKZC67XA;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=kK65xsAi;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=WbzECTeD;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=X5CvIMif
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8Y+6IMMKBhgsaBf5SJIBZPR86thx3TnkLbDrnFrOUmw=; b=LKZC67XAJl8bVW1TmEIm8SBYAA
	ntCydpDJLDhBDXejEZBKKs3mgpzk3NVCND8bO7U+Hgws46NBuE4EJqI7/GPCbr22CDF557o4wPh9j
	z5nnpFzmBcX2hmh6eAIo0aZjalnfQ2G18jb1ujCytTbJnkCOGVka3UJ+vMFpYjuGI8/g=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xY1qt-0000000044k-0GxT;
	Mon, 30 Nov 2026 13:55:31 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xY1qr-0000000044V-41wy
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 13:55:29 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=bjN5HxssPqb5BTptUDfJE5On+H0MffZBbDkwWfVo78M=; b=kK65xsAiutgG8sybJvAibBB4fc
 1xozI9BBlN3cqXL3Z3JI4e+Cxazffg7Lyr+rPIN5LQE/j1cUx3dt7I5n6McSlxKUaQviOy9hOKMbk
 NXpycIeElCed9q/PGyk59shopnzzgtB5eBjP0+Z5mKqcx00jtLhtQplQUdRajs9125Ms=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=bjN5HxssPqb5BTptUDfJE5On+H0MffZBbDkwWfVo78M=; b=WbzECTeDHBYBhKaw1Q8VcXVqsx
 8/PSTEzs3485h465iUqBiOIiyASrC2LX7EF8lbOSBWMwSXFthRVKhf7SajBKqGlLIQJRaFThLPeGv
 1D8Whm8znhqJlZ/LUU+HgUUWz5DJHtdWCjJcTc+v5EXFvwJEzejIN4uVQxD0Rv8g5vE4=;
Received: from mail-wr1-f48.google.com ([209.85.221.48])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xY1qa-000000004s9-0SB1 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 13:55:14 +0000
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-490d59c3edaso7212391f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 05:55:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796046905; x=1796651705; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=bjN5HxssPqb5BTptUDfJE5On+H0MffZBbDkwWfVo78M=;
 b=X5CvIMifOuUyenGTbgpcxo5SYh+973N8Lcgi0RoENDP7nQdLVq44xpscghB9Qmvdb8
 y3Sa7Cm2sAHcsh7GT2lkew8KuIiXr+prSCpcAegfmqdidPlzCiRQGMwtbaaU5buCaOVy
 dRPEiZhPgSzudQjljgW9tDQHPm1Abj6nlXzsMnzZBZyJ6gNZMEqObqVrZ91yiy2Irp40
 of7+2yZBHLoCXTUthEllmPSW16lYrcKI1t8qT+Z1hYBEq7nODn1UB0diIxhfnb60ut32
 3lYm0SOsNrdXukwXRztf2ReKFIM/mMRf7MH0iUPm1oN4G96tqF2YoHgomSxMItAqcLDf
 cVOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796046905; x=1796651705;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=bjN5HxssPqb5BTptUDfJE5On+H0MffZBbDkwWfVo78M=;
 b=qg9LbmTKY5pHIuGNIf0ZQi2zQKxyrwANFEkVOs6QRn9H+gu7wL8CunKJgjYBdQXCF8
 7i5txvUfiO/yDM/4fOW/tHa/KTz5mHG/yUaqgAzm6gu701An05lRA2DK0+h04XkHkdKD
 OvS72Xg9bhqmIWXIAoatxJfqZ94A+awHOYaObCBsbWGGduzD0gRlKu7Zj85O8O3fYf46
 NVXtLqj1EZDJRjkAylvEw/c13VpUIwjnghqXYsp11ywVCqgKSUN9/XGor834q0l73p/K
 nbYNeElmGCXWVgiiQjZeKvFfaPk8k/ixsWmXT/huUg4XgNe0/IVwbbGDHHq83X3jCOkA
 WVsQ==
X-Forwarded-Encrypted: i=1;
 AL+hErF8lan1nezZW6CmKWDTfnuEkcuZozjeQkbPARFFDOxGKShBo1PZEl8DFEomouD3hGJURBaIgEfiRnyc5zKn@lists.sourceforge.net
X-Gm-Message-State: APuU4Z8Sxeqyixw8iOk7stBvNx5Pwuy5fKfj3+iP60a0GG9LBCGd6LFZ
 Wwwr2breehyAkYRpNqkEaP65+002boXXmTdXcIWoj/CfBZpX88AvdmDFMzQ/Q0eEhRXXnAG6dEq
 oOPGN6VwhHunOO5aFTolQLhOyfIXufqL2p7Z4SQoeP3izDe3GXxDJ0bTAfjZ3wcMp4iqo
X-Gm-Gg: AZFdTZdx31V27EMt85eCnjHd55agnpCOWymQvh2BzNu+dRBVVM3sm75RGFzwgbzqUFd
 NFRcdzOKky3x/KZpPLLsFeVxA/H9XG9yjTaWBbB3pDgSZVY2nrAVG5QGaQnhozjdYEBvpmkT+Qh
 IeI5um6xZspETaPptoIWqNsbY1LG/fM1N/LK1dZklITncYQFC09H/GLLRJzRy6MPH4I4+zuYwux
 Ygavvv1X5vmJeqDSqqIHkqp9JxV5tu3zfXmWHadiiaI+zqhs5QnNnU5PGIoXze5AivbrNzmpR7N
 dgoKSVxprVJ6YBkQCegRAeBAuQgGnAKfVD6NJjqJ34prQnB2uzff6LvApsPPUnBB1LuGqrlOZyT
 xeXIjDx5JyJyF0rJlDsNMsOeq/r+UcbQ4HuZazjfJOxGjZ46voXnQxVA+3mCEA9B+TW7Rrt7WOE
 Jf5Ar1KMeMA4JwZ17GQe6PUi220+njk/KPuf1cDwJDuleSABL8TzUjpLJY6WnBBfCE9x55nrMhB
 WfTRc6CHXJp612p5MBMDLQZwfMOmrVj0FypUpjvL6g6xkBETkC79uu13IGTFfiRNEaYCwvwx85H
 hNrBgrveqVXwjzXTQl75qf536oy2CSjcGFSyPNzTEDflet3LkhvB0wesHuQkv3xCaYYyTFFEGbs
 ZzvLUTXPTca7wK3HixZ+VvCSJClMd9m4ud5GAZgGykrjN7Amoaf40Lh2VlsbrZIDjgQyjTicUoc
 0Fu35mr8lnxklcS8XCPIg3rMqwPoiI44UHYLDY
X-Received: by 2002:a5d:45c9:0:b0:49d:f98f:4666 with SMTP id
 ffacd0b85a97d-4abb0f3c85dmr50206553f8f.11.1796046905318; 
 Mon, 30 Nov 2026 05:55:05 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6b10b2c9sm67126634f8f.31.2026.11.30.05.55.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 05:55:04 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 13:55:00 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I21c051e6fa7b89904da2d4d6ec4770c94bc44af7
X-Gerrit-Change-Number: 2376
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2376?usp=email>
X-Gerrit-Commit: 95f779cc9de1e4c017cb94cbce950c1be3f50399
X-Gerrit-Comment-Date: Mon, 30 Nov 2026 13:55:00 +0000
In-Reply-To: <gerrit.1796042103000.I21c051e6fa7b89904da2d4d6ec4770c94bc44af7@gerrit.openvpn.net>
References: <gerrit.1796042103000.I21c051e6fa7b89904da2d4d6ec4770c94bc44af7@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MDQyMTAzMDAwLkkyMWMwNTFlNmZhN2I4OTkwNGRhMmQ0ZDZlYzQ3NzBjOTRiYzQ0YWY3QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <ca244a2c970383310f8d9b7456448df0fd8b7139-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xY1qa-000000004s9-0SB1
Subject: [Openvpn-devel] [S] Change in openvpn[master]: tapctl: don't crash
 on a missing list --hwid value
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
Content-Type: multipart/mixed; boundary="===============7794165470951380959=="
X-Spam-Status: No, score=-2.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7794165470951380959==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="uP9fH98xxHk="; charset=UTF-8

--uP9fH98xxHk=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E=


Frank Lichtenheld has posted comments on this change by R=C4=83zvan Cojoc=
aru=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2376?usp=3Demail )

Cha=
nge subject: tapctl: don't crash on a missing list --hwid value
=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1: Code-Rev=
iew+2


-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2376?=
usp=3Demail
To unsubscribe, or for help writing mail filters, visit https:/=
/gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
G=
errit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I21c051e6fa7=
b89904da2d4d6ec4770c94bc44af7
Gerrit-Change-Number: 2376
Gerrit-PatchSet: 1=

Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer=
: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenh=
eld <frank@lichtenheld=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=
=2Esourceforge=2Enet>
Gerrit-Attention: R=C4=83zvan Cojocaru <razvanc@mailb=
ox=2Eorg>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerri=
t-Comment-Date: Mon, 30 Nov 2026 13:55:00 +0000
Gerrit-HasComments: No
Gerr=
it-Has-Labels: Yes

--uP9fH98xxHk=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E </p>
<p>Frank L=
ichtenheld has posted comments on this change by R=C4=83zvan Cojocaru=2E</p=
><p>Patch set 1:<span style=3D"border-radius: 3px; display: inline-block; m=
argin: 0 2px; padding: 4px;background-color: #d4ffd4;">Code-Review +2</span=
></p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2376?usp=3Dem=
ail">View Change</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p=
>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2376?=
usp=3Demail">change 2376</a>=2E To unsubscribe, or for help writing mail fi=
lters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail=
">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMe=
ssage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/V=
iewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/2376?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change=
"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment <=
/div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div styl=
e=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none=
"> Gerrit-Change-Id: I21c051e6fa7b89904da2d4d6ec4770c94bc44af7 </div>
<div =
style=3D"display:none"> Gerrit-Change-Number: 2376 </div>
<div style=3D"dis=
play:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-O=
wner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Frank Licht=
enheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> =
Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </=
div>
<div style=3D"display:none"> Gerrit-Attention: R=C4=83zvan Cojocaru &l=
t;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Atte=
ntion: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D=
"display:none"> Gerrit-Comment-Date: Mon, 30 Nov 2026 13:55:00 +0000 </div>=

<div style=3D"display:none"> Gerrit-HasComments: No </div>
<div style=3D"d=
isplay:none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--uP9fH98xxHk=--


--===============7794165470951380959==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7794165470951380959==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7794165470951380959==--

