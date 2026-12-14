Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3A63606A31D
	for <openvpn-devel@archiver.kernel.org>; Mon, 14 Dec 2026 16:12:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=EUuGQf/Y;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=TNnEIiIP;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=IMhdzMkO;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=AT33GK90
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=x3AlgmRNUIMS/siAgM9CuLG5i4fYKZ8yiZqppiS40kE=; b=EUuGQf/YncFagDh0AN40dvilLz
	oD5WxqZI2DvsfL78krHrGX0FubGeDUUbj3XyN60u0M8cHm6QZHPgs7mNlmySCh/qnCdT59zf9skF1
	jBrok23xq3Ee3mC2EDXQHz/ZcO0qI/3oNCmWxX+9PUZ0yNbxcm+P7k/cTWIpUmy1knZU=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xd8f7-000000000Ef-3J9x;
	Mon, 14 Dec 2026 16:12:29 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xd8f6-000000000EY-2qEj
 for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 16:12:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=+rkd3gQpn9bKWkdpSZ/aUIkvu88D4j3JCPFWo4Rbg24=; b=TNnEIiIP1jCmve75DveNveXoED
 Yqp2PmqICsjUM7aZsKlpCckC1NT+euzaYxgp28/64NTkxhrFzQUrv81PNr+2Ij34A3So9EcoiGCLD
 Ixz/ig+kBRVFvyA9EemiAG9x8kAQz/6FdLANAMdquRK0c3wgR2HgR05CuAND1vihJEjI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=+rkd3gQpn9bKWkdpSZ/aUIkvu88D4j3JCPFWo4Rbg24=; b=IMhdzMkOFPhWQqzCSE9WQ2GP3/
 n4AyVYAgI6cOHw1KQckqMMCyYU+J0+hSGtDGzXCnHkPdFp+gvJ9YiB2uUb0y8msin57u766dx+VW0
 4vHP45mSFl2ieEz9tHfdVPWB3jXrJRHEEz4d7ZPp9I5CKcljbfuZMrnnf9XFALSP48f4=;
Received: from mail-wr1-f51.google.com ([209.85.221.51])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xd8f3-000000007ju-4B4F for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 16:12:28 +0000
Received: by mail-wr1-f51.google.com with SMTP id
 ffacd0b85a97d-4a42b34e930so2625923f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 14 Dec 2026 08:12:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797264739; x=1797869539; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=+rkd3gQpn9bKWkdpSZ/aUIkvu88D4j3JCPFWo4Rbg24=;
 b=AT33GK90MT3fhdyYJeB/xNqoNyoWcH5+cLyKmNqtQxiMeohhGNKxGg06G6DQjcTBwn
 aqcf662rs5NxTQhVIvXEU7EcomylNvrUHvNKRFhEkuag/s7S5gmG6rDepsYbEc7AbElo
 xWm/Mvmp+07/5w7Cqa59ph3J2Io6O1YE9STYS4C4dIW6gyNqC9btRt8nqS1dk1P9FptZ
 ikLCKgzw0CJPdt/epkt1gqlzcX9FZ6ilBvrI/hm117wAtzqzyfQjGAOKuo5V3Mj19dcV
 iLn0V1Ic1xfb9qdUjfvIZbisKfeGgLpiTIO/XIR12lkSQpFRp6R8leS/WkMRTLRCmhGX
 av4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797264739; x=1797869539;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=+rkd3gQpn9bKWkdpSZ/aUIkvu88D4j3JCPFWo4Rbg24=;
 b=uUqElW5zvJon2Gyus10pLdJVgHiHawmXtsfP+zHCToZy6rkDXZHMHnI3ddMFG/sUQ+
 e5HreiWrsL4qrs3X2CxjqnANNO+dARwA3SNarakP7MR6vvdPP2LoFZPO7L3GipuoZ5Ps
 Rq79Wmy+FKIy5ySdA2EDqjvUOwboTVNrMsijC+Javs2iIWcIVuE9eJgPcmRmZzRN6uDp
 zzm0WntduYkJ/U4DJKnnTEjRWJSuMjSsjyl5hhqWlQuQaLFKnrfWu8zW8geyV+O1VVo5
 J+SKolEFQKBfugFZN3QairhgefHUGHS2wIxRUsICrZugBkrYvIWZp8ObzFWRmp+GsYqG
 GgHQ==
X-Forwarded-Encrypted: i=1;
 AL+hErF/8cWStOV+hdXpE52dzWtHsIIgO051kzTU6IacFw8HTeAoYU+ALhKJutRnMiAvvXDSc3YWH45dptP5V2yL@lists.sourceforge.net
X-Gm-Message-State: AB4q+uFCPzDhE09ObIF1mkqKUOShP1/w+qRpqnWIj0J9W3kNwEFxoTf4
 scR3TmBiKmGEkRCu6HumfmkO43xLhfJRr9GrJF4wFuWVUvzs2MaAlMm9qVWqyO1DwYd1aV1SlvQ
 ZJLa9ExKk3Uf8wxbFmMe41HV8CGHPrOQQp/8+nMOUdQ4L21uD4lULMatJtmWQAS5+SLbF
X-Gm-Gg: AZFdTZcQfa1Mdh6Lkl6rw/6mToCx44Oi8Zu+dPbMza3h2lCnsB/8Tq6hFovaDnkF2u3
 WxZ3oRzKicE8d+jxYHOJ9B0FWuwDuS+RQtXQ6Sl3C6ZX6YIWd7P3+C4PHUiilfEfyyu6lFTxSl5
 9ZJNBVA0QVddeK/A91qgQbtr8Jq8LRdIJNhGCDztgjsTV1wtQvUHNEEqvHtVvEih+xq/U/MPE4V
 yW2tYRgrP3abNdlU9rjsOvHHCXj1WjxKZZuCbVWZlkcmXQpgfVUndAz+g1uEdrLltDp3FNPdgQZ
 6Zgd6Tl31xS/rUlvPjQtsjvutqTqwAmhtfpPsLcLtDCknxNBYywGccTCTgyGeBnhq4+PqAsaukg
 DSBTUfz8LZOV8mhY35keilY31N0VAuhVtBLZwCGjjyyaoqtRVEqSm8Pr/7jn/QfeF6E95qDH6Xj
 pOzNr2CWUcbmIyIqeLPQeMzsBKQG8N1R4+UbHtz+zJovtHuhdh5gewjmtzByLV+eMdzRaEUqWKD
 9QuUFj4xDvSueUVWsl18s7tendPZBf8vGYYazdt4u6yC+26sGw/2dkr5GUUVP69E4OY8GmKEusI
 USJWZNBeGxPvDToWRdtmvpIpgD/PXO2DlONmq4CYZywsCu+sQR25nFQzg3RHVb7bKD95Pn7iwT8
 UIvuS7MTUbAu3QibYoSrzkkq/urYwwSmQF5qnBtiJIL1MKGEh0rYpyp2THM8so6uzhtJ6jnEdgB
 bCcLH6THIZWkbzvwSCy5siHBSLCAlxDCeairiFKqFcGbq4pU89BcDUK0n4jGM=
X-Received: by 2002:a5d:5f81:0:b0:49f:800e:aefc with SMTP id
 ffacd0b85a97d-4e4e5492752mr11755036f8f.14.1797264739082; 
 Mon, 14 Dec 2026 08:12:19 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64c209b4asm11153552f8f.16.2026.12.14.08.12.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 08:12:18 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 14 Dec 2026 16:12:17 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: I73dc52dcc1196b57d672ff2303380f5ec9215a43
X-Gerrit-Change-Number: 2373
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2373?usp=email>
X-Gerrit-Commit: 1df5e2a50dc1386ec2397e099a5e4ae678cad2fb
X-Gerrit-Comment-Date: Mon, 14 Dec 2026 16:12:17 +0000
In-Reply-To: <gerrit.1796039507000.I73dc52dcc1196b57d672ff2303380f5ec9215a43@gerrit.openvpn.net>
References: <gerrit.1796039507000.I73dc52dcc1196b57d672ff2303380f5ec9215a43@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MDM5NTA3MDAwLkk3M2RjNTJkY2MxMTk2YjU3ZDY3MmZmMjMwMzM4MGY1ZWM5MjE1YTQzQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <6546762a650f9ca06503ee0cd3d84b098b20ac4c-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xd8f3-000000007ju-4B4F
Subject: [Openvpn-devel] [S] Change in openvpn[master]: openvpnserv: read
 the whole SearchList in HasValidSearchList()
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
 openvpn-devel@lists.sourceforge.net, heiko@ist.eigentlich.net,
 gert@greenie.muc.de
Cc: "Frank Lichtenheld \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============4010283892965440179=="
X-Spam-Status: No, score=-4.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4010283892965440179==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="GUKwi9lzGnE="; charset=UTF-8

--GUKwi9lzGnE=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Heiko Hund, R=C4=83zvan=
 Cojocaru=2E

Frank Lichtenheld has posted comments on this change by R=C4=
=83zvan Cojocaru=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2373?usp=
=3Demail )

Change subject: openvpnserv: read the whole SearchList in HasVa=
lidSearchList()
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E


Patch Set 3: Code-Review-1

(1 comment)

File src/openvpnserv/interac=
tive=2Ec:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2373/comment/d70495bd=
_c9ecd1f3?usp=3Demail :
PS3, Line 1306:             if (isalnum((unsigned c=
har)data[i]) || data[i] =3D=3D '-' || data[i] =3D=3D '=2E')
isalnum argumen=
t is "int", isn't it?



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2373?usp=3Demail
To unsubscribe, or for help writing mail filte=
rs, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-Messa=
geType: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change=
-Id: I73dc52dcc1196b57d672ff2303380f5ec9215a43
Gerrit-Change-Number: 2373
G=
errit-PatchSet: 3
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg=
>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewe=
r: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Heiko Hund =
<heiko@ist=2Eeigentlich=2Enet>
Gerrit-CC: Gert Doering <gert@greenie=2Emuc=
=2Ede>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
G=
errit-Attention: Heiko Hund <heiko@ist=2Eeigentlich=2Enet>
Gerrit-Attention=
: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Attention: Arne Schwa=
be <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Mon, 14 Dec 2026 16:12=
:17 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: Yes

--GUKwi9lzGnE=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Heiko Hund, R=C4=83zvan Cojocaru=2E </p=
>
<p>Frank Lichtenheld has posted comments on this change by R=C4=83zvan Co=
jocaru=2E</p><p>Patch set 3:<span style=3D"border-radius: 3px; display: inl=
ine-block; margin: 0 2px; padding: 4px;background-color: #ffd4d4;">Code-Rev=
iew -1</span></p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2=
373?usp=3Demail">View Change</a></p><p>1 comment:</p><ul style=3D"list-styl=
e: none; padding: 0;"><li style=3D"margin: 0; padding: 0;"><p>File src/open=
vpnserv/interactive=2Ec:</p><ul style=3D"list-style: none; padding: 0;"><li=
 style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"=
><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2373/comment/d70495b=
d_c9ecd1f3?usp=3Demail">Patch Set #3, Line 1306:</a> <code style=3D"font-fa=
mily:monospace,monospace">            if (isalnum((unsigned char)data[i]) |=
| data[i] =3D=3D &#39;-&#39; || data[i] =3D=3D &#39;=2E&#39;)</code></p><p =
class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">is=
alnum argument is &quot;int&quot;, isn&#39;t it?</p></li></ul></li></ul><p>=
To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2373?u=
sp=3Demail">change 2373</a>=2E To unsubscribe, or for help writing mail fil=
ters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail"=
>settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMes=
sage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/Vi=
ewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/o=
penvpn/+/2373?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"=
/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment </=
div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=
=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"=
> Gerrit-Change-Id: I73dc52dcc1196b57d672ff2303380f5ec9215a43 </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Number: 2373 </div>
<div style=3D"disp=
lay:none"> Gerrit-PatchSet: 3 </div>
<div style=3D"display:none"> Gerrit-Ow=
ner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Frank Licht=
enheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> =
Gerrit-Reviewer: Heiko Hund &lt;heiko@ist=2Eeigentlich=2Enet&gt; </div>
<di=
v style=3D"display:none"> Gerrit-CC: Gert Doering &lt;gert@greenie=2Emuc=2E=
de&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;ope=
nvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"=
> Gerrit-Attention: Heiko Hund &lt;heiko@ist=2Eeigentlich=2Enet&gt; </div>
=
<div style=3D"display:none"> Gerrit-Attention: R=C4=83zvan Cojocaru &lt;raz=
vanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attention=
: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-Comment-Date: Mon, 14 Dec 2026 16:12:17 +0000 </div>
<div=
 style=3D"display:none"> Gerrit-HasComments: Yes </div>
<div style=3D"displ=
ay:none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--GUKwi9lzGnE=--


--===============4010283892965440179==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4010283892965440179==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4010283892965440179==--

