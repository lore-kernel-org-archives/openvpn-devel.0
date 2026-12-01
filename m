Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E82E606A33C
	for <openvpn-devel@archiver.kernel.org>; Tue,  1 Dec 2026 17:14:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=J0AQYzaG;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=IsoezvEZ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=P3Dx+2Cb;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=SZicdXmu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vy9lRIHaQWSDeAM75mSk5OmwhDUYHYtL4Kc5I+J9hW0=; b=J0AQYzaG5frK2NXbx1LOw+SPpW
	jYnmlqpZ+BJk38aMeyz1ylPFd0j3z27ZPi5YCRNGXdLx6gOtxrLgnFXyXRRVsvULJo4bMfa81otX3
	WkAxd/jpJiFPxTCyk8k0aDpH692XGjZR7LE6GkydWSvEXbzUkmM1P6f8RR/Zbqi6WkNI=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYRQr-0000000070B-0615;
	Tue, 01 Dec 2026 17:14:21 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xYRQp-000000006zz-2GhW
 for openvpn-devel@lists.sourceforge.net;
 Tue, 01 Dec 2026 17:14:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ugvUgpvHXl7iFrftfo7K09W4lBHnYUajGHtk5iW9AT4=; b=IsoezvEZKO25oVupFDqrpXKd+8
 /X4PCTF8qx4GQ7sCh0o7I7NIQbomXo6TxKIuvM/zTiEefCxUEtCispQP9VxsokG7O/3NXUdqKeBSz
 Y/jR0TlBhd6L12ojnsETPpTL0FGa7tXziTB/TSmkoeTBFC/UbWvMEWUoSQMHCObm0fP8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ugvUgpvHXl7iFrftfo7K09W4lBHnYUajGHtk5iW9AT4=; b=P3Dx+2Cb+8P2WhPbkjnhK5vXVq
 0N99Qb7GU3tbtf5QKdv7HJoNdL/qP3fH56BRZS3FZvyyZUph0Oan4VilRFVO4Jitom0MXbqyu9Cz4
 ZtaOST4wCUo+rVCaETmr04SHoDVawVRwookuVC1awZAg65/3mFtJkVIF0EXzXhgr59Lg=;
Received: from mail-wm1-f46.google.com ([209.85.128.46])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYRQn-000000000yO-3132 for openvpn-devel@lists.sourceforge.net;
 Tue, 01 Dec 2026 17:14:19 +0000
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4a1fbd52ab6so84490395e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 01 Dec 2026 09:14:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796145251; x=1796750051; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=ugvUgpvHXl7iFrftfo7K09W4lBHnYUajGHtk5iW9AT4=;
 b=SZicdXmuAePGkV0K7VEYriWRtIXaZRp0xRQxaGfCdFfMfs60fBtfAWRRRJyPrYUKwo
 r7czmmoDiUzn2H+PBeAYAd6dpZ9e/GK67MDyTM2Ud/Vktlq9s4ZcBgt5rYqcOh6ENwuA
 89K5POXYDrYbArIXzbM+h1bjkmdjrl6B7GwU2YaJo0lNTCUJXGRaTiFgDE45k2fnJZkb
 PVsRrWaLU8G15ZH75xPRWEI41khwbOc1q8W3WuFBbWpEAWmnotOUrue4TrFTR39iVtQ6
 3jhhFwFBmPV2+Gw0LzB+k+CB9APH53eSnr4BOfnj8qVcdvUWxZSbLJK7g5F3B7AbK36V
 GAFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796145251; x=1796750051;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=ugvUgpvHXl7iFrftfo7K09W4lBHnYUajGHtk5iW9AT4=;
 b=KoFHZeocyApWQwEv5+ayl+477G73WIzSHRdo62psUNFv3nB+cF+vbmU3Mbioz48jbz
 bqhMrrNACAqr+QCDY/padW4YgeKFl+w8l09RqR9SM5WlOXxl3cnatMjS6BxLb1dSwxWG
 yoUtbcpp8mZKA/EzujVlLz2jxP5xG23DbNxvlXMPfBuZEJoraw05Vur2eb1qSH2KkIbQ
 XdQLbuhRF2oz1/tXoYnnM3fx9lLk63ZYiimaMWjDrVfQ8+KKnx6LHZUcIJbMU97jv4yY
 SAlnG1UBlTj4+dwfxtd+dG+F5spL/A2aGlC/H7DRomGlyjlVj1BOBgvvDX9ddhHakhcU
 YUkg==
X-Forwarded-Encrypted: i=1;
 AL+hErFC3ceNEew3aGun7jhuSzH6nv2RQfWTq5wwCYt56uDNy6hb6gnjMN3QhG2eisunJcauByDv5g/YWKpGov+h@lists.sourceforge.net
X-Gm-Message-State: APuU4Z8aDIgLt5pU9kgabH5Rx6Qf3/r16YJ2Ct7Bn4jTsCEPZdUULV1q
 rzEnRlOgURG/dhuJuoG+fc1RJqfR+8ub7GauEILfQn3FYJqYeeZlmjtzGF5yxgcxhNAQVF7lr8C
 04QYGOuIAeYr1qRn7YHmfcTYbgDRpKhZrymIEh49G7iFvOhPqsOg63JnkNcBndAWlT0Kl3ZE+ea
 mVz1BxEQ==
X-Gm-Gg: AZFdTZfaxnFIrc9k5qmtS2NkZ/eFQzUpUFuXSPmy+vtUu4MNe5+Bm2gC4t6IKuk1c8Y
 EXEI0U1j2dkamHMWzbfC4xncQloJZA+qZAQ2WkTuGjUzDV18sLTNPDDzv0p2AJaD6tHce04qTIp
 UoVYIiuCRhpq5chkhT/oep7NsvHRC5EZS45yfPBv/cA12W8nQEYu08HF0S9kCYiGsZ3YeO9hlTp
 efhXSt98lpzFhi4qoWPA9RPwj9o6iJLuPSMDOVBKhU016CLwYzMJ+2DpRPWKeg0SsSLYPj7Weai
 RBRXnJU34aPIeXtS1iFzG3f1A6JSqjZUIuAiEJW2IhbKF8vCC3F4sUyhmsbfPY8zWEhAKNHZ9Bt
 UzSsb8IYjE5CrShBad0I/8XPr0kMqsOYIDrvrK9n+/dpkkFay+Tj3G+vOn84in4a0Ymaap7jIuL
 zzjizu7S6CfnPDvffcpwfUv094j27NCFqYPzLtyLfBRhEWnBJ26mjCGz402OjwhvRVLA1S4x8eN
 XjbXvTXqwY961TWBzc6sfsjxE5GTM+e/eepbjVXZR1N9xRJAhoBEPMaU+2jVfeGiPO7Ul09TGib
 5mOt/rgeKuEbcLX0r+jjWDGFwshqsLxY5B5GASm17pIIJNjttiqUi7fZTuvlt2S80TWVM236Nu7
 /Otjs3x8vlzP3H3eIf4wiAV8d62aYGMV1kJc8ddGQ39QvxXPJKgr6P6uhm1b0ZSchpbgwkaTfgG
 Eb
X-Received: by 2002:a05:600c:4e0e:b0:4a1:da58:1ee with SMTP id
 5b1f17b1804b1-4bb88938dc9mr790843095e9.31.1796145250713; 
 Tue, 01 Dec 2026 09:14:10 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb9067a0e6sm553008535e9.4.2026.12.01.09.14.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 09:14:10 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 1 Dec 2026 17:14:09 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I473c876cecffb4d057f6ffb23e50c3274de95989
X-Gerrit-Change-Number: 2381
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2381?usp=email>
X-Gerrit-Commit: cee47b0a2255336e6cb6f938ce093fe4f060c810
X-Gerrit-Comment-Date: Tue, 1 Dec 2026 17:14:09 +0000
In-Reply-To: <gerrit.1796058651000.I473c876cecffb4d057f6ffb23e50c3274de95989@gerrit.openvpn.net>
References: <gerrit.1796058651000.I473c876cecffb4d057f6ffb23e50c3274de95989@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MDU4NjUxMDAwLkk0NzNjODc2Y2VjZmZiNGQwNTdmNmZmYjIzZTUwYzMyNzRkZTk1OTg5QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <4543d4c25ed3d8e02989ad5b9088a3d7649c3b0a-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xYRQn-000000000yO-3132
Subject: [Openvpn-devel] [S] Change in openvpn[master]: tapctl: Fix sign
 conversion warnings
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
Content-Type: multipart/mixed; boundary="===============5245031292331005052=="
X-Spam-Status: No, score=-2.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5245031292331005052==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="pbE2DHt/9F0="; charset=UTF-8

--pbE2DHt/9F0=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld=2E

R=
=C4=83zvan Cojocaru has posted comments on this change by Frank Lichtenheld=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2381?usp=3Demail )

Change=
 subject: tapctl: Fix sign conversion warnings
=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 2: Code-Review+2


-- 
To vie=
w, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2381?usp=3Demail
To uns=
ubscribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=
=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: op=
envpn
Gerrit-Branch: master
Gerrit-Change-Id: I473c876cecffb4d057f6ffb23e50=
c3274de95989
Gerrit-Change-Number: 2381
Gerrit-PatchSet: 2
Gerrit-Owner: Fr=
ank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne Schwabe <ar=
ne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@ma=
ilbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2E=
net>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Att=
ention: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Comment-Date: Tu=
e, 01 Dec 2026 17:14:09 +0000
Gerrit-HasComments: No
Gerrit-Has-Labels: Yes=


--pbE2DHt/9F0=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld=2E </p>
<p>R=C4=83zva=
n Cojocaru has posted comments on this change by Frank Lichtenheld=2E</p><p=
>Patch set 2:<span style=3D"border-radius: 3px; display: inline-block; marg=
in: 0 2px; padding: 4px;background-color: #d4ffd4;">Code-Review +2</span></=
p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2381?usp=3Demail=
">View Change</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p>To=
 view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2381?usp=
=3Demail">change 2381</a>=2E To unsubscribe, or for help writing mail filte=
rs, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">s=
ettings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessa=
ge"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/View=
Action"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2381?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/>=
</div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment </di=
v>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=
=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"=
> Gerrit-Change-Id: I473c876cecffb4d057f6ffb23e50c3274de95989 </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Number: 2381 </div>
<div style=3D"disp=
lay:none"> Gerrit-PatchSet: 2 </div>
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
lay:none"> Gerrit-Comment-Date: Tue, 01 Dec 2026 17:14:09 +0000 </div>
<div=
 style=3D"display:none"> Gerrit-HasComments: No </div>
<div style=3D"displa=
y:none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--pbE2DHt/9F0=--


--===============5245031292331005052==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5245031292331005052==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5245031292331005052==--

