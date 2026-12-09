Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B2A4606A31D
	for <openvpn-devel@archiver.kernel.org>; Wed,  9 Dec 2026 18:27:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=aiZsJZom;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=dxMdmz2s;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=fl4EnwIa;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=C0hLx5ey
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RkgtPdNFEQ1WGhho+Fi3dB9AUNiDrVJkwnEu0gfOV8Y=; b=aiZsJZom+dYDvox6S68oEj1zMT
	RcQqMmt8vTIbBNv4k8tx5kW7YMXe+gUcPIcVo2ZCv64pVJzw2nDC1Uy7kYTbW36JpHKb/jXMUBPxY
	EFgK2HFsEiN4BOifcnhdQfwiWnwDH1f6VhK6sjXREBKBgVqkdtx7a1vQK9KdsRQ1L6aA=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xbMOD-00000000403-11aE;
	Wed, 09 Dec 2026 18:27:41 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xbMOB-000000003zx-3v7X
 for openvpn-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 18:27:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=PnvKbarXdLCKWRiyNX3OjgUqYjJ+bXq8LLY+2WyzI+s=; b=dxMdmz2sBO1TyiVTwQLycialOo
 5ArRULtzn5BZ7LeVs6UoC8Vam0OkncMR9x4em3A48S13oLnGzuhlNLAvM0QTdFKj48qO8puggmirY
 VJPTcmWxZF/JfkCLKF5m72RPH410PJcBGzNZq7ZAXheN5mF5rlwUqlzLIw379nV/ogx0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=PnvKbarXdLCKWRiyNX3OjgUqYjJ+bXq8LLY+2WyzI+s=; b=fl4EnwIaJqbkK2MHmwUcpep2wc
 0b7kpwKiHdpBqSk/AiNliPat9qWpcndHPph8pDM6amPfGGbp5fiu012v74e+I5W5zu6RLFFdHO2e/
 hbXyROP2rTNp63u0XQ2Vxk1cdrwHNcXAGnKkEpJTBPjLzsz6gaFigXXndvKc1cr4/xZ4=;
Received: from mail-wm1-f47.google.com ([209.85.128.47])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xbMOA-000000003OX-1FaC for openvpn-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 18:27:39 +0000
Received: by mail-wm1-f47.google.com with SMTP id
 5b1f17b1804b1-4bba5e17cbeso10456655e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 09 Dec 2026 10:27:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796840852; x=1797445652; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=PnvKbarXdLCKWRiyNX3OjgUqYjJ+bXq8LLY+2WyzI+s=;
 b=C0hLx5eynMuFclmqwNLWs9/Twu29HoUDZHnhtuAd+X1JmKxoWkxwMBmt+l6kK01FkW
 jnH1jvnQS381p6uzamZaPw59wMMNQDnS877RxjIDz9e7vGyxQgU1w1Hw14nxmTtFjGoL
 sd8R7vS4ZiU0CJfjTz78N4k7q6jRXfpB0QbFup93u0kFk5i9E/Mo8VPNByyLdjmd1mOb
 7xcr9tcvATLYIcFBCB+qns9rdDiexwWdKnVjIG2aqKHkKTd8WyotghDcxaZryKtAXnCM
 AqPWwicPOhlepJn12apyJzeLgq0Nsu/Whzo2vt5YBvbEz82f4XWPyXjvK+yqF0008afV
 w2SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796840852; x=1797445652;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=PnvKbarXdLCKWRiyNX3OjgUqYjJ+bXq8LLY+2WyzI+s=;
 b=RnHl54kRlM6Di6lGnpdRkhN8v7wboPAjt3pym4nwhHGpD88oQpM6qDsgo65HB4yGhv
 9nU8RQS7wH6s2lqxfL36fKpmhwJTsmqjpLzyP6d/D0sQqtcw6t3SYD/zCPczQldDGKfh
 LhBzUNzawn7B6+H0qqiLPBtcj0Us/tQ6amKN2oDWkZaOSw3v39ndUXSsL0gQ3rXngVTP
 b0BCS78X4YaSUibt6zoYCn9G75XSU20eGgn6QRwdRhLCvALm8bwcEKo3iWO6dWUrnSDe
 jxo/PC7d3aeiwz2BgYJzX+IOY/4kS+2Uw2txvwHYbkSIJ4qK3Dw6FKXxc5ZLCDTQW4Hq
 wjIQ==
X-Forwarded-Encrypted: i=1;
 AL+hErH1kBeI58XYLZwc7yNErTBq4RObaazpQI0YNta6oWTRcr0r2R2fJXm9WmwXufZ/HDeSlm38cS9UFtEL6AHq@lists.sourceforge.net
X-Gm-Message-State: APuU4Z/MZO8zli0B4zwLfbB4DlOhs9ndl704nz/8D9MQhpFh2u829Hi1
 kTRTabQdw+0rQz6FIVnPbR6SpczUZNmoW4AurMZ1klfkp/Wiv8qFi/yfkfP8hQA6vAffnDQUa5U
 RmJloTVvkACokBZvYoHtHtO3kxgi7ypHFz2Rs7N0wTBqGmtvvsERjiSNrNrDL9/S7KA78
X-Gm-Gg: AZFdTZeE1c1cXowh3J4xrhuigpB1KvKP1Sz2Cx0+T1GlkXIySupbmSh2yR92zrrc0t+
 ujo/e6GIL2GuLJdwL/9JvOMhWIVZN3I7yJSz9tndvV2EghBqKHvcWCfrX+g7xxKuF46E7NtYkdF
 QlFzymOIp2SmrnrkOkc3/47QSO/X6cgKZC+FBezqzhjpkCFKz4Udw9zPURFNiF2KZOd2M8jbSI8
 J4100OiYQAkHACsS4c63p3xlKhmymsNqkuRcsBJxHV31Ae9H/opolmLnBFNBFSE4IVgSgSxFghK
 a0wFf+gDRGCELLSiqW9dEO/3PSXg2JZGjPUiFW+dy5f+Sy1GeYBMDknLpXL98RiFTjcFY4TZGFL
 ZQELXkXUtm0Kd/0acFgmi41cKGEX97jfUB0dIJljq+/OMjDe/cf5LvXpNlqmPz/4/r63t3beKb1
 uQL57st+tDwmUOgnw8893QWlfzqCvwDN2YiFhKenxbpDvN9KpYjkjgBR8FFrvs02IR/Y+vC++Ay
 SYmsrdgCMD7ueXnmlugv2aLU40oFc+/lL4dRFc5Fih3hjS502TFvJYpuxvgTBr0hPsPdvfwY+zw
 Aqaa6X/M2+vW+ZEHUkvmj6ldrb1biaxGjfN6CSSajlcnZCu/glhKp5HAas/rfn6qSVVCgTc1rJV
 T9TADdH4Efc6nOAmw2gcvA8vd1vsKjb8g/8MwfkDsJhrXLZFJZDNoc70ahkrCTrFhv7/wjvnz3V
 iKgiVCTLIWE58YaA==
X-Received: by 2002:a05:600c:c104:b0:4bb:e287:f4f3 with SMTP id
 5b1f17b1804b1-4bc151a4671mr12469125e9.15.1796840851261; 
 Wed, 09 Dec 2026 10:27:31 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e1c18ddc47sm376731f8f.11.2026.12.09.10.27.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 10:27:30 -0800 (PST)
X-Google-Original-From: "Lev Stipakov (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 9 Dec 2026 18:27:29 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 4
X-Gerrit-Change-Id: I00032bd06b32bbc18bce092e2ebd1ec0c5c7b907
X-Gerrit-Change-Number: 2395
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2395?usp=email>
X-Gerrit-Commit: 3b369bc3aeac323c2d9b0aec45f09e2dfab44f8e
X-Gerrit-Comment-Date: Wed, 9 Dec 2026 18:27:29 +0000
In-Reply-To: <gerrit.1796232760000.I00032bd06b32bbc18bce092e2ebd1ec0c5c7b907@gerrit.openvpn.net>
References: <gerrit.1796232760000.I00032bd06b32bbc18bce092e2ebd1ec0c5c7b907@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MjMyNzYwMDAwLkkwMDAzMmJkMDZiMzJiYmMxOGJjZTA5MmUyZWJkMWVjMGM1YzdiOTA3QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <f3449a4688e490b4587aece3105176a4eac1f1f8-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 2.0 (++)
X-Headers-End: 1xbMOA-000000003OX-1FaC
Subject: [Openvpn-devel] [M] Change in openvpn[master]: probe: Move the
 probe TLV rules out of the generic TLV layer
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Lev Stipakov \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: lstipakov@gmail.com, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Lev Stipakov \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============0194204158856999080=="
X-Spam-Status: No, score=-1.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0194204158856999080==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="8CCvzCSaaJQ="; charset=UTF-8

--8CCvzCSaaJQ=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E=


Lev Stipakov has posted comments on this change by Lev Stipakov=2E ( http=
s://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2395?usp=3Demail )

Change subject: =
probe: Move the probe TLV rules out of the generic TLV layer
=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 4:

(1 comment=
)

File tests/unit_tests/openvpn/test_probe=2Ec:

https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2395/comment/661454e6_f07c4e0b?usp=3Demail :
PS3, Line 3=
65: test_probe_find_rejects_unknown_mandatory(void **state)
> Identical to =
`test_probe_request_find_rejects_unknown_mandatory`=2E One of them should b=
e dropped=2E
Done=2E Dropped test_probe_find_rejects_unknown_mandatory=2E

=


-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2395?usp=3D=
email
To unsubscribe, or for help writing mail filters, visit https://gerri=
t=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-=
Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I00032bd06b32bbc18=
bce092e2ebd1ec0c5c7b907
Gerrit-Change-Number: 2395
Gerrit-PatchSet: 4
Gerri=
t-Owner: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe=
 <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvan=
c@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforg=
e=2Enet>
Gerrit-Attention: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Ger=
rit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Dat=
e: Wed, 09 Dec 2026 18:27:29 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Label=
s: No
Comment-In-Reply-To: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>

--8CCvzCSaaJQ=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E </p>
<p>Lev Sti=
pakov has posted comments on this change by Lev Stipakov=2E</p><p><a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2395?usp=3Demail">View Chang=
e</a></p><p>1 comment:</p><ul style=3D"list-style: none; padding: 0;"><li s=
tyle=3D"margin: 0; padding: 0;"><p>File tests/unit_tests/openvpn/test_probe=
=2Ec:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0=
; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https:/=
/gerrit=2Eopenvpn=2Enet/c/openvpn/+/2395/comment/661454e6_f07c4e0b?usp=3Dem=
ail">Patch Set #3, Line 365:</a> <code style=3D"font-family:monospace,monos=
pace">test_probe_find_rejects_unknown_mandatory(void **state)</code></p><p>=
<blockquote style=3D"border-left: 1px solid #aaa; margin: 10px 0; padding: =
0 10px;">Identical to `test_probe_request_find_rejects_unknown_mandatory`=
=2E One of them should be dropped=2E</blockquote></p><p class=3D"blocks" st=
yle=3D"white-space: pre-wrap; word-wrap: break-word;">Done=2E Dropped test_=
probe_find_rejects_unknown_mandatory=2E</p></li></ul></li></ul><p>To view, =
visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2395?usp=3Demai=
l">change 2395</a>=2E To unsubscribe, or for help writing mail filters, vis=
it <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings=
</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><di=
v itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"=
><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/=
2395?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div><=
/div>

<div style=3D"display:none"> Gerrit-MessageType: comment </div>
<div=
 style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"displ=
ay:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-=
Change-Id: I00032bd06b32bbc18bce092e2ebd1ec0c5c7b907 </div>
<div style=3D"d=
isplay:none"> Gerrit-Change-Number: 2395 </div>
<div style=3D"display:none"=
> Gerrit-PatchSet: 4 </div>
<div style=3D"display:none"> Gerrit-Owner: Lev =
Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> =
Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<di=
v style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc=
@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-d=
evel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"d=
isplay:none"> Gerrit-Attention: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2E=
org&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe =
&lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerr=
it-Comment-Date: Wed, 09 Dec 2026 18:27:29 +0000 </div>
<div style=3D"displ=
ay:none"> Gerrit-HasComments: Yes </div>
<div style=3D"display:none"> Gerri=
t-Has-Labels: No </div>
<div style=3D"display:none"> Comment-In-Reply-To: R=
=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>

</body></html>
--8CCvzCSaaJQ=--


--===============0194204158856999080==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0194204158856999080==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0194204158856999080==--

