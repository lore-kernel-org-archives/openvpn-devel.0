Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFA2D606A32F
	for <openvpn-devel@archiver.kernel.org>; Sat, 19 Dec 2026 09:38:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=HYSjZY6h;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=QkrIEuYA;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=edMJ+i26;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=TzN3U8H5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WhQ6bAybnuBnl4Kf+Vkuuork2gtdslBVTQej5WlY64o=; b=HYSjZY6hvaDwcuO0S2ScIoAVSI
	fU9iYZxs3CMfIpziZxI0xmzGRFXdpP5E500iyflk3yglM1IqayCJUBERG4TgU/UDKqImZ8JJml6sm
	3FlS36ih7dApZ+9TURsQw2qj82VcXB4zGzrhhI7pR0gKX0B+tNafpuZN1omy018RJK6I=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xeqty-000000003mY-2pJV;
	Sat, 19 Dec 2026 09:38:54 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xeqty-000000003mR-0tVA
 for openvpn-devel@lists.sourceforge.net;
 Sat, 19 Dec 2026 09:38:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=1hFkF+vSsHEbl5+DsRITCuFlAdnWpRGQM11HQoZNo0s=; b=QkrIEuYAnRgwne0w2I4p+72/Q1
 n9STH/NNTiB1KHtkBQHzzteObgbFKBq1fc308BrGIz3VX4Fca37zFYagbuvKdlMl1G4QJs+E3pJR1
 etYx61WNsdc3ohBo3OuCSZN4EjSHetZKnpAhX2HFUy7K0BNSlwsMpyj7QKu463HN+lxU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=1hFkF+vSsHEbl5+DsRITCuFlAdnWpRGQM11HQoZNo0s=; b=edMJ+i26y97VUp0Ij6D0/kES1G
 k+TxW2R9gVVP6bnuOCiDmp0SgEVtCIZAWrEJrLN70GNvNS0jF/I5yZM68G17wKLc4l+JP443N64RE
 3Kk7r0saXSZpiFNZ+1rsdA+QHg9qCDqhLxBj+9C5YIsFE12zKDGwLjLcaO4WEnluh1FI=;
Received: from mail-wr1-f53.google.com ([209.85.221.53])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xeqtx-0000000026f-2Ep7 for openvpn-devel@lists.sourceforge.net;
 Sat, 19 Dec 2026 09:38:54 +0000
Received: by mail-wr1-f53.google.com with SMTP id
 ffacd0b85a97d-4ecce8cff9aso1457419f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Sat, 19 Dec 2026 01:38:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797673127; x=1798277927; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=1hFkF+vSsHEbl5+DsRITCuFlAdnWpRGQM11HQoZNo0s=;
 b=TzN3U8H5utS5sHaXZoROqynIxL4sjcQ51x5MnNPU4V8H0D6B0rv9hoP72cxBYYy4rR
 V/524e2Q4iy2nakRhV7njK6lReljrJVg88m8GOaVuhWjAkgx+csJ3YE9kbCFUXX5NnQL
 ggZFO4iGA9olwhQEyMbbMXj+wFiK9GqidS1coyLw1mkB+3+e7A+flMw5Hi3V7y88C4Og
 V/Ax+OPe/7EWgj9iir/khVHwZCAj1LqQhY6FZqqf0xXDiKNzd1vWLzCctzy8uRwRE7qT
 LMXEq1q/w6u8tZmJUuAx6AZ66297rfPqrIfnIlQR4vH3tV/zp1N095eLqo1zFk50tLTn
 GCRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797673127; x=1798277927;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=1hFkF+vSsHEbl5+DsRITCuFlAdnWpRGQM11HQoZNo0s=;
 b=B7wHbp+zibs7BdDQPJiYIKdA5Kxz+X0dClcAqlNzC/nRD2Kna2iiAxMCwy+KKtjqWH
 xhKyDGBAZF0B+4rn/JWA2fwzDjRw5IUEh6hDPGLtVVdk7V2D5mwYUvoJPRTarTw+ZOFq
 dHCE0ODY7233TgUnJS9qKeDfKq6rurliLwIqusF8Tg+ERMhheTQWQ2NaIpRCcmb0TV1l
 CJcLjlwpNXitiz9q82XbIFE6CN3OxD1rJFpJmYzLWBoh6XuNiKT/E9J3fgFeKLR67EUD
 n6OTp1ws6mzS3khTOu3XLnGolTr1z22kRMjwTO97qPlESll5/Nyr04hwprYpAPPqE1mn
 xnIA==
X-Forwarded-Encrypted: i=1;
 AL+hErGLV1DXUg6NnaRpbDkKmhphCVTLfI99Uosng696A06GjvV9iVKB6D1BoUjgoPrgoA1vZOdpVz2xUGUbIqiF@lists.sourceforge.net
X-Gm-Message-State: AB4q+uGgdA3gSKMXPHh+mlVi4WMEcMsjcvUHb75l1jvvcLWbjP1rabeH
 1aeXLvKBM4Z1W9qj9N6mKhN72CaaI0y8YDo0dqxbg2RFMi8v7vWWmbJXHtdID0fUT/uH36PW9Zd
 zQwpeoHUeoNhrSCHKVALIEPuB5mtECIYWNYzc6ep7KuFVLzB25UhkImzg57TFox2kj/Ga
X-Gm-Gg: AZFdTZekUZj6zVKH68whe3LazpS9FC7MNva6onSUcQeKcNdMcMLKJBdBU9iRaDYAD/1
 d/O1n4G67iRdZ3pQtw7YJ1vleQPflkE5s2pgWVsEH5AU8YWTWyl1b91OQzGiV59hXKG6Z4/FT1a
 8xvzuMBEAPwvg7Ehft2A1tB7pxOexGsyFjokklbrEEer8Fa7cQV8uQktbGGLfmR0uVI1NDeSE0j
 OJVAKbsGd2SeGcfWRPkhV5A/eoBhTLHEyb6T188rXsHtbns/MVovUQy03vgR/BgAq8dX7xAcBP3
 yunBvYhoP+BeldbRiinNMrESI+kjOj0o39nluKv9iOGAGc2soqclIBNr2kVb54uqX3wl5qTGIUV
 V4G8tYy3hEyCCwEFxcist48LdSaekpUNJ2GZBs6E1DsAiHVjJ5gVi1ZsRuvIZb7KZoRMzkt2pt4
 D0Z9wnyLv1WVkjLjAnxhKG6voHwp2iESaOu1TAuicuD47SmAv52QRyIW8lDlN0vqSRwKX+5O/ND
 tcii1qw+AfQMCjbAfwIGx1sv0gdPH7o8Mfhs+SkqFDdzAwd2adLFep6fdhmv4rT7IbQvtJvAQ2V
 G38wvfH836ViGwgUFzVXaGEfzNYw8iYmC2OFzv6DkCGJS0XESShTdh95iahhhG+1iDHMdawUTUE
 PBge8U7/KmHUBZVEuWQHwXDtH+fP0we6zI3D9nltQVNqRFedDgPruwMcj4M9N5TQoCBZKvU802J
 gYQKtY/KS9//pQHg2IdZ4PEenth9HsPqepmGOrLw==
X-Received: by 2002:a05:6000:2283:b0:4ee:6d48:9596 with SMTP id
 ffacd0b85a97d-4eef5f22fd1mr1460208f8f.33.1797673126734; 
 Sat, 19 Dec 2026 01:38:46 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee19de66esm2625896f8f.39.2026.12.19.01.38.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 01:38:46 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sat, 19 Dec 2026 09:38:45 +0000
To: Hansaem Wi <hansaemw@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I9a85b3b9f9ec03e5684d02aec634acc13b8ee745
X-Gerrit-Change-Number: 2450
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2450?usp=email>
X-Gerrit-Commit: 793d4cf35900f023e6e24facede26bbeff715d8c
X-Gerrit-Comment-Date: Sat, 19 Dec 2026 09:38:45 +0000
In-Reply-To: <gerrit.1797643618000.I9a85b3b9f9ec03e5684d02aec634acc13b8ee745@gerrit.openvpn.net>
References: <gerrit.1797643618000.I9a85b3b9f9ec03e5684d02aec634acc13b8ee745@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3NjQzNjE4MDAwLkk5YTg1YjNiOWY5ZWMwM2U1Njg0ZDAyYWVjNjM0YWNjMTNiOGVlNzQ1QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <efa4be398996839578f29f82ef815f3a605bbb4e-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xeqtx-0000000026f-2Ep7
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: manage: Clear
 management command arguments after use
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
 openvpn-devel@lists.sourceforge.net, hansaemw@gmail.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============6897130382970244659=="
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6897130382970244659==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="vB+wtecOcbg="; charset=UTF-8

--vB+wtecOcbg=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Hansaem Wi=2E

Gert Doe=
ring has posted comments on this change by Hansaem Wi=2E ( https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2450?usp=3Demail )

Change subject: manage: Cl=
ear management command arguments after use
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1: Build-Request+1


-- 
To view=
, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2450?usp=3Demail
To unsu=
bscribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=
=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: op=
envpn
Gerrit-Branch: master
Gerrit-Change-Id: I9a85b3b9f9ec03e5684d02aec634=
acc13b8ee745
Gerrit-Change-Number: 2450
Gerrit-PatchSet: 1
Gerrit-Owner: Ha=
nsaem Wi <hansaemw@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn=
@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering <gert@greenie=2Emuc=2Ede>
Ger=
rit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openv=
pn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Hansae=
m Wi <hansaemw@gmail=2Ecom>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rf=
c2549=2Eorg>
Gerrit-Comment-Date: Sat, 19 Dec 2026 09:38:45 +0000
Gerrit-Ha=
sComments: No
Gerrit-Has-Labels: Yes

--vB+wtecOcbg=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Hansaem Wi=2E </p>
<p>Gert Doering has =
posted comments on this change by Hansaem Wi=2E</p><p>Patch set 1:<span sty=
le=3D"border-radius: 3px; display: inline-block; margin: 0 2px; padding: 4p=
x;background-color: #d4ffd4;">Build-Request +1</span></p><p><a href=3D"http=
s://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2450?usp=3Demail">View Change</a></p=
><ul style=3D"list-style: none; padding: 0;"></ul><p>To view, visit <a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2450?usp=3Demail">change 245=
0</a>=2E To unsubscribe, or for help writing mail filters, visit <a href=3D=
"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><d=
iv itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope i=
temprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itempr=
op=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2450?usp=3Dem=
ail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div s=
tyle=3D"display:none"> Gerrit-MessageType: comment </div>
<div style=3D"dis=
play:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Ger=
rit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I9=
a85b3b9f9ec03e5684d02aec634acc13b8ee745 </div>
<div style=3D"display:none">=
 Gerrit-Change-Number: 2450 </div>
<div style=3D"display:none"> Gerrit-Patc=
hSet: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: Hansaem Wi &lt;ha=
nsaemw@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer:=
 Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"displ=
ay:none"> Gerrit-Reviewer: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </d=
iv>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;=
razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: op=
envpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div sty=
le=3D"display:none"> Gerrit-Attention: Hansaem Wi &lt;hansaemw@gmail=2Ecom&=
gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;=
arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-C=
omment-Date: Sat, 19 Dec 2026 09:38:45 +0000 </div>
<div style=3D"display:n=
one"> Gerrit-HasComments: No </div>
<div style=3D"display:none"> Gerrit-Has=
-Labels: Yes </div>

</body></html>
--vB+wtecOcbg=--


--===============6897130382970244659==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6897130382970244659==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6897130382970244659==--

