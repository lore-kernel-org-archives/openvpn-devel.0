Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5818606A31F
	for <openvpn-devel@archiver.kernel.org>; Wed, 30 Dec 2026 14:10:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Sgiq4dca;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=XoPGPcwI;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=b+Kp+kVJ;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Qv0gEqqX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=g2Ai+DkqFyuwcd8/B3wBuPKwrDX0Dk6Q9pRBy1yDFoo=; b=Sgiq4dcarPRXGb32LB6VykxhmF
	NlpM+Ti3rFiv3VhSP1BViLYRIqgNmaywv1ihuKg76RKBOW7/Z8QIHrDIp06ZzSSvLyXWhD5nRhp8n
	x/BNcgl7FO6W4qVAg9vL5s3oeVvteE1g8ybEjVRwC2zV/sBOS4aEV2Kc2w8i7O1LqHIU=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xiuNT-000000002p2-0aEQ;
	Wed, 30 Dec 2026 14:10:07 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xiuNQ-000000002ov-12pX
 for openvpn-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 14:10:04 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=wFcxl5tuMJvLmecFJCRhmLORHWwMrAkKC2LA0n+gszQ=; b=XoPGPcwIXTA07DI1/4N4IPiK2k
 OVyvw0cWdwzK4hZfn2DAauo15NkcmWGVk8rsGHpLRGTWhvVEJhO5s1v1xP2dgNp4dqxEYsTsSlxtN
 63DANGK2jNX9YG1VGRTOVlEf+YSd88mHKOt0rqIncYRMG+sc+Kx2vkpr069QKC+jF9wE=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=wFcxl5tuMJvLmecFJCRhmLORHWwMrAkKC2LA0n+gszQ=; b=b+Kp+kVJitCDLQzycNm9fnJTnM
 E3qB6XQCFwxXbEmdMVom/dnMP20VMrptu5gXcpqAOolvZm51FePFbnmQlAHegQn5VHOPJ0/gHOmLu
 NuSE6BhTw9lTIa1A2/kEBwpjwlrjDaO90HdrsCZOxkRJy5SYeksTK3gbObmKkvVzJrY0=;
Received: from mail-wm1-f41.google.com ([209.85.128.41])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xiuNP-0000000024v-1O8r for openvpn-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 14:10:04 +0000
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4bdd71a0288so46405215e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 30 Dec 2026 06:10:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798639797; x=1799244597; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=wFcxl5tuMJvLmecFJCRhmLORHWwMrAkKC2LA0n+gszQ=;
 b=Qv0gEqqXJpsmgu8Qi8x0fE2BMTgWddFVOzdVUFOpi0M6fF1EAajpd6V6EKL3Pab/le
 FC33B8jrzphNQE590V3JniApeRyee00Ph+uiv1sOuzaMBkGGV2ScXowVushpVeoEQffb
 YTljXRuBDd5l4mm6Tg/SQiziEXT01BlpRFMC0I8CPIhey+6bqneW9siQ8CRf2bXwYPTF
 avPxJvecd2uJFRnb8oJvleOvcaqTpXe6yhzbWRQbfn4uwbMEeuP4Lq48oM5UrRwp2vry
 J5adGqKLJP9ePbRlgXJmnNpOz3BdFIf/exI19h0ytszEQ7IQskppqg4OWDXEAH8iNxcB
 ErbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798639797; x=1799244597;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=wFcxl5tuMJvLmecFJCRhmLORHWwMrAkKC2LA0n+gszQ=;
 b=y8T7SzklfRqk5I8x2SD9SZVE63/kErLDPJhIO7bmR5zz8uzYIh8k09JnfAgGZH0rpK
 GnAPOd10nKc+4dS+UYcDFtZB/vY3kNrzUGR25hNK1/C8UOznuq3z3R350ixiYY7ACcTg
 oafgprdwJjW5TgqORzhiTGANynU0Jdt6RS4/jcsvij1kFOK45u73yjut8YePn4yPFbYJ
 //6qIQ5ooJJSTrHRmU8DDKQ51n5wuoH25WcBhWLGeE6ZBWY8D3Bo3M9eLyiYNOemgJON
 DBVmpJGC5vRUPp7rxIeR8TarX7r3nyg98hFLN/UKq8hqJlUAUf8+8XbbnWolFzc04n4n
 HNkA==
X-Forwarded-Encrypted: i=1;
 AL+hErGNH77xJ/8e8OV4zhLx2BHpmbS72WZ+9zcjw3XtHxpvX7TxpvsZtSBQT6pmb4C4c9IVDtNT0fptci4xnOjA@lists.sourceforge.net
X-Gm-Message-State: AB4q+uHLCzoZ2u2zJ7M9U1Vcc4EdWA4Ubw0PXFT1Q9zpizU+4v5fmOGa
 VqGsY8SFjus/L64/ogeWFIKRgrIYR5ikV/yKi5IAl2JjXBQYexMnrKjo2xPEHdWgnO2p2u+nx4X
 pjBZ7/qKriFdMyWavmh+KBUXANwoJzm7LlIQUaFsVgQlXqkzzw3CzaRoTwzzpIM1DvkDWQcXO+w
 nyVzFazQ==
X-Gm-Gg: AZFdTZdwM4y/tH6l1TmrUPhxsPLw41JriyXe0VpCKEBr9Km7Fd0kr0fViVGh9WBUZDt
 0EW6toRWTN+gVJ9LDoV8XRECW7daotkezXTdcAPx9MTBTjCO2FRDEiIa4DqiZtC7aAOrybE0FDv
 ZY/vAuani7sVvTT6mZMnEkRlJJt9l4Z+TeayDcT45RQxpbkOyJ71oCkNX9DbFCf4QjuDnSK5cBQ
 pvYm7GNudmYkOMGj8hsziWAW0+g85YVT6To22tMDQO6gqFQXAdtImvpi0FmOmg0tFQizdR8gZga
 evkCjXAwTDg34p0GoL9ahS5M79F23UAUJQ6jTsQDHlD+fCgCKazayjTvzbMxhTL6Wl+f/E8YI6u
 K0azjDzXrrh7xFtXB0HBBMtHDp3S85uFSbH08XaX4lZ4xIXpFSeyUprcKHAZsAtjYzGxNqtZBkt
 qc3eG69OQXltZXbxwaEAzO2HKlXN96sXE6OZn4no+69Xv5nAQtNVqOVFHJ92SUXbWLrjtpRwOi1
 4AJ/G3x3gMg7s6JHfhzH8nY2AUaOobGDOTlcEPsGPsCD2J6u178BCftmf6+1OkUdUnlFqJlWScA
 91LkojyQ8B+n4OxE0Kmzk8mFDQm7Xj8Q8/FWm+erpTKGm+EzFKTbJ6ZEav7T1hG0LcHv5L7tZX8
 g5+znFX64QI5bJ2GYr+P3wgbFRXsqF2+iJmi0AEfYy8c5pZSIKwmvqG/KAmkCMfnyc++l1f2FqN
 wNiDB4CMqBEvs+M/RCanaSQlvy5m74mIJfRtxJvw==
X-Received: by 2002:a05:600c:46c9:b0:4bd:c706:71c6 with SMTP id
 5b1f17b1804b1-4bdcf895a1dmr440216205e9.7.1798639796678; 
 Wed, 30 Dec 2026 06:09:56 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4edd25sm846353325e9.11.2026.12.30.06.09.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 06:09:56 -0800 (PST)
X-Google-Original-From: "Steffan Karger (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 30 Dec 2026 14:09:55 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Ica7bf6b06145a2fb944ae6eb40741611d60e2ffb
X-Gerrit-Change-Number: 2513
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2513?usp=email>
X-Gerrit-Commit: ae607426be58f59edcceced01f8c9950a1e66d28
X-Gerrit-Comment-Date: Wed, 30 Dec 2026 14:09:55 +0000
In-Reply-To: <gerrit.1798639605000.Ica7bf6b06145a2fb944ae6eb40741611d60e2ffb@gerrit.openvpn.net>
References: <gerrit.1798639605000.Ica7bf6b06145a2fb944ae6eb40741611d60e2ffb@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4NjM5NjA1MDAwLkljYTdiZjZiMDYxNDVhMmZiOTQ0YWU2ZWI0MDc0MTYxMWQ2MGUyZmZiQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <1dc2bf2b90ebc79ad1bc3e6a130ddd48215086b5-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xiuNP-0000000024v-1O8r
Subject: [Openvpn-devel] [M] Change in openvpn[master]: Add a security
 policy and threat model
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Steffan Karger \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: steffan@karger.me, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Steffan Karger \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============3195824248330466849=="
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3195824248330466849==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="qBz9gzPr1pM="; charset=UTF-8

--qBz9gzPr1pM=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Steffan Karger has p=
osted comments on this change by Steffan Karger=2E ( https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/2513?usp=3Demail )

Change subject: Add a security pol=
icy and threat model
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E


Patch Set 1:

(1 comment)

Patchset:

PS1: 
So this is my attempt =
to create a brief threat model, to reduce the gazillion reports we're recei=
ving on security@ somewhat=2E

This is an RFC, so let the bikeshedding begi=
n!



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2513?us=
p=3Demail
To unsubscribe, or for help writing mail filters, visit https://g=
errit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Ger=
rit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ica7bf6b06145a=
2fb944ae6eb40741611d60e2ffb
Gerrit-Change-Number: 2513
Gerrit-PatchSet: 1
G=
errit-Owner: Steffan Karger <steffan@karger=2Eme>
Gerrit-Reviewer: Arne Sch=
wabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@l=
ists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2=
549=2Eorg>
Gerrit-Comment-Date: Wed, 30 Dec 2026 14:09:55 +0000
Gerrit-HasC=
omments: Yes
Gerrit-Has-Labels: No

--qBz9gzPr1pM=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Steffan Karger has posted com=
ments on this change by Steffan Karger=2E</p><p><a href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2513?usp=3Demail">View Change</a></p><p>1 comm=
ent:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0;=
 padding: 0;"><p>Patchset:</p><ul style=3D"list-style: none; padding: 0;"><=
li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px=
;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2513?tab=3Dcomment=
s&amp;usp=3Demail">Patch Set #1:</a> </p><p class=3D"blocks" style=3D"white=
-space: pre-wrap; word-wrap: break-word;">So this is my attempt to create a=
 brief threat model, to reduce the gazillion reports we&#39;re receiving on=
 security@ somewhat=2E</p><p class=3D"blocks" style=3D"white-space: pre-wra=
p; word-wrap: break-word;">This is an RFC, so let the bikeshedding begin!</=
p></li></ul></li></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2513?usp=3Demail">change 2513</a>=2E To unsubscribe, or =
for help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2E=
net/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"htt=
p://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=
=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2513?usp=3Demail"/><meta itemprop=3D"nam=
e" content=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerr=
it-MessageType: comment </div>
<div style=3D"display:none"> Gerrit-Project:=
 openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<=
div style=3D"display:none"> Gerrit-Change-Id: Ica7bf6b06145a2fb944ae6eb4074=
1611d60e2ffb </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2513=
 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div style=
=3D"display:none"> Gerrit-Owner: Steffan Karger &lt;steffan@karger=2Eme&gt;=
 </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne=
-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: o=
penvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div st=
yle=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc25=
49=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: Wed, =
30 Dec 2026 14:09:55 +0000 </div>
<div style=3D"display:none"> Gerrit-HasCo=
mments: Yes </div>
<div style=3D"display:none"> Gerrit-Has-Labels: No </div=
>

</body></html>
--qBz9gzPr1pM=--


--===============3195824248330466849==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3195824248330466849==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3195824248330466849==--

