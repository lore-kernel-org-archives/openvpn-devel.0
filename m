Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34A91606A31D
	for <openvpn-devel@archiver.kernel.org>; Thu, 10 Dec 2026 13:19:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=TPXgBUQB;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=K8hTe49p;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=PTTtqRAU;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=ccnnbAeW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gw+wpGMW1WUByh4JRsfXiksQkHV8a1kFZEwAEtXH1yw=; b=TPXgBUQBfT0Rs2AcK5ufEvJcJk
	rZWNVdPGuJ6sSSZ1hKV4DpAN2H0bz1bJ+Gk7J8iVU13p1PrcK+BoM2CQZuTisdM4vEgPYHG1xmciS
	JOhtJqXVsaBEyGUZTgBsuWthPZg9E9HzQTBHBNSxz3bqBCQLemBADt8F3mrWg3MzlYBk=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xbe3e-000000004Vk-0Q6d;
	Thu, 10 Dec 2026 13:19:38 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xbe3H-000000004U4-1Izs
 for openvpn-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 13:19:15 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=5bEv0jPVILQIapOVsTXKwUEdSStD3jEDawUI5RD9xVg=; b=K8hTe49pP3D1p22tlF26Sx1n9z
 cBSxFwXeuVlWxUcprQvYkuUdFxWW4KA480HY8rcxMyMF6WUIgbHr6nxQay7SWqj49gK2YhqX5Oaq0
 c75vpSHk8cD2/DYKd47tqXN4Ef+dDRZUc7fqaaFUo8BDPyFcXHpzoMHcUmHtOjBzVF88=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=5bEv0jPVILQIapOVsTXKwUEdSStD3jEDawUI5RD9xVg=; b=PTTtqRAUiRbJHv90hoSMyaTw8Z
 TWF1gXvplXdo3967flsmRp4RfXY19zaqUHVsnEx6MYSWo1fjxgE7n7AXquPfgnvKg3gA7VcCWmtNi
 jSghZZ1Os3RgskIQPniUB1fxeoGj77CLfvddYquedTxhecl2SLidRURnbbsib43mOdE0=;
Received: from mail-wr1-f50.google.com ([209.85.221.50])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xbe39-000000000Zx-1pPA for openvpn-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 13:19:08 +0000
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-4ac109a8a12so1479124f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 10 Dec 2026 05:19:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796908741; x=1797513541; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=5bEv0jPVILQIapOVsTXKwUEdSStD3jEDawUI5RD9xVg=;
 b=ccnnbAeWS/w8IFY3xjGzhIsdRa5gwSZKfYRyUy3TBSwJ3Iw2WVTxRx3IYzeDFxhWSt
 fqlnycAyGWH7B05wAXMAKBmEx9IdYZWgR8kj9N6O7jUFDEhHJWxpHIFYhsePRF0tV3PK
 T1zRvrSzIwy96gcblzdJuOnA1tdy1kTD/3JvhAFtlg6rSDNeCHWIVVb+NJ/C86iNomfP
 I4RZam/048HTyhRibAacgootU3tVUmihDRsLtzYqPe1bzCTqdpDaCZn3pu6uPjyFu5CJ
 KQNlU2cp15T/+rn9XOWfjmmGIcNqqt+fwg/t9xByuil3S99xrjZUFOHb1i3McATMGWNR
 lrOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796908741; x=1797513541;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=5bEv0jPVILQIapOVsTXKwUEdSStD3jEDawUI5RD9xVg=;
 b=a32+KsvQALjf6P/c5jWYpD/IjuOxk36JVuyWE4PESOY0AwNaHAShRxXR9X6h20qIiB
 Q2V5MCburd1oXOIpV6rYrr6bDCkf7dQgoBpzIT1WSwK0KGUN+2ysgeIR05OwYM6F/WtC
 XjNA71fPvTQpUVaLQWFNIpooslwKlmlc7jgIZwjzz/LIXViG1ntpuWVdDM3kVjy/Kz5O
 diySfvq9L5TJwBPJP0I6P1WEWi2avhArPeVFXO94xl5MUHhYY1EoNVupzxDRIISwI2E2
 eAXp4oMjlsqPWRrKJrK53GqZD2UBh4wjMnF99KYY7ro1KQju3U8kLXWkt0kWy8h76CIJ
 lDGA==
X-Forwarded-Encrypted: i=1;
 AL+hErGZ4kxWOSlWCLQZrlPvZxH8+EDdaZW8qwzvxyy2zrMmveeVVFECIF3B8dHP2j36wUpywo0wurWNwOQCGAf/@lists.sourceforge.net
X-Gm-Message-State: AB4q+uF9y5j5Yy21krK1rik9cV4wPlfXHLov2fRUIWBETuPm+BQKxzjT
 Ts4497tzxWj8ZD11HJx09A0KjfyWn37vmrzYVO0lKFUaAb+2cUshqC0L56eI8l7xFnCS7r8emCl
 pN+zuisfahBBEebft+qih2OHM1VWOrP9foHEQbj9elt4JSHiHNnXks8zMOMbwJrZRVAzyOaQyED
 wFCvTZPw==
X-Gm-Gg: AZFdTZf9RtkuitEYiVlLlYziAAX00ajBg/Wr7UscCMRNUIMa+LLYVVh5KgDAhC704wF
 9mFeVo+Bza2PnjbhGVeWdjx3T+NmO6osKyPa8KmOJDI0WPECFmynJ986e2FddsJdVx52CuGMPHd
 ydV1K2P3hbtwGRDQpY/UTMLEtBV2Fk5MmdvZxMYTAKwGs/gYqwjVNSqjdFhEy6nWD2eH8iGRBLr
 8eQZZAnNvxImz/yJzuSbhEG0RIYt5suHN3JZw3nnCgFJSXjF2Krmc2/3qinsvrKfQZJ4lp1C7W8
 hmzLYt93T7Ty/LpCpQXKWk/eh9dpAu+c5FBz8NHeUA+gcA19BpbvMmQBLeMQjVNfnVFMncV7Ifo
 5ozaH4OtRTrNRlLCH2jaAd0nFH0/WaZu1StBn3v3vb91myhYPCS7YVGBRvrvIQQATi0yn8feipL
 bF6+/ylfEASyrrUfVgAEtlp8kmmh4eGOJcKtaVi1rHurOTnuMgW5OWHQ0WR4z75/X4+liHx0exg
 PMxdIhfj0pZIBcs9PRZxZwe46QnmQwo+UiJ7aISt8YtnWD/eydxKjZjcmT/u/GnR0Duqm3hn1ZM
 F9z9VdVHAaChwi+5kXWdyhPRSZQoAMJWKt94ISWZic27kU6vQLtwjtaDcuUq0Sz5OZeWZ5ki/Wp
 VdMDi+Cn2DjJGSHv8AofuiGZM4Z/jm4eiOVfId0jH2RLoxub/6A9jg3MIxBVb3SnAhs4D+XuTa3
 PKr6mMsMq0PUbjaus=
X-Received: by 2002:a5d:5c84:0:b0:48d:fdd0:6ce8 with SMTP id
 ffacd0b85a97d-4e03fd8e7e5mr11261611f8f.3.1796908740516; 
 Thu, 10 Dec 2026 05:19:00 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e192e12b29sm6636049f8f.8.2026.12.10.05.19.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 05:19:00 -0800 (PST)
X-Google-Original-From: "Steffan Karger (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 10 Dec 2026 13:18:58 +0000
To: Lev Stipakov <lstipakov@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 30
X-Gerrit-Change-Id: I55da68cc341bcfc707fd34ca2f84ff9b6a55501f
X-Gerrit-Change-Number: 1746
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1746?usp=email>
X-Gerrit-Commit: fa938a84ee6389c25b06122643f930ae512a3644
X-Gerrit-Comment-Date: Thu, 10 Dec 2026 13:18:58 +0000
In-Reply-To: <gerrit.1782719911000.I55da68cc341bcfc707fd34ca2f84ff9b6a55501f@gerrit.openvpn.net>
References: <gerrit.1782719911000.I55da68cc341bcfc707fd34ca2f84ff9b6a55501f@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyNzE5OTExMDAwLkk1NWRhNjhjYzM0MWJjZmM3MDdmZDM0Y2EyZjg0ZmY5YjZhNTU1MDFmQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <6dde74628900bb4f7b160d9e91ac7ff960d91f1d-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xbe39-000000000Zx-1pPA
Subject: [Openvpn-devel] [L] Change in openvpn[master]: probe: Add
 probe-result ranking for server selection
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
 openvpn-devel@lists.sourceforge.net, ralf@mandelbit.com, lstipakov@gmail.com
Cc: "Steffan Karger \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============2061989529214589936=="
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2061989529214589936==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="/ljaN4gufnI="; charset=UTF-8

--/ljaN4gufnI=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Lev Stipakov, Ralf Lici=
=2E

Steffan Karger has posted comments on this change by Lev Stipakov=2E (=
 https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1746?usp=3Demail )

Change subj=
ect: probe: Add probe-result ranking for server selection
=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 30: Code-Review-1=


(4 comments)

Patchset:

PS30: 
One remark about a comment that is no lon=
ger true, and two more minor nits that I noticed while checking the latest =
version=2E But if we need to do another round, let's tackle them with it=2E=
 Hopefully last round=2E


File src/openvpn/probe=2Eh:

https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/1746/comment/93d4a562_e1fa359a?usp=3Demail :
PS30, =
Line 237:  *     absolute ordering, never overridden by latency or weight);=

Nit: the part between braces does not really add information, consider rem=
oving=2E


File src/openvpn/probe=2Ec:

https://gerrit=2Eopenvpn=2Enet/c/op=
envpn/+/1746/comment/54b6ea30_e7a2de9a?usp=3Demail :
PS30, Line 205:       =
      int64_t r =3D rng() % sum; /* uniform in [0, sum) */
Hmm, read over t=
his one the first time=2E Although I agree that this is "uniform enough" in=
 practice for this use case, it isn't actually uniform unless sum divides i=
nt64_t=2E Maybe just remove the comment?


https://gerrit=2Eopenvpn=2Enet/c=
/openvpn/+/1746/comment/01940162_c9496dd4?usp=3Demail :
PS30, Line 238:    =
 /* The fastest target's margin sets the band=2E run is RTT-sorted, so the
=
So now the fastest target no longer sets the band, right? Maybe just keep t=
his bit "Run is RTT-sorted, so the candidates are exactly its prefix; the b=
and is inclusive, so the fastest is always one=2E"



-- 
To view, visit ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1746?usp=3Demail
To unsubscribe, o=
r for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/setti=
ngs?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: openvpn
Gerrit=
-Branch: master
Gerrit-Change-Id: I55da68cc341bcfc707fd34ca2f84ff9b6a55501f=

Gerrit-Change-Number: 1746
Gerrit-PatchSet: 30
Gerrit-Owner: Lev Stipakov =
<lstipakov@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=
=2Eorg>
Gerrit-Reviewer: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-Reviewer: =
Steffan Karger <steffan@karger=2Eme>
Gerrit-CC: openvpn-devel <openvpn-deve=
l@lists=2Esourceforge=2Enet>
Gerrit-Attention: Ralf Lici <ralf@mandelbit=2E=
com>
Gerrit-Attention: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-Attentio=
n: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Thu, 10 D=
ec 2026 13:18:58 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: Yes

--/ljaN4gufnI=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Lev Stipakov, Ralf Lici=2E </p>
<p>Stef=
fan Karger has posted comments on this change by Lev Stipakov=2E</p><p>Patc=
h set 30:<span style=3D"border-radius: 3px; display: inline-block; margin: =
0 2px; padding: 4px;background-color: #ffd4d4;">Code-Review -1</span></p><p=
><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1746?usp=3Demail">Vi=
ew Change</a></p><p>4 comments:</p><ul style=3D"list-style: none; padding: =
0;"><li style=3D"margin: 0; padding: 0;"><p>Patchset:</p><ul style=3D"list-=
style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p =
style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/o=
penvpn/+/1746?tab=3Dcomments&amp;usp=3Demail">Patch Set #30:</a> </p><p cla=
ss=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">One r=
emark about a comment that is no longer true, and two more minor nits that =
I noticed while checking the latest version=2E But if we need to do another=
 round, let&#39;s tackle them with it=2E Hopefully last round=2E</p></li></=
ul></li><li style=3D"margin: 0; padding: 0;"><p>File src/openvpn/probe=2Eh:=
</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; pad=
ding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerr=
it=2Eopenvpn=2Enet/c/openvpn/+/1746/comment/93d4a562_e1fa359a?usp=3Demail">=
Patch Set #30, Line 237:</a> <code style=3D"font-family:monospace,monospace=
"> *     absolute ordering, never overridden by latency or weight);</code><=
/p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-wor=
d;">Nit: the part between braces does not really add information, consider =
removing=2E</p></li></ul></li><li style=3D"margin: 0; padding: 0;"><p>File =
src/openvpn/probe=2Ec:</p><ul style=3D"list-style: none; padding: 0;"><li s=
tyle=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><=
a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1746/comment/54b6ea30_=
e7a2de9a?usp=3Demail">Patch Set #30, Line 205:</a> <code style=3D"font-fami=
ly:monospace,monospace">            int64_t r =3D rng() % sum; /* uniform i=
n [0, sum) */</code></p><p class=3D"blocks" style=3D"white-space: pre-wrap;=
 word-wrap: break-word;">Hmm, read over this one the first time=2E Although=
 I agree that this is &quot;uniform enough&quot; in practice for this use c=
ase, it isn&#39;t actually uniform unless sum divides int64_t=2E Maybe just=
 remove the comment?</p></li><li style=3D"margin: 0; padding: 0 0 0 16px;">=
<p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/1746/comment/01940162_c9496dd4?usp=3Demail">Patch Set #30, Line=
 238:</a> <code style=3D"font-family:monospace,monospace">    /* The fastes=
t target&#39;s margin sets the band=2E run is RTT-sorted, so the</code></p>=
<p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;"=
>So now the fastest target no longer sets the band, right? Maybe just keep =
this bit &quot;Run is RTT-sorted, so the candidates are exactly its prefix;=
 the band is inclusive, so the fastest is always one=2E&quot;</p></li></ul>=
</li></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/1746?usp=3Demail">change 1746</a>=2E To unsubscribe, or for help wri=
ting mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings=
?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=
=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://=
schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/1746?usp=3Demail"/><meta itemprop=3D"name" content=
=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Message=
Type: comment </div>
<div style=3D"display:none"> Gerrit-Project: openvpn <=
/div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=
=3D"display:none"> Gerrit-Change-Id: I55da68cc341bcfc707fd34ca2f84ff9b6a555=
01f </div>
<div style=3D"display:none"> Gerrit-Change-Number: 1746 </div>
<=
div style=3D"display:none"> Gerrit-PatchSet: 30 </div>
<div style=3D"displa=
y:none"> Gerrit-Owner: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div>
<d=
iv style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@r=
fc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Ralf =
Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerri=
t-Reviewer: Steffan Karger &lt;steffan@karger=2Eme&gt; </div>
<div style=3D=
"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourcefo=
rge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Ralf Li=
ci &lt;ralf@mandelbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-=
Attention: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div>
<div style=3D"=
display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eor=
g&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: Thu, 10 Dec =
2026 13:18:58 +0000 </div>
<div style=3D"display:none"> Gerrit-HasComments:=
 Yes </div>
<div style=3D"display:none"> Gerrit-Has-Labels: Yes </div>

</b=
ody></html>
--/ljaN4gufnI=--


--===============2061989529214589936==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2061989529214589936==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2061989529214589936==--

