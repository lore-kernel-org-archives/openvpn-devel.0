Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A9B9606A321
	for <openvpn-devel@archiver.kernel.org>; Tue, 15 Dec 2026 22:42:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=GejlXYPG;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=e0wGbOIT;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=TyNK4fvM;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Lg3sw5vF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8vYiYW+3KGMtonGhXIOruilcRE/Mjkb8s6899FARmyY=; b=GejlXYPGWMYFHnN7CnCQtf+TkE
	WY72aD+5Bgeqrf5G7MSlk3boMiLy9kT/DMNDET00V0ey2SsHnZcN+zr0FM8hKUnNfRJOFubeu+lcz
	78kgFzbDLf02uR7/5oJmGOi9AZ1vKFJERTqglBQ1hOQIaddZH4mJth4AkCk8vW5wigto=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdbE6-000000003Dk-1LYI;
	Tue, 15 Dec 2026 22:42:30 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xdbE4-000000003Dd-3Dv2
 for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 22:42:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=l+v1bO9YZchLTv2bsRMd7mByfXe2//oPIQ9RFg9Ie1k=; b=e0wGbOIT1Yo+DIAwX1fsp9aGfT
 +q4lcVEbc/p/j49nFWug91NmzLK8Fk//XvOlL/gW6A58idWW6XOCr05xqnIfX7DuCsTJ1XAR4Jy7W
 xhJZOHJkd1o9nUHNBAyaBm3ey+VwiMsFbt3XRbyvqyVoNXZTKPxYL5mtkwFqIabKZJ8g=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=l+v1bO9YZchLTv2bsRMd7mByfXe2//oPIQ9RFg9Ie1k=; b=TyNK4fvM05GcP/ILN118iYvS//
 uJ7lXgBBJ0ueBjQKcoBrnFOkXNXt0swI5Rfiis3MBMl4oACCNeAfV21jffESId7MfJg1ZyVmMzMbu
 1Jks15vegyfUT3el7untndYXQzSg2PY/DN/rxACCyg0tq7KZpkbiASdQrZVS+mXyoIPs=;
Received: from mail-wm1-f50.google.com ([209.85.128.50])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xdbE3-000000000UV-3lpe for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 22:42:28 +0000
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-4bce42696e3so11872765e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 15 Dec 2026 14:42:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797374541; x=1797979341; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=l+v1bO9YZchLTv2bsRMd7mByfXe2//oPIQ9RFg9Ie1k=;
 b=Lg3sw5vFKDVvOv1MdnwS+ebzt7D0RGNBTKOvmvGH3Zwfnj1RAVimq4YNcUot4YN2SR
 HMH+gzI2iTqJF8lZceQ7wD+K6IXc3E/JJzDWXJRlSYl1mATBnA2YCLw2nn1Bx386pRry
 l6S4zIDdssD0X3QNyy42bEhohAHFXCfYX5b9rKJ2DCFrtgy9rFiuMN9yYPnzsxGkG3vc
 6O6xCLbrQfpNyDkm9WwnjtB5bc4N5bDMgThU9HPaQYbMopsmNUpEDv8JHvZ9PZWkmSIj
 hJ9+a+gXzy2NveSMONffVkYMjDpxDZYh57d87crqOC5Pyw2p8p9C8TpkCBPAbFltZKTd
 eFRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797374541; x=1797979341;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=l+v1bO9YZchLTv2bsRMd7mByfXe2//oPIQ9RFg9Ie1k=;
 b=FraeqKTOjaLe30o8PM+eV8pQFzIHyf25zGgQ1YfnSi6nZr3zg6WzA1v12OE/SeFR80
 4AKyUH4GMrxG/9bwEVpRX0tRpypivhn+pWysE74jYK6NarkFKkKGj+tBDsnu9pemrQ16
 hMIVNuYEOWXa34WgRsnk+sc19addnnk4KVenEZ4OHaPN33PMl4cwU9xUAI7iewyZBAvi
 wjAltAiECqoSjNEjhOhpNyy2pgtrdHy7MU9dAqV/z2KU4UNmJoDx9hd9cuZS5ZWA/nv3
 NvUz1cILbGuLKG/Dy2Y2NZabuUgxK/IhAYvgsQ2XbR4cBvDEfL+bDKnF/xpObGa6dKFO
 CURw==
X-Forwarded-Encrypted: i=1;
 AL+hErF0JeUMoVMrr+ZQ+f2j5Sz+GabdSkTs4PyIm3iDbWNhCEea9kyaC0XjQzuyPz/5D5Cshvpo+7HAweSkY+hC@lists.sourceforge.net
X-Gm-Message-State: AB4q+uFRfq+9T8fhouPzQ7COHX+6tpnOhMRkfNbUQ4NkMZ/TPOsCiiRG
 TzeJFTMkA9iEL/EPB8safZ1YxPDyqNAGq8w/w0D2wMN0mAykuqpuD3Wc5Sne1sqgs0bE0N7vXR4
 zpd3zpCxcFKweHs8LFYerirRrBtGEh84YMXEmun8PltGpg9ok5DtDjnvSDmYz8nVuEOcF
X-Gm-Gg: AZFdTZfNqPjTGhdmHOlxMS6dwZCHCIAznznjWt9NUBMHw2OBPeoAd9VtkFhvL1ua86/
 N8Pii86C/1dM58lrOoId7gH1wOzmG1Mm/AhgwVZibxDHX3sWE4VIISU6uY8FR1lTc/94aFk0Mcx
 Ci3wSrY+CDRybG7utVgyCql2kiAZ+os+qiKxQ9mHfPM4uExyF9lJh4ovyhJMCXN6xv7o8UgN2td
 qI3tNNEwW3g2b9ryPriFGhMh5a5hPZXXoJE/GsO3cHMYEu8/sXlPsfExLsEKMrvMeUYwCDkG81b
 hlqzbn/IHOly77MBtYhG8vg/lJnp6oVXwjr+ox0OO+JVQ0T6gxRAQP5Ar0dOIVUtRpWVkrGVzip
 Ia+6PsL8LPpVUZOIqIrvwb1wp2VjhYR+mUuVg/GqSCq88yP1hvdvKXkwXsqeamgmkEyskkGsC+n
 Oga9P+/Okmz8HK0+0Ogz2gJHRPWlfDeIv5LRs31wFZJSAxwdB8uiYI7FLxGfFHcztTCfPIAdB/Y
 Djrfj3asbYhrxMnD0hH8Vleh+OE1AS/UFqawaZDkDvUHSUKOjM4+3kmIlWuotLj+lIDBzISk4sZ
 mx9urR6q8kfqXslsBJKa0Wud1VOxKsHhckOiLCSOzRvny4c4SoN0r0lOrYHiGDCODSA4x59TI8d
 bYE8p59yy5uSS5sJ/MOPQb+7GFKI17v+CaLbUUd5CqroxDqrj2zJEV/jHtuWHVNd6/gcoYIW83b
 88RkFHsKIW/aloglg+uThrA+IJ4Ryos0HClirRBQ==
X-Received: by 2002:a05:600c:540e:b0:4bb:7757:fe6d with SMTP id
 5b1f17b1804b1-4bd936b0500mr7353395e9.11.1797374541148; 
 Tue, 15 Dec 2026 14:42:21 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd897b559fsm96238895e9.13.2026.12.15.14.42.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 14:42:20 -0800 (PST)
X-Google-Original-From: "Max Fillinger (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 15 Dec 2026 22:42:20 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 4
X-Gerrit-Change-Id: Ia780b2e1d33d72fe2ff38bca6561198d29c8f53d
X-Gerrit-Change-Number: 2416
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2416?usp=email>
X-Gerrit-Commit: 1b15ad0f4beb353dde83e171b5d2f773e615d13c
X-Gerrit-Comment-Date: Tue, 15 Dec 2026 22:42:20 +0000
In-Reply-To: <gerrit.1796856616000.Ia780b2e1d33d72fe2ff38bca6561198d29c8f53d@gerrit.openvpn.net>
References: <gerrit.1796856616000.Ia780b2e1d33d72fe2ff38bca6561198d29c8f53d@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2ODU2NjE2MDAwLklhNzgwYjJlMWQzM2Q3MmZlMmZmMzhiY2E2NTYxMTk4ZDI5YzhmNTNkQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <3000b9857b978c4b857424c5b91831da4bcb285a-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xdbE3-000000000UV-3lpe
Subject: [Openvpn-devel] [S] Change in openvpn[master]: Check that
 remote-cert-ku is parsed correctly
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Max Fillinger \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: max@max-fillinger.net, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: "Max Fillinger \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============6832232210580769037=="
X-Spam-Status: No, score=-3.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6832232210580769037==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="z0ROKPQWTqg="; charset=UTF-8

--z0ROKPQWTqg=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld, R=C4=
=83zvan Cojocaru=2E

Max Fillinger has posted comments on this change by Ma=
x Fillinger=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416?usp=3Demai=
l )

Change subject: Check that remote-cert-ku is parsed correctly
=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 4:

(1 c=
omment)

File src/openvpn/options=2Ec:

https://gerrit=2Eopenvpn=2Enet/c/op=
envpn/+/2416/comment/20467184_4998bf6d?usp=3Demail :
PS1, Line 7406:       =
          msg(M_FATAL, "Invalid remote-cert-ku: \"%s\"", p[j]);
> This is s=
till missing `goto err;` after the `msg()`=2E
done for real ;)



-- 
To vi=
ew, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416?usp=3Demail
To un=
subscribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=
=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: op=
envpn
Gerrit-Branch: master
Gerrit-Change-Id: Ia780b2e1d33d72fe2ff38bca6561=
198d29c8f53d
Gerrit-Change-Number: 2416
Gerrit-PatchSet: 4
Gerrit-Owner: Ma=
x Fillinger <max@max-fillinger=2Enet>
Gerrit-Reviewer: Arne Schwabe <arne-o=
penvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <frank@lichtenheld=
=2Ecom>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerri=
t-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attent=
ion: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Attention: Arne Sc=
hwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Attention: Frank Lichtenheld <fra=
nk@lichtenheld=2Ecom>
Gerrit-Comment-Date: Tue, 15 Dec 2026 22:42:20 +0000
=
Gerrit-HasComments: Yes
Gerrit-Has-Labels: No
Comment-In-Reply-To: Max Fill=
inger <max@max-fillinger=2Enet>
Comment-In-Reply-To: R=C4=83zvan Cojocaru <=
razvanc@mailbox=2Eorg>

--z0ROKPQWTqg=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld, R=C4=83zvan Cojocaru=
=2E </p>
<p>Max Fillinger has posted comments on this change by Max Filling=
er=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416?usp=
=3Demail">View Change</a></p><p>1 comment:</p><ul style=3D"list-style: none=
; padding: 0;"><li style=3D"margin: 0; padding: 0;"><p>File src/openvpn/opt=
ions=2Ec:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margi=
n: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"htt=
ps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416/comment/20467184_4998bf6d?usp=
=3Demail">Patch Set #1, Line 7406:</a> <code style=3D"font-family:monospace=
,monospace">                msg(M_FATAL, &quot;Invalid remote-cert-ku: \&qu=
ot;%s\&quot;&quot;, p[j]);</code></p><p><blockquote style=3D"border-left: 1=
px solid #aaa; margin: 10px 0; padding: 0 10px;">This is still missing `got=
o err;` after the `msg()`=2E</blockquote></p><p class=3D"blocks" style=3D"w=
hite-space: pre-wrap; word-wrap: break-word;">done for real ;)</p></li></ul=
></li></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/op=
envpn/+/2416?usp=3Demail">change 2416</a>=2E To unsubscribe, or for help wr=
iting mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/setting=
s?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=
=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://=
schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/2416?usp=3Demail"/><meta itemprop=3D"name" content=
=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Message=
Type: comment </div>
<div style=3D"display:none"> Gerrit-Project: openvpn <=
/div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=
=3D"display:none"> Gerrit-Change-Id: Ia780b2e1d33d72fe2ff38bca6561198d29c8f=
53d </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2416 </div>
<=
div style=3D"display:none"> Gerrit-PatchSet: 4 </div>
<div style=3D"display=
:none"> Gerrit-Owner: Max Fillinger &lt;max@max-fillinger=2Enet&gt; </div>
=
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn=
@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Fra=
nk Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display=
:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;=
 </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-d=
evel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerr=
it-Attention: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<di=
v style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@r=
fc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Fran=
k Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:=
none"> Gerrit-Comment-Date: Tue, 15 Dec 2026 22:42:20 +0000 </div>
<div sty=
le=3D"display:none"> Gerrit-HasComments: Yes </div>
<div style=3D"display:n=
one"> Gerrit-Has-Labels: No </div>
<div style=3D"display:none"> Comment-In-=
Reply-To: Max Fillinger &lt;max@max-fillinger=2Enet&gt; </div>
<div style=
=3D"display:none"> Comment-In-Reply-To: R=C4=83zvan Cojocaru &lt;razvanc@ma=
ilbox=2Eorg&gt; </div>

</body></html>
--z0ROKPQWTqg=--


--===============6832232210580769037==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6832232210580769037==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6832232210580769037==--

