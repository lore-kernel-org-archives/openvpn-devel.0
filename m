Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3AFB606A31D
	for <openvpn-devel@archiver.kernel.org>; Mon, 14 Dec 2026 10:24:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ZU1idGHt;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=lUUYTN1E;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=I93nLiU/;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=O5gmvAo0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ReuAAQAyTvQvvI65/RkP/3WlTvQ6f3fefZq/IjQT2Z4=; b=ZU1idGHtrLBfs2FVclZ1KpwuVz
	9wvT7bVqMGnnO6tGcEYZDfBpz4Gx85hReMsofFyWFuIgoSOGbP54JaZMfTK2uj3xIAB79E9pSkwER
	+vhpS0qiKU3dwPJIW0gIzS+Qe+Rhk+qgiHuBa6kCbarUPT8JIDYvksJ+3rjb6G2b2Q3c=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xd3Eb-000000002yt-0z3i;
	Mon, 14 Dec 2026 10:24:45 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xd3EZ-000000002yZ-1jmO
 for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 10:24:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=m3Zu2C7PfYC8X3IdBnVQ9wOm/pzUfZhiIKZQXbmfeyM=; b=lUUYTN1E5trpqiAae7i482kaeW
 yyLrkt0gjNGnXnrt/YF1/bF6G+hovf8+Yy1UaqLmZy6nUjgfFFCrVFvkHN5uTDxs4YutIIYHDcYq6
 X3SPC0GKCXB0/OBvMqWnJKc5hLEOr23sH9dNzBK9eTlomRzb8nBThOXwBUz0WVjn7hao=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=m3Zu2C7PfYC8X3IdBnVQ9wOm/pzUfZhiIKZQXbmfeyM=; b=I93nLiU/f6mDdWNTtNUcL0TVw+
 Q/YKU463WhqKIQYZ7qmJPPYSnNixJhWqEq5J9oetdqfSv+64CpjEIGwLX/393S22LNrnjhOkRDYNV
 1M39daWMd1C82JVayrd8iHT9kE+xzkvyly3C4P0fe75TZ7POvzETtGIftbhMQhnmVnAg=;
Received: from mail-wm1-f50.google.com ([209.85.128.50])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xd3ED-000000006NC-1wwu for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 10:24:23 +0000
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-4bce42696e3so11850965e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 14 Dec 2026 02:24:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797243855; x=1797848655; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=m3Zu2C7PfYC8X3IdBnVQ9wOm/pzUfZhiIKZQXbmfeyM=;
 b=O5gmvAo0pwD5WlG/WeV1ufrOVksv4AtAS8EHs1m/TWzJga5WK0s2tRmh+HjMLa66pB
 xgB0tnksMb+S9g8eMYTq/Y2wEr0gOveL5RaiNhDqbfMUXxJcAIxTcICW13ed19f1I4/U
 VVxxNNvwpuYNTO0+jt2YZOIdhcVKSfSYznB+uMHF43oWpN60x+VGw8e4zRXlDTVVYg7x
 7EjemFTSX00i4uaxaWhqWwDLImnVByfFNuqTLSYEEqp7A0VFoQmmnkYUdpKyuJgSqiMm
 QXGNkKmF4hZWVWyjLin2QK6oPKOZQdQug1wPakUh8j1s0jefshNEtI51FrQ6ZBQhMCsN
 mSJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797243855; x=1797848655;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=m3Zu2C7PfYC8X3IdBnVQ9wOm/pzUfZhiIKZQXbmfeyM=;
 b=WbP5mWrkjh3mdZ7t4+DJ5HRmWUo16zBju/bO97Jn+FoBYymUG61xOdH+uHSeWRxP0R
 o8fTIHB1WH2dMywctN4QnY9OhClDtKtifzh+8KpgDsUDvBlJ/JNwXLPaFhSaRRknJPME
 +kQDtq/7oc7HxtGCjhzBfci3hh9tmdLXFU0LU97Iz8CWEdFgJnbOfcU5hUDp9WGDT8Vm
 RVWK0NO9VNZeq9VIC3nyH2uuMBg9waDr07G4brDwoSfWe/dCzev13BL2MOKvVsI/b/pr
 UcMvnG9GSufJEO5bBIItL356iOOGwACy2ts4UhNo4kHXhQByACVq1QOvGse2jkwwLptS
 BtJw==
X-Forwarded-Encrypted: i=1;
 AL+hErGVEzuq/UeDIm8AD+PlGTxSCMuDKf2mJltC2nv37qVcjiF4qPUV8cRydU4JwfbwQE242W/E80N8p3ZDZDLQ@lists.sourceforge.net
X-Gm-Message-State: APuU4Z+tAeohY3mr7szLhFT4GE9B9EbrnFnEk7x30gyNtKFC0O7jtSfe
 FGd83aRxuSeMflJ3aR1ev8gvZ7IYOWWAGSZDxpwO9sz7GJ/H/U5ae2f0Chd759CvNpZpqvJBuE7
 cEHoBlG+JvblB01K9iHFCvQuj0ZgtQAtTWIjRuzAVEgFL6M/qk6277tFGCdYeP2zY5mL75Huvqo
 MNOXrGYA==
X-Gm-Gg: AZFdTZc1yc0+bN735KzZYCNPQ8WdVeFmdxICFFdRbK83AArIakyVU9fRTQpPuvgoyLL
 dDeua2preMjNW1Sf21rTC7gYH5RkmvQr8yMQ3UWj+OjMasEcXGatow9B4/gUl/NX+XN5ZEF6z2h
 PzIMIMG+aruSq2EZ309fcrsJWn7v/hQ5RTP4DYKM0doVVOAPUXT+Yp1arn5QG4HX0N0WaUI/kqM
 wUGlRdGFZiPd1vV2mgdQPdMp/OKiw9Df3RWt3QJgzohTpJhvIv9kWJQOj3ZvvrlMnGbBfYuSgiO
 uqZuBBz/xwvt9myBGHOtuy/mw/J8lJaGCa7yWaVb/rJKvGSz9tMYc5auyxgBAnM/XIiSTsVT00/
 +SZCUj31+7k/SMK+BiFWGx0bo1SLs7oKfclY42gludasQTBZSqQFOFMrwZblpBJqBnerjQKHS0r
 Ti6hm3JZ2I1DnySYUW/hhikW0KPmadxJPTfFaCHm18MGMNVYWRVwRWtN2F/rVxHLYT45dY1z96f
 uM9ij4tFRM4+SPmgztH4HKZ6y2cxHdKG9zhC2BEwrQtRABhWSDVetiBVFwC0vteB0blKQcZ04Sm
 x+/T5uEE5m7TvFRdFV2yXPpLyyL2gR5rbY5vuHPMUGKSPoTSqEXui98AcfXqUsSJAw4bhGB6pEq
 XRIAFgJWA0z9EjX1w3VwH8ptK3YTHvhgM7PbprYp6+WroIVH7HuCJeGt0J1hlgLV7GPvXxwoaTt
 u98YaLdyxSICOqNwC1+OA91f8LZhfN90D48kh5uQ==
X-Received: by 2002:a05:600c:4f50:b0:4bb:e561:dda3 with SMTP id
 5b1f17b1804b1-4bc368bb6a6mr118613075e9.23.1797243854733; 
 Mon, 14 Dec 2026 02:24:14 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc28aef2adsm161732965e9.4.2026.12.14.02.24.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 02:24:14 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 14 Dec 2026 10:24:13 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I3d75dd5bb79eb2b76c9a14520be6deffe311e1f5
X-Gerrit-Change-Number: 2400
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2400?usp=email>
X-Gerrit-Commit: a7034787600194a89b0ef392f4d75e4956692c65
X-Gerrit-Comment-Date: Mon, 14 Dec 2026 10:24:13 +0000
In-Reply-To: <gerrit.1796285169000.I3d75dd5bb79eb2b76c9a14520be6deffe311e1f5@gerrit.openvpn.net>
References: <gerrit.1796285169000.I3d75dd5bb79eb2b76c9a14520be6deffe311e1f5@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2Mjg1MTY5MDAwLkkzZDc1ZGQ1YmI3OWViMmI3NmM5YTE0NTIwYmU2ZGVmZmUzMTFlMWY1QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <24e6095570a3fc3c7be1514afbaa1d62991b9e0a-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xd3ED-000000006NC-1wwu
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: crypto_mbedtls:
 don't crash in the TLS 1.0 PRF without MD5 or SHA1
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
 openvpn-devel@lists.sourceforge.net
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============2486993090389499185=="
X-Spam-Status: No, score=-4.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2486993090389499185==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="6g/zF4TVYIc="; charset=UTF-8

--6g/zF4TVYIc=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E=


Gert Doering has posted comments on this change by R=C4=83zvan Cojocaru=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2400?usp=3Demail )

Change=
 subject: crypto_mbedtls: don't crash in the TLS 1=2E0 PRF without MD5 or S=
HA1
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch =
Set 1: Code-Review+2


-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/2400?usp=3Demail
To unsubscribe, or for help writing mail filters=
, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-Message=
Type: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-I=
d: I3d75dd5bb79eb2b76c9a14520be6deffe311e1f5
Gerrit-Change-Number: 2400
Ger=
rit-PatchSet: 1
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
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
Gerrit-Comment-Date: Mon, 14 Dec 2026 10:24:13 +0000
Gerrit-HasComment=
s: No
Gerrit-Has-Labels: Yes

--6g/zF4TVYIc=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E </p>
<p>Gert Do=
ering has posted comments on this change by R=C4=83zvan Cojocaru=2E</p><p>P=
atch set 1:<span style=3D"border-radius: 3px; display: inline-block; margin=
: 0 2px; padding: 4px;background-color: #d4ffd4;">Code-Review +2</span></p>=
<p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2400?usp=3Demail">=
View Change</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p>To v=
iew, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2400?usp=
=3Demail">change 2400</a>=2E To unsubscribe, or for help writing mail filte=
rs, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">s=
ettings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessa=
ge"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/View=
Action"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2400?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/>=
</div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment </di=
v>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=
=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"=
> Gerrit-Change-Id: I3d75dd5bb79eb2b76c9a14520be6deffe311e1f5 </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Number: 2400 </div>
<div style=3D"disp=
lay:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Ow=
ner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Gert Doerin=
g &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerri=
t-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
=
<div style=3D"display:none"> Gerrit-Attention: R=C4=83zvan Cojocaru &lt;raz=
vanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attention=
: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-Comment-Date: Mon, 14 Dec 2026 10:24:13 +0000 </div>
<div=
 style=3D"display:none"> Gerrit-HasComments: No </div>
<div style=3D"displa=
y:none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--6g/zF4TVYIc=--


--===============2486993090389499185==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2486993090389499185==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2486993090389499185==--

