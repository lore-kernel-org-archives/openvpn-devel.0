Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60B35606A320
	for <openvpn-devel@archiver.kernel.org>; Tue,  1 Dec 2026 16:47:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=MTpWI+qC;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=aGhuJEzf;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=FCFJyrSN;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=f7rGOW4W
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=uo8On0PtcuxAQ3vUwlDHr0Q2D09mxy+LtODejW34fJo=; b=MTpWI+qCdvN4hVZPSZTElURVOW
	NB4SgirTDzK3fvAcFcIc3ZVt9SFvC5GB2pSj/QzgBG8LkDQGYRm1+gyAVbD/BOu5TQxDFYV3/2eUg
	hykXF0y+2E9+TOAc3noVXa61Mc7C8G859klw9NNgIoRngrHOct0jgVanHxpPCgGBMvdk=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYR0R-000000004JV-3HyD;
	Tue, 01 Dec 2026 16:47:03 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xYR0Q-000000004JO-0E70
 for openvpn-devel@lists.sourceforge.net;
 Tue, 01 Dec 2026 16:47:02 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=AGyXka5NcJAV/3i4FSeC9+KVWvRHkqgOH/0icbp7ZBo=; b=aGhuJEzfCKy3FKlDM+rThc/a3k
 g3YSAiV/sxptJqRtF9US42mS8/vphMBYAqI2dAlakXGddDMryzkQUcB0PpJLIZuWotIgSBIOpIxi3
 WGGCYfJi3LkVzoXaBPefuEAea7iiZv3sZG13H4c+jx7PkIjxahMOnj0OaeA/hFsU7xlg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=AGyXka5NcJAV/3i4FSeC9+KVWvRHkqgOH/0icbp7ZBo=; b=FCFJyrSNb4Sxc5EVntMwWQFgDh
 k93Sw77GGoEcxSF1J/98qwSKuYSEPQOkBJPeM27cpiUkiazGJXFO4xYd0VDyJrTKL5Sa0x0SeNabY
 74q6ZjFh7w2EzQmPcpbcn3UOgw0qAt6b5PzL4knTJ1rsX+DBgj1aO42PBty+xpo/movA=;
Received: from mail-wr1-f50.google.com ([209.85.221.50])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYR0O-000000006XX-2Rjc for openvpn-devel@lists.sourceforge.net;
 Tue, 01 Dec 2026 16:47:01 +0000
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-4a68190a2a7so10138091f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 01 Dec 2026 08:47:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796143614; x=1796748414; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=AGyXka5NcJAV/3i4FSeC9+KVWvRHkqgOH/0icbp7ZBo=;
 b=f7rGOW4W6xc/J7QhkAU/FpmyHpxq9S3qoFjqZM7uoNRmK2OUqXq1TheA+wPFBz6+Hf
 cx3xjRdV0cPQcyfDwmLLJZReGrDxjYTs4+x/J9pOgpPt7FIrOFUNPA8EV2wSePp6Thhw
 epEJoBVSfEgLecHB3pkxok8PbW6MWC7m4qGoKLXM2kSlX+4gTfF7nETaNOs+n3iZ1dP+
 9nMN0/AORCeIIxT4yI5yDNcbKt9AunDp3zRyg6a4G9/sfaK+1QIAlVF/ExBti7gcV0li
 a4YTa45e+q2DpLkh//67HOeU7OjV4LHPMn3Hb8zdNSM8uJgYyevAnEufzHY/U89N8Pgd
 YGHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796143614; x=1796748414;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=AGyXka5NcJAV/3i4FSeC9+KVWvRHkqgOH/0icbp7ZBo=;
 b=vtcImXb9GNRYvxrxulej2ufVeyS1R1jOtZWT/iLKW8uZMibgekkBKBd71V0J8PE9Hf
 kS843sI5M9s3LdcQEMx/ptegTG2XbS8cWqG2vm8SP7RHSJQDo3kxlIJVJ2Male8ghAS/
 mZc3R/K+sGtljlTvp9aenReHWJe6UFMqwImOqIw7HC4cuKI0YSKnXT87tlmRaUFJkYmy
 LjywcuHVqa85pfoRIIWeD5sz6fil0p2m4dEbSUc+5Q3iEblpVcxha72TPQFCu1VvYvMZ
 TXCJhvOQmPpWLHibYM706llu3IY8K1U3FzhixoCpHMbK3EVoHpTfWrO6jqoh7REU7/Dq
 UXQg==
X-Forwarded-Encrypted: i=1;
 AL+hErHVcMUw74wmF/bwejZ+BhKj2Q95+Cc+i/XSS8KYFUzt+W6CPYxJlEYbgR8PeK1hoFSNN/jNxq6G7PzzNpXJ@lists.sourceforge.net
X-Gm-Message-State: APuU4Z/zstcPWZUHSioxki6eIoWq4pgFQZ9XEYKZeUsY0MOc0s8LWMWl
 PojwEQRGVNt3PioUmp0UW6BNyuMvAPdFAHH7wX9zPRUaVlv/YLjV3ZidnQ/hHZBPiY52LyqMD2t
 A7/psEgXFRRKfXrlvgeCHgryaA4LY+IMeP36s0hvczbPA73GeEA465KfI4PPL12iN+Ps0
X-Gm-Gg: AZFdTZdwyblFsyJ2uJwgkuuWaOicK3RIhoB132eNJKYU+hvi6qzYAyd7Nqb6MbcoCrb
 fe0ernfQBRSQUbsqCiDizzx7HbzOTzJMhYcO8PjmEVIDt8KZhlljXcKgylAOwqreQhX1yCkptMk
 id7g+5LpWBNqo6fZ11h5q04RESZXgsW4Yzu563Fs05CLZdakXN78Mj9fzifUKrVvDSbiT9M6jpl
 JmSHQy7sBSk8STooTuFZWFUYe6lT+5KadRJ9YDe4Ja05tzM8BEobII9o4Wg5HM7SsTDpVQEewz/
 bjt7tMdNCXraaWS4o92HFe1VLXAa84LFOx5jyW3WQoWsvEsxaSmD/uVf5oMXXu9IaatDS/HCckq
 ju0Tm6cwUZPutwYfLN0xt91IYcOSKnYvaRqobAZdKDfsOLlSjhU5i4v/0MsNudUbq72XUYld00O
 EIFC+aILlxLov/VQiULuK2MOQUjJcbqmCnlXl4GlENNNMoSAU2yKMFG3K2UFEWj37Ktaxxo8lV+
 m/iPhmbDIgwsV8iry389GTG/ie+dnzCe8a8MkwTogkMksBSEwknKLcfGpeL4I+bJbyS4ymxZV7b
 EliPDfrQyJfrBurKwT28x4VBDpQIoJkjCGEGBxCZlPP4+UY5fIi8adSJmlerUmM0HIDV4qdW8Vo
 z+iHNXT6zWgewB9L3hSKaZFQe91JvnSF2Y51DkxX4WRTC/RRZy8sgomLSMcaXbxBJj0bhnLw7+g
 kzHDQANtRCxyJ91A==
X-Received: by 2002:a05:6000:29d6:b0:490:6fbc:9457 with SMTP id
 ffacd0b85a97d-4abb39566e7mr48760540f8f.41.1796143613480; 
 Tue, 01 Dec 2026 08:46:53 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6a68048esm75637917f8f.29.2026.12.01.08.46.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 08:46:53 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 1 Dec 2026 16:46:51 +0000
To: opidopiopi@gmail.com
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 8
X-Gerrit-Change-Id: I09e55085cde6dbc0040e111a42128527d59832b8
X-Gerrit-Change-Number: 2148
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2148?usp=email>
X-Gerrit-Commit: 23523b26a61933863981bb3752e320d1a13fa109
X-Gerrit-Comment-Date: Tue, 1 Dec 2026 16:46:51 +0000
In-Reply-To: <gerrit.1794059437000.I09e55085cde6dbc0040e111a42128527d59832b8@gerrit.openvpn.net>
References: <gerrit.1794059437000.I09e55085cde6dbc0040e111a42128527d59832b8@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk0MDU5NDM3MDAwLkkwOWU1NTA4NWNkZTZkYmMwMDQwZTExMWE0MjEyODUyN2Q1OTgzMmI4QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <abe5233df894a22892f1e93991c9649265b539a8-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xYR0O-000000006XX-2Rjc
Subject: [Openvpn-devel] [M] Change in openvpn[master]: Implement multiline
 responses for pkcs11-id commands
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
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org, selva.nair@gmail.com,
 opidopiopi@gmail.com, openvpn-devel@lists.sourceforge.net,
 frank@lichtenheld.com, yura.uddr@gmail.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 Yuriy Darnobyt <yura.uddr@gmail.com>, Arne Schwabe <arne-openvpn@rfc2549.org>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============4933338343896228680=="
X-Spam-Status: No, score=-2.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4933338343896228680==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="LB0i9lN9vW4="; charset=UTF-8

--LB0i9lN9vW4=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld, Selv=
a Nair, Yuriy Darnobyt, opidopiopi@gmail=2Ecom=2E

Gert Doering has posted =
comments on this change by opidopiopi@gmail=2Ecom=2E ( https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2148?usp=3Demail )

Change subject: Implement multil=
ine responses for pkcs11-id commands
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 8: Build-Request+1

(1 comment)

Patch=
set:

PS8: 
Looks good, let's see if this button works ;-)



-- 
To view, =
visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2148?usp=3Demail
To unsubs=
cribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2En=
et/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: openvp=
n
Gerrit-Branch: master
Gerrit-Change-Id: I09e55085cde6dbc0040e111a42128527=
d59832b8
Gerrit-Change-Number: 2148
Gerrit-PatchSet: 8
Gerrit-Owner: opidop=
iopi@gmail=2Ecom
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>=

Gerrit-Reviewer: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-Reviewer: S=
elva Nair <selva=2Enair@gmail=2Ecom>
Gerrit-CC: Frank Lichtenheld <frank@li=
chtenheld=2Ecom>
Gerrit-CC: Yuriy Darnobyt <yura=2Euddr@gmail=2Ecom>
Gerrit=
-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attenti=
on: Selva Nair <selva=2Enair@gmail=2Ecom>
Gerrit-Attention: opidopiopi@gmai=
l=2Ecom
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-=
Attention: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Attention: Yu=
riy Darnobyt <yura=2Euddr@gmail=2Ecom>
Gerrit-Comment-Date: Tue, 01 Dec 202=
6 16:46:51 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: Yes

--LB0i9lN9vW4=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld, Selva Nair, Yuriy Da=
rnobyt, opidopiopi@gmail=2Ecom=2E </p>
<p>Gert Doering has posted comments =
on this change by opidopiopi@gmail=2Ecom=2E</p><p>Patch set 8:<span style=
=3D"border-radius: 3px; display: inline-block; margin: 0 2px; padding: 4px;=
background-color: #d4ffd4;">Build-Request +1</span></p><p><a href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/2148?usp=3Demail">View Change</a></p><=
p>1 comment:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"ma=
rgin: 0; padding: 0;"><p>Patchset:</p><ul style=3D"list-style: none; paddin=
g: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bot=
tom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2148?tab=
=3Dcomments&amp;usp=3Demail">Patch Set #8:</a> </p><p class=3D"blocks" styl=
e=3D"white-space: pre-wrap; word-wrap: break-word;">Looks good, let&#39;s s=
ee if this button works ;-)</p></li></ul></li></ul><p>To view, visit <a hre=
f=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2148?usp=3Demail">change 21=
48</a>=2E To unsubscribe, or for help writing mail filters, visit <a href=
=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p=
><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscop=
e itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link ite=
mprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2148?usp=
=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<=
div style=3D"display:none"> Gerrit-MessageType: comment </div>
<div style=
=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:non=
e"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change=
-Id: I09e55085cde6dbc0040e111a42128527d59832b8 </div>
<div style=3D"display=
:none"> Gerrit-Change-Number: 2148 </div>
<div style=3D"display:none"> Gerr=
it-PatchSet: 8 </div>
<div style=3D"display:none"> Gerrit-Owner: opidopiopi=
@gmail=2Ecom </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schw=
abe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> =
Gerrit-Reviewer: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div s=
tyle=3D"display:none"> Gerrit-Reviewer: Selva Nair &lt;selva=2Enair@gmail=
=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-CC: Frank Lichtenheld=
 &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit=
-CC: Yuriy Darnobyt &lt;yura=2Euddr@gmail=2Ecom&gt; </div>
<div style=3D"di=
splay:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=
=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Selva Nair=
 &lt;selva=2Enair@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerri=
t-Attention: opidopiopi@gmail=2Ecom </div>
<div style=3D"display:none"> Ger=
rit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div =
style=3D"display:none"> Gerrit-Attention: Frank Lichtenheld &lt;frank@licht=
enheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Yuri=
y Darnobyt &lt;yura=2Euddr@gmail=2Ecom&gt; </div>
<div style=3D"display:non=
e"> Gerrit-Comment-Date: Tue, 01 Dec 2026 16:46:51 +0000 </div>
<div style=
=3D"display:none"> Gerrit-HasComments: Yes </div>
<div style=3D"display:non=
e"> Gerrit-Has-Labels: Yes </div>

</body></html>
--LB0i9lN9vW4=--


--===============4933338343896228680==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4933338343896228680==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4933338343896228680==--

