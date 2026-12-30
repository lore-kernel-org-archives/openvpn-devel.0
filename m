Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72B6C606A31F
	for <openvpn-devel@archiver.kernel.org>; Wed, 30 Dec 2026 18:06:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Kae6fGUP;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=CIjZaKTM;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=NNhuSfUQ;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=WLaS6Xfv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VdkJlxyak+scQAWUYP2lY5Iowd+BYzC2GiuIIRqKwq4=; b=Kae6fGUPw+gaRRMLpfUtPRs5ZQ
	Sb1rAqYwB4LFKkxdAN3izBiTqjOAsKeWIrlesLU0OknolaYTDYrl2Fcg0+BOm1urqfZaPz4ZlfvXY
	ZonoOqYZ+xs1G333niJbIztjxSBpxVSQqPb++R3Kj+l6xJJR8aiCmlcVgRTICfD1vaAU=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xiy4U-000000007vs-3RBn;
	Wed, 30 Dec 2026 18:06:46 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xiy4S-000000007vf-3HN5
 for openvpn-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 18:06:44 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=aVwwBY1oyKvAtrXkDMMX0MM8uFNBfofNJGvztIszGes=; b=CIjZaKTMwGO28w8Oaw1rQLy4tU
 tOeCECvDNs4GM2k6IFaGBaBfLA3sZvdIhbAN2glG2UrG4OGfFh8jVIdax1E+N5m1xj8jm0X7+vOb0
 XUSxogJWOoWZTUCoEZFB5tkZmWzoH8L75YSEXC8gIPDX3TBMB5mH3irUmMMYT6ginhbw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=aVwwBY1oyKvAtrXkDMMX0MM8uFNBfofNJGvztIszGes=; b=NNhuSfUQVqG/lFPlFtOaJGmN7P
 rfViLERbvwck9/wgaaDMRmIe2/5vS+gHwRY19aHGUc67O3d0GBITNyh87GANHP+N7HFULLGEP5pFy
 Jti0RUgblX4D40ugANw0u62Mu17KB5S8EcFcUnV0HFOvc40KsgFXz/VHA/DRFisHBkrA=;
Received: from mail-wr1-f50.google.com ([209.85.221.50])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xiy4R-000000000qM-3gvq for openvpn-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 18:06:44 +0000
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-4efc3dab70bso4037887f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 30 Dec 2026 10:06:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798653997; x=1799258797; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=aVwwBY1oyKvAtrXkDMMX0MM8uFNBfofNJGvztIszGes=;
 b=WLaS6XfvbpVEgK04aRRweO5zFrbc9fSUohHv7ibd+OZX7G/E4aYNO8tfKt4xQ061Jx
 jxTIadmvA0n9fY5HHBJDtW0XTAvegd4dZbl+kuofj7y58M5X8Mnff2QH/XaGDsr1b34I
 AK5hXy9NMU/fEE/RLRpx5BEhXiq8ZvpQgYjJ6dls+A6vfALa0q7PGz1LOwDiRsxLTqJy
 t9gn6TFYBEJmBGgjZFfdO0lqSoaQEmjWhCLTtphthRSxmHgL19zgw/zQnVG8vmqatPJq
 bJfbDY+ToJynT9cafkJG/WN0BNQZjnInv84LS0jsqGGMrYYrPh2jbS2xsPND6z7nOrPb
 TIAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798653997; x=1799258797;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=aVwwBY1oyKvAtrXkDMMX0MM8uFNBfofNJGvztIszGes=;
 b=R8ADe6u6JQobNpl7HX+qapUfo/Ve1l3pmSeR5EG/6/e6dEoX7/SXYPnDSBZg2r8ION
 ie4IloklHEQ8KOw5Jbl4pS9hm0HBk1BuIK0rLKwFuULpoR1WVHeE2sC8ngSLqhnRvn0m
 pI7X1qY+vkdC/MqzMXYnMaW1DnP2BuznxiMlE47FnsJDOtuigqO6Ip3Q8B74AebApPFX
 SHjj5RltRyAwkpCS8x1g6Iv0lis9QyogGCC8e9vbaNJJb/mztMzTq3fq9F5lAmhG6O7T
 8HJYgTNERGyqVL1yMmNnxszozdFsQj46vNNILR8thB/mWJ6kk1nxmpQYIsGv/Ax6TC7c
 0v7Q==
X-Forwarded-Encrypted: i=1;
 AL+hErH5g4uRLurO0Aw6rRRGxTcnXozksy2cBsLugS13CJrGkwYKV5bLH4i4hzjPy7j1wGqJpyNqKcM6Pq0YN5CH@lists.sourceforge.net
X-Gm-Message-State: AB4q+uHLzbs0kZ3ua1gWaJgmSo7KYRkvm4tc7cWs5RipE67HjHdgQyo2
 3gDCq1EBycNvSvybGaa2HK0BkoX89eIuvD/nYtNjZsVFVRuMtFoBnYNkXXzAYBXLM9QWDOB4dsH
 kPvfMNVhDEq2QJHq4AO/cXBr7NkYgV5gomiFxijIhbrh+RGtnSjDKSge4Wx+pK8N2yPqxZHNOdV
 kSlAqxmQ==
X-Gm-Gg: AZFdTZfV9ZWjNb6MEc0QySwgShm3GRXYKNnKND2zDROJKK4VOHp5EpB7DSIVPzPcsAo
 whOk775I4AeJfz6tziC0AZ85C8QQ1/JWxJyUqqs05DAHtCO4gGly940i7DDZ5c8J8wQTWIQlePz
 2A23eq4f9JEXO5d7RlBRhnV3yc/k9QjenOU6IEGNq6DKrMdf3MUAN+GFjZfGCMBuoiv/DhnZ89R
 Xt9X3d7cpyUD7cpGDe7e9x5lHX/vCq0CJqVm/pZXAHqCvojKAnhhFohWsTSeB9R1hVfpp11pUQq
 JuH0GfoRS9bmYJogOsoQGHFA8o0aH7v8RGiMAKYoa93UHKGrPbpvIxaoIZgAEG04qpoaikSN7Gr
 hLkN9usTcnljc980/ge6mInr79lnrfdlD7+5bm4C0sz84945VcL9JjCyx/0mG2X4CeE40mFV5Mu
 MCQDzJBtzsz2jx73fvDAJR94RG1Aff+kwttRdk9d0T/sjGQ0z5ByEAKsZbyhTYxoVkEk42vwCrp
 5HBufnM8RGl85BwPfx1fCbN7VJtIK0AUFTkxDJ053+6DRc85Q34ghVu5fLA9PXfqEE9l7BL3qzg
 Rdj8kYRG1XkiOeUUKQTqkro6xCa7JbwjQpjTvZONgFT5t5U1yYK1r6s6fL+pXThNfpySBsjy8MO
 1a2KrxyNpDWxvy7tk65JIhm3n75u78vScX3LOXTzpD3AhmEs/+RDxgsHJ8NmM0qfeJtpSGEyWRg
 HDubfO3rGezyozZ3UD8r29VJMZOkZr1OzPahhNww==
X-Received: by 2002:a05:6000:3105:b0:4ec:fa6:295b with SMTP id
 ffacd0b85a97d-4f00dbfa349mr40734716f8f.52.1798653997083; 
 Wed, 30 Dec 2026 10:06:37 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f1420635cfsm46289375f8f.29.2026.12.30.10.06.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 10:06:36 -0800 (PST)
X-Google-Original-From: "buildbot (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 30 Dec 2026 18:06:36 +0000
To: Ralf Lici <ralf@mandelbit.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: combinedCheckStateUpdate
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I0fcbcf594ca13cdbc9150d1f63b534660353e5ca
X-Gerrit-Change-Number: 2515
X-Gerrit-Project: openvpn-rfc
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn-rfc/+/2515?usp=email>
X-Gerrit-Commit: 3280ba9cda8050bee01169cfb5046e8e1e9507e9
In-Reply-To: <gerrit.1798653934000.I0fcbcf594ca13cdbc9150d1f63b534660353e5ca@gerrit.openvpn.net>
References: <gerrit.1798653934000.I0fcbcf594ca13cdbc9150d1f63b534660353e5ca@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4NjUzOTM0MDAwLkkwZmNiY2Y1OTRjYTEzY2RiYzkxNTBkMWY2M2I1MzQ2NjAzNTNlNWNhQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <00ee968d68708777cd89dcd3f3c084c9437afe28-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xiy4R-000000000qM-3gvq
Subject: [Openvpn-devel] [S] Change in openvpn-rfc[master]: epoch: aggregate
 verification failures across active and future keys
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "buildbot \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: yura.darnobyt@openvpn.net, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, ralf@mandelbit.com
Cc: "buildbot \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============0535529403022427137=="
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,WEIRD_PORT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0535529403022427137==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="r9DsX/ZCf5U="; charset=UTF-8

--r9DsX/ZCf5U=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

The combined check s=
tate has been updated to SUCCESSFUL for patch set 1 of this change ( https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn-rfc/+/2515?usp=3Demail )=2E

All checks:=

Successful: ubuntu-2604-openvpn-rfc

Change subject: epoch: aggregate veri=
fication failures across active and future keys
=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E
-- 
To view, visit https://gerrit=2Eopenv=
pn=2Enet/c/openvpn-rfc/+/2515?usp=3Demail
To unsubscribe, or for help writi=
ng mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail
=

Gerrit-MessageType: combinedCheckStateUpdate
Gerrit-Project: openvpn-rfc
G=
errit-Branch: master
Gerrit-Change-Id: I0fcbcf594ca13cdbc9150d1f63b53466035=
3e5ca
Gerrit-Change-Number: 2515
Gerrit-PatchSet: 1
Gerrit-Owner: Ralf Lici=
 <ralf@mandelbit=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=
=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
=
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>

--r9DsX/ZCf5U=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>The combined check state has =
been updated to <strong>SUCCESSFUL</strong> for patch set 1 of this <a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn-rfc/+/2515?usp=3Demail">change=
</a>=2E</p><p><u><strong>All checks:</strong></u><br><strong>Successful:</s=
trong> <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/b=
uilders/684/builds/5">ubuntu-2604-openvpn-rfc</a><br></p><p><a href=3D"http=
s://gerrit=2Eopenvpn=2Enet/c/openvpn-rfc/+/2515?usp=3Demail">View Change</a=
></p><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn-=
rfc/+/2515?usp=3Demail">change 2515</a>=2E To unsubscribe, or for help writ=
ing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?=
usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2E=
org/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://sch=
ema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenv=
pn=2Enet/c/openvpn-rfc/+/2515?usp=3Demail"/><meta itemprop=3D"name" content=
=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Message=
Type: combinedCheckStateUpdate </div>
<div style=3D"display:none"> Gerrit-P=
roject: openvpn-rfc </div>
<div style=3D"display:none"> Gerrit-Branch: mast=
er </div>
<div style=3D"display:none"> Gerrit-Change-Id: I0fcbcf594ca13cdbc=
9150d1f63b534660353e5ca </div>
<div style=3D"display:none"> Gerrit-Change-N=
umber: 2515 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 1 </div>
<=
div style=3D"display:none"> Gerrit-Owner: Ralf Lici &lt;ralf@mandelbit=2Eco=
m&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt=
;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-=
CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<d=
iv style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@=
rfc2549=2Eorg&gt; </div>

</body></html>
--r9DsX/ZCf5U=--


--===============0535529403022427137==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0535529403022427137==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0535529403022427137==--

