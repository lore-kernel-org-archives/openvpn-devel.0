Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B35D606A688
	for <openvpn-devel@archiver.kernel.org>; Thu,  3 Dec 2026 15:11:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=cZuujvfD;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=mEcIp8K7;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=VlUCU4GJ;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=YC+Ynvou
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=J+YTUAafvkrmsazp2cFUFyLENdwDIJvw/zT4vMIsK7Q=; b=cZuujvfDtwBevq0m+XKfZ5ugTW
	YQnG3Bl5kiVlUH269OEEeef1rCoXfGGDxmshX7HBW3m5ktIeWAXKR6SGaBwAaIeB/TjTEu9SEDmKp
	C8ahcP5R4C0uYDiI7TBEF5KF3Gjv08h+CBEsymxWuzd8IOIBikPtU6xFUREZJIS/e42g=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZ8TC-000000005E4-2FdZ;
	Thu, 03 Dec 2026 15:11:38 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xZ8TB-000000005Dx-1d9x
 for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 15:11:37 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=D8vD/YkVHuSnMJwGC7YIpioRFKT62Hx/D2J7qBxqnek=; b=mEcIp8K7qZukyBCkUQ1coelUL6
 fGP5wy7v3NoBkssjuoyq8+WALCsxKnhcq4bps5OrR8ZGGI09bI7OvKpAXtLgNLOTskSJ7u1rq9nhg
 pODF0r+7y4asPu5Sj/GvKVFADZQ7BRtg688lAX4W9X2gxerSoIvMihsu7CAyLJWe835k=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=D8vD/YkVHuSnMJwGC7YIpioRFKT62Hx/D2J7qBxqnek=; b=VlUCU4GJUBF5i5X12EYJnMap9P
 Y8QQdiI/+40vnzTQyMF8a9TGCd7WUFS9wJ7acQ1DUx8EzrNtRakLoOdrbx9WHAp+unwUgpvZ8LhOy
 qPZgV2CyYTtOxFPVik6PN8C6gd1DyjLlGeednPsOxJA4tck/iNxs2kHAp75CR/XjQ2Rw=;
Received: from mail-wm1-f42.google.com ([209.85.128.42])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZ8T9-0000000020e-45E4 for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 15:11:37 +0000
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4a214c5c4c0so136365565e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 03 Dec 2026 07:11:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796310689; x=1796915489; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=D8vD/YkVHuSnMJwGC7YIpioRFKT62Hx/D2J7qBxqnek=;
 b=YC+YnvouWkytff4PhI00tng3jeQm1hOJwpx4PCzJpH4MgVYWzXhuc+K994rV1olg0f
 MiEM8v6iwg7u35gPxt/10Uq4Pkd4kBqhwuwVFW6xppJCVGciQBDX7q9/eM0XuIk6nYe6
 kUbaUZGpOImKYmv5lFI7xsxd7c7UhPEPNg0C35h7cFLaRdbzvTLPWCR7vUOp3wnVfjsa
 q54lJnhUQUrAd7818MaSGeZdKR8LzpNva+6RbJjoVy8/z9Yd8kKSkgq1cbjqpOdIgYf/
 QG/FvNow50/64U7XKmRLnIzVtytOpwMSl1Abx3sp1NA+b6E66eFtpHTMJet5e7H7IH/k
 X6DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796310689; x=1796915489;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=D8vD/YkVHuSnMJwGC7YIpioRFKT62Hx/D2J7qBxqnek=;
 b=LLiiJlsBKoNrFJj4GA/9JvNMfhqkwTpAu19GdW2aQQVX7xVIFyjrB3s35aUT4YVYPa
 U59neDa/Oq2KEb4epQQTARrLILng/IfdxHki0VF5Jig60FmY4nsbShpM7Dm/eOIX6tKU
 DBFhGyYXg5W/1uPofVTjtp2MX3MOORwOIGvQMBFfwIEu4SuZgyehNdgoYiG29oOcJK0s
 kmYPU5pNkrpb8DMvxhKvDonLBugapoWOJSwT3NcBoSGTndel9MO4DtMDwMmbbPuniHRz
 D7dY3AJmH3w+kVDDxppolYFKztV9VjWqahzwHMzTt5DNWGuCzGdiVMVWb4xHruw+Mj5f
 a7Lg==
X-Forwarded-Encrypted: i=1;
 AL+hErHEAH/nkSvzeRjGpfNPuWNOr+1btCioELR2h7oYtUoe2o75g+h986R5pAgD/U5w0vsU9mbTYvmoZ9V1rYbl@lists.sourceforge.net
X-Gm-Message-State: APuU4Z9AFz2gmvUeDpHKtiy038rRxWjosRkmrVKiakN09v0XoOJH59+d
 ynnfrQDuKGXifD+4Kk+uuRiW23OODwtzIyByycpTDnUkyrQGeHtnUWeGcggj3SWo8RKSb2XgT+P
 LgtMEdMZChlGGI8Lw92luZ8yfQ38f+Ep5m3yxi0/UGqd4Me2xvqM6dQKMz9jAJGCIxlcp
X-Gm-Gg: AZFdTZfFqiGBsL36JYz9PpHfquodJIHnEKetlOoHLvwQshEIMWk4EP6YzTc29AoSuAZ
 LxoDtJziPqWXCQ3ddUqBA2Aq88Yt+y2khlKoq7SXZM2Dzd4J3J4Kd0jNfZ7i7m8h6mj2i4LqYie
 wxkZ5w5MMNA23ECvUJmJInFivI9PYZlSxxStOgOeCOk9vFVmJdRatutD6Lz3TM5nV9FDiAvCL8g
 B5qo+YSZbvBi4qalu6J0MgJGQGiUoHiWUf4aPJ2QPUno/h632N+qTmhyU65Q+bG34HR7z8qc8Xl
 6448vCEB1P6UyQtEzp2sgqQejCrbPUf+odPsHJfTiItOjgVrGAnHD8cCmqnfz3p5DdwnzC6Ec1g
 CWoa6AHKA+yBtZZl0xx2VecGDCujomV9WrBX0vw1BhpVnh+Ms3uxbK/Fm2fIkkt5C1H/cDOFKLy
 AfCj1kAD2aucb1XwOxD2qIWMbv4jBTnD8urcOK8Ox+4LX2Atd+c2UEyY8i6vORnY9njn4UTttKA
 kijhZTmD5tcJ0ZlktPDh+GzjUJErBpiNaF30UOdDzRE3sQbAab3Hpd42WYCYwE9gkruOJAgioOE
 6MJiW6CsDh4C5jSza5XF/jk8fG93L7/q6ecp7im0ag4MqfjTnZJlLODFTtzqXdeBj9Y/1GsKK6X
 zu2PeQJzpxc5LezFtnaRNoHjkkQBaTjmS8cRrFa4gfTza3na5nuoDJlFNx1IvRvAIKFGzwA1IEe
 e6IdvUHCogLeRezw==
X-Received: by 2002:a05:600c:4e4c:b0:4b6:5dac:b61e with SMTP id
 5b1f17b1804b1-4bb88938d2dmr825874405e9.32.1796310689192; 
 Thu, 03 Dec 2026 07:11:29 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb906635c7sm826181365e9.2.2026.12.03.07.11.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 07:11:28 -0800 (PST)
X-Google-Original-From: "Antonio Quartulli (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 3 Dec 2026 15:11:26 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 8
X-Gerrit-Change-Id: I601454a511c9aac4f37d8629b1692266cdbd6885
X-Gerrit-Change-Number: 2154
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2154?usp=email>
X-Gerrit-Commit: b14125b726662a3f4f42066d702f78dd1390f8f3
X-Gerrit-Comment-Date: Thu, 3 Dec 2026 15:11:26 +0000
In-Reply-To: <gerrit.1794074511000.I601454a511c9aac4f37d8629b1692266cdbd6885@gerrit.openvpn.net>
References: <gerrit.1794074511000.I601454a511c9aac4f37d8629b1692266cdbd6885@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk0MDc0NTExMDAwLkk2MDE0NTRhNTExYzlhYWM0ZjM3ZDg2MjliMTY5MjI2NmNkYmQ2ODg1QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <dfdf07aa871bd48d379f656fe6b359aca95c9cbb-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xZ8T9-0000000020e-45E4
Subject: [Openvpn-devel] [M] Change in openvpn[master]: route: use the net_
 API for routes on FreeBSD and DragonFly
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Antonio Quartulli \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: antonio@mandelbit.com, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, gert@greenie.muc.de
Cc: "Antonio Quartulli \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============7772305901561117081=="
X-Spam-Status: No, score=-2.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7772305901561117081==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="OtHVZUshCKQ="; charset=UTF-8

--OtHVZUshCKQ=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Gert Doering, R=C4=83zv=
an Cojocaru=2E

Antonio Quartulli has posted comments on this change by R=
=C4=83zvan Cojocaru=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2154?us=
p=3Demail )

Change subject: route: use the net_ API for routes on FreeBSD =
and DragonFly
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=



Patch Set 8: Code-Review+2

(1 comment)

Patchset:

PS8: 
looks good and=
 sound to me=2E Tested on FreeBSD in KVM, also with if_ovpn=2E



-- 
To vi=
ew, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2154?usp=3Demail
To un=
subscribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=
=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: op=
envpn
Gerrit-Branch: master
Gerrit-Change-Id: I601454a511c9aac4f37d8629b169=
2266cdbd6885
Gerrit-Change-Number: 2154
Gerrit-PatchSet: 8
Gerrit-Owner: R=
=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: Antonio Quartu=
lli <antonio@mandelbit=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@r=
fc2549=2Eorg>
Gerrit-Reviewer: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerri=
t-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attent=
ion: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Attention: Arne Sc=
hwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Attention: Gert Doering <gert@gre=
enie=2Emuc=2Ede>
Gerrit-Comment-Date: Thu, 03 Dec 2026 15:11:26 +0000
Gerri=
t-HasComments: Yes
Gerrit-Has-Labels: Yes

--OtHVZUshCKQ=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Gert Doering, R=C4=83zvan Cojocaru=2E <=
/p>
<p>Antonio Quartulli has posted comments on this change by R=C4=83zvan =
Cojocaru=2E</p><p>Patch set 8:<span style=3D"border-radius: 3px; display: i=
nline-block; margin: 0 2px; padding: 4px;background-color: #d4ffd4;">Code-R=
eview +2</span></p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+=
/2154?usp=3Demail">View Change</a></p><p>1 comment:</p><ul style=3D"list-st=
yle: none; padding: 0;"><li style=3D"margin: 0; padding: 0;"><p>Patchset:</=
p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; paddi=
ng: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2154?tab=3Dcomments&amp;usp=3Demail">Patch Set=
 #8:</a> </p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap:=
 break-word;">looks good and sound to me=2E Tested on FreeBSD in KVM, also =
with if_ovpn=2E</p></li></ul></li></ul><p>To view, visit <a href=3D"https:/=
/gerrit=2Eopenvpn=2Enet/c/openvpn/+/2154?usp=3Demail">change 2154</a>=2E To=
 unsubscribe, or for help writing mail filters, visit <a href=3D"https://ge=
rrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscop=
e itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"=
action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" =
href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2154?usp=3Demail"/><meta=
 itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"dis=
play:none"> Gerrit-MessageType: comment </div>
<div style=3D"display:none">=
 Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch:=
 master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I601454a511c9=
aac4f37d8629b1692266cdbd6885 </div>
<div style=3D"display:none"> Gerrit-Cha=
nge-Number: 2154 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 8 </d=
iv>
<div style=3D"display:none"> Gerrit-Owner: R=C4=83zvan Cojocaru &lt;raz=
vanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer:=
 Antonio Quartulli &lt;antonio@mandelbit=2Ecom&gt; </div>
<div style=3D"dis=
play:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt=
; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt;ger=
t@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-CC: ope=
nvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div styl=
e=3D"display:none"> Gerrit-Attention: R=C4=83zvan Cojocaru &lt;razvanc@mail=
box=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Sc=
hwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"=
> Gerrit-Attention: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<di=
v style=3D"display:none"> Gerrit-Comment-Date: Thu, 03 Dec 2026 15:11:26 +0=
000 </div>
<div style=3D"display:none"> Gerrit-HasComments: Yes </div>
<div=
 style=3D"display:none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--OtHVZUshCKQ=--


--===============7772305901561117081==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7772305901561117081==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7772305901561117081==--

