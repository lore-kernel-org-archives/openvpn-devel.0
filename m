Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A0E8606A31A
	for <openvpn-devel@archiver.kernel.org>; Tue, 22 Dec 2026 12:01:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=F9AW1YG0;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=U80bOkuc;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=dDoG1UA8;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Cxt3Mwih
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rRiKus71xg2hQzfG/uk7h30/JIkM9iZwUkM2ovmyMYA=; b=F9AW1YG0tbr9zS4t8bPBMUv1H2
	Ty2bRjALouPJBmeKmok8jLuPTN6NCob+NgXfioYrh8hcpd2cUa2HL2zASWTAu9n+Hab7Xb+Wk2FsY
	E+tMJwsfeDCvpTmh5a1kUAPGWtHgdehAnuvvjgMeAHZImQoVSEnW81gZIjrwTcvtbx6U=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfyYv-000000001rP-3HAf;
	Tue, 22 Dec 2026 12:01:49 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xfyYu-000000001rA-3568
 for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 12:01:48 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=GzGDAwMODVNdquFOT7WPthzbsteAHFF3KLxaB3l4dB0=; b=U80bOkucWsT5ikpTY+FXS55jNL
 ZmwrENhwJgsZcjEyVy6ecQ/ZNVUS6xtr2MZmEDItl6DbdGhJHJQTcKLsuWrU+QrLFxAl49Izwqugt
 Y01C/S61KT3mo52dx34DFzaRILOeXQOcc9iAQuTz0wkWf7D7ccaE+rr85pbOxgwQhWuI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=GzGDAwMODVNdquFOT7WPthzbsteAHFF3KLxaB3l4dB0=; b=dDoG1UA8tu7xSwt/A0WadvB4iv
 j0T3b+Cnm215yRasQcHHzfj97FU6SZWCovuqUahE5Br5AUj0c8PPzjw+wDCCwrlNzeRGsjKm2eFU4
 jTjkqkagU49RM4XPGHrxupWtQyDC454Hbga2ANpCRW9yGEALnKPHYdh8IzV+LkFxqO2k=;
Received: from mail-wm1-f51.google.com ([209.85.128.51])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfyYg-000000000sC-0xnw for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 12:01:35 +0000
Received: by mail-wm1-f51.google.com with SMTP id
 5b1f17b1804b1-4bbd2c5931bso4868665e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 22 Dec 2026 04:01:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797940887; x=1798545687; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=GzGDAwMODVNdquFOT7WPthzbsteAHFF3KLxaB3l4dB0=;
 b=Cxt3MwihXz10KxfYmR9SUjH1P5kA/nxXF5SctneNrcEZGW218eGsFMpsyVSwOj78Tb
 NCiGMkNoP5xh/NNdruK/T2uH12fNGRsFrfoUgr/PtzzEjBC+BbWl0W4AjZXx9y06Kd+D
 VlNVE1hTCJqUHmdr4fLqfRdgD4XgB/7hogh4K/Im5l+iM/JW9PXMVeBjmCYjvCEla2Vw
 146u3xzBnZP7onAjyJTRFJ133zfAwuj5mgeisUX07YCMSPJqiTjPDs4smHYhzGhvtE41
 MP5r8/RHqID+hzbbMRV4sn4fIu5lMx+/UqNx06YYy16+y97NDmRHG/cvHtunZoiXf81T
 FfdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797940887; x=1798545687;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=GzGDAwMODVNdquFOT7WPthzbsteAHFF3KLxaB3l4dB0=;
 b=oXX2MfIPV3GiiRA8OtaYB65qnD995eYi8dSBpxaZLz80isngBjos+dRZLEUlFalKq/
 +OEgFrwIxXOfCtp0I54S52OJ0yu+0aUsfAp5gG1wHHpLMA0hwl+wr2y72lAkwrZpGU5U
 Z9moY8+oyz8wjQfKHBu6nZSp0TOnxjgD4fdcsi9JArlvJmCzGEVxFZdnJdJXlBQBRgp2
 wNfmr5+AuXfdlgqU71r6JDSEGzXXWQ/tmlKWqoyVJRczICdLh+C4CmU3LqRAvvvpLkSo
 iN+CX1O19wf5bRExMgsuHAOG6ktXr6wjhqbLVq9pFXb0dhopMJ2k1A46skuowHg+HP/Q
 P6Ow==
X-Forwarded-Encrypted: i=1;
 AL+hErH9t3Qlww5Dv7PbP25ZeYbaflcgD9MN+DA90nbI44bK0VX+LGYfwnZ644e6YcOfeifUaEZBKeDvXM3PV8uU@lists.sourceforge.net
X-Gm-Message-State: AB4q+uG8PMcfUBmywemMuF8TD8/awV0sJsfVAQbTl2bTr3RHPq2XA6vN
 WPSlAGysze8g5DF8XoQv18szYcRegTSJhLM+hiiuT9/oZpc8qYB+f+OecZ4OhzJK84I9t0Ph0gX
 ICJdROe8dWgNKh1eLc29Lw/mKuF6lmWILvpfwXtof+dgQxvoBYjDhfWpqGPZyVIUrbvG8
X-Gm-Gg: AZFdTZdOOvd00+S1c6/sIZoQdBS0bYRTHn2ei4Y5WEJi6MrZaMjYdfst+u7C3FT+7zo
 R8QIWpfzQ8HYTrdtLdlBZjXuObJ1SntVdqe/ZRvR97b2iKkeXKJgsAqAVcDjgwxvq3/qAB1hWMN
 uXy9LQ2lkuC7HCsRPYmwr1uGDW3lJtcHwEeKN29Oti+M0Uztpgd0jo4eAOy0c49O92c7lshKm74
 hv8Q8PyptGNdFVnwY8BhyBrDncbLFQMjN7Z/nfbeYg3oLh470BFQeSLlnjEylkR6KrnGKgGCllh
 0nAC0K962KX9JQze4vHoG4fj5pBUTglB4xAA6Ap2v5l8AevniPFt+R9xVeG7StxhqJQvORqrVIx
 bCZjHDd+Czj8gYw+4s4Lh6hwzUOGObK8a48ORW6bqFRNB38hMGvbJUYN1UUVTDs1qveKjOZLGgV
 S0NxqhjKKsBJXSiO9IXk2M3iUxfjiw+WlpdZkBOUKsq9tkP7WdvXsCpGmYy5jIx1GF0W2hFtTh6
 ZIfwrvOQnlRdsKxJwclBVQ55XJb3Ex4MQa0mbkWIXan6VkLEuxcgfdQxHIuuaf3HExvZ8IM5yJu
 nh2We3AdyrNUq/zqbyZLVDWRKOiFIkPB8AB8LoRPWYBpLDLd87k5P0mx6e4q9wA12nu/PLhF5Il
 XyWdYEQvAm1a/j4HgVBO12nGxgu57YYLbQ5n1SCkadM7m2wQBtOS0rihP1r5gIUUnaI6TejjyKO
 u6tfAboWCIzbhVRBplxXR3dGab2INir12DpeUUVQ==
X-Received: by 2002:a05:600c:524e:b0:4bd:c9a2:a631 with SMTP id
 5b1f17b1804b1-4bdcf8d77e8mr37207945e9.24.1797940887383; 
 Tue, 22 Dec 2026 04:01:27 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb5598671sm240144645e9.9.2026.12.22.04.01.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 04:01:27 -0800 (PST)
X-Google-Original-From: "Steffan Karger (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 22 Dec 2026 12:01:26 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: abandon
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I2465f50dbc2de5a018d27a4e7fe9e8e6bede553f
X-Gerrit-Change-Number: 2463
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2463?usp=email>
X-Gerrit-Commit: 7f8f7928eb8dd0424dc9bb67c2667b71ccb22817
In-Reply-To: <gerrit.1797937301000.I2465f50dbc2de5a018d27a4e7fe9e8e6bede553f@gerrit.openvpn.net>
References: <gerrit.1797937301000.I2465f50dbc2de5a018d27a4e7fe9e8e6bede553f@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3OTM3MzAxMDAwLkkyNDY1ZjUwZGJjMmRlNWEwMThkMjdhNGU3ZmU5ZThlNmJlZGU1NTNmQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <6ccaacd0f24a047429e23a63527e3ed2da9ec2db-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xfyYg-000000000sC-0xnw
Subject: [Openvpn-devel] [S] Change in openvpn[master]: socket: fix address
 list leak with --preresolve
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
Content-Type: multipart/mixed; boundary="===============2446084137741811913=="
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2446084137741811913==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="JYaJb5ejkIQ="; charset=UTF-8

--JYaJb5ejkIQ=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Steffan Karger has abandoned this change=2E ( https://gerrit=2Eopenvpn=2Ene=
t/c/openvpn/+/2463?usp=3Demail )

Change subject: socket: fix address list =
leak with --preresolve
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E


Abandoned

Duplicate with 2180
-- 
To view, visit https://gerri=
t=2Eopenvpn=2Enet/c/openvpn/+/2463?usp=3Demail
To unsubscribe, or for help =
writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3De=
mail

Gerrit-MessageType: abandon
Gerrit-Project: openvpn
Gerrit-Branch: ma=
ster
Gerrit-Change-Id: I2465f50dbc2de5a018d27a4e7fe9e8e6bede553f
Gerrit-Cha=
nge-Number: 2463
Gerrit-PatchSet: 1
Gerrit-Owner: Steffan Karger <steffan@k=
arger=2Eme>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerr=
it-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>

--JYaJb5ejkIQ=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Steffan Karger <s=
trong>abandoned</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eo=
penvpn=2Enet/c/openvpn/+/2463?usp=3Demail">View Change</a></p><div style=3D=
"white-space:pre-wrap">Abandoned

Duplicate with 2180</div><p>To view, visi=
t <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2463?usp=3Demail">c=
hange 2463</a>=2E To unsubscribe, or for help writing mail filters, visit <=
a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=
=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div it=
emscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><li=
nk itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2463=
?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div=
>

<div style=3D"display:none"> Gerrit-MessageType: abandon </div>
<div sty=
le=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:n=
one"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Chan=
ge-Id: I2465f50dbc2de5a018d27a4e7fe9e8e6bede553f </div>
<div style=3D"displ=
ay:none"> Gerrit-Change-Number: 2463 </div>
<div style=3D"display:none"> Ge=
rrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: Steffan =
Karger &lt;steffan@karger=2Eme&gt; </div>
<div style=3D"display:none"> Gerr=
it-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div st=
yle=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Eso=
urceforge=2Enet&gt; </div>

</body></html>
--JYaJb5ejkIQ=--


--===============2446084137741811913==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2446084137741811913==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2446084137741811913==--

