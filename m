Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D299606A31D
	for <openvpn-devel@archiver.kernel.org>; Tue,  8 Dec 2026 17:02:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=akhVKNoh;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=mJ8yuTWd;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=c3k+5DuS;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=bDuDOhlc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FZ7k1a9va+K8UbVogBszJiIvKUE80vvdhQKlk6p5DRA=; b=akhVKNoh/xmUvubM8Y/bxQpI2a
	AQlNd+/vcPo0DbcXePGxdOevdNuPeV/bj3oqri9qOftJsoISHmK2lXtQpzJ8rAqNc9cPGdaAHDR+8
	9lvqD+W7buD0Pw0MpS0yN5EyxSBBDsgzhFo8Rw+J3iC2DQpoCBY+xrQxWq6TguA9pMqM=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xaya5-000000005Dq-0Plp;
	Tue, 08 Dec 2026 17:02:21 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xaya3-000000005Dj-29os
 for openvpn-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 17:02:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=I0IU5QmhDBJsQ1PLp+rPnESsmL6+qIJokGM/ym+l8P4=; b=mJ8yuTWdTBkNo1gBJ3DlREI87I
 E0FgklVhAtPxskHfsNe9eALjyN04FsNXozgs7dPhnF5pFyEHSLqEx/iznROhCQKtDkGbZmVsU6VWt
 07bCZRAaRQFJIn2e1majuTMbkQ0B0BqMf722pQzarQEVISTipRCWnDWkP5yFaaoKzQY8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=I0IU5QmhDBJsQ1PLp+rPnESsmL6+qIJokGM/ym+l8P4=; b=c3k+5DuSBxbobHA0acyV3IOOy+
 Zppxa0zWdAPWBhu+4yD0MVk+L58qHUlxYdHMvLTu8Udh6k3WjAD5hHiv1ABMoJi8XxaB0d2DtuKI8
 z9dMsV5QcuGhWArULw6S2YsdGxtqZBu8wrGiDkZd/hYYHdv00leK5q16kb7JHWddvyX4=;
Received: from mail-wm1-f42.google.com ([209.85.128.42])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xaya0-0000000014K-0K9X for openvpn-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 17:02:19 +0000
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4a3517554f7so41884575e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 08 Dec 2026 09:02:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796749329; x=1797354129; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=I0IU5QmhDBJsQ1PLp+rPnESsmL6+qIJokGM/ym+l8P4=;
 b=bDuDOhlc+Io3bq/HFjEP+eA6s6Yw+uz3OAMihSoV2QZLWd3JEuEijGraNu608Op0Jb
 6/CmY+4mA62OEm56lS8hN3KRWiLH7ZKpr81Ubimdwxq/V3ESoeyZvxphBVUrn9jColIp
 XhX7sRTz3oxnmXTNMdXzu21pMBXKcaGIUgT9gEt/bhZJf+rxP4lVKthcckR/CkmLiL1E
 VsLFMKpqMk2z5t34tq8/lbuGY4lFPhHyGy8pyrJWE3bvY9G70gtYys1A2jYzyHCc+JLC
 5tUkKX+vtzvME5qYer/qchGq4sqsvjitsI3v0yzPjsy683etWc7xHgTjg8ExoFe/OefY
 c+Kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796749329; x=1797354129;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=I0IU5QmhDBJsQ1PLp+rPnESsmL6+qIJokGM/ym+l8P4=;
 b=H3QVVbMDTTvM4smSGnbtgwkXJLixvrkyFzyVrjG2/RQBaCnFVuLj58Br38WbzocZ5s
 +F6HroQRh2sWnwKW7W6zuYisIl7aUC6n0KdixMZjBzkCGbJbgrheHrszJbVV1NVdLbPy
 ZGL3yBD1U6SsPNawCIz2IhV6f7UWf0Rr3DiLUNYG2EPtKvEglijA5VR0UPdNU7o2Zvj1
 zEpAevGjAGeirCf07yvYe11T0CN5BcZrXQLgDAJoeIu8iZWmBW50ZB6YmhaqgJ7y8wsk
 TdWIUO5fPyKPHl/2rozBsYDk2Md2wjDQB313YdANJv/KUEkoZ2ipl2OD90krp9045s7h
 UoQw==
X-Forwarded-Encrypted: i=1;
 AL+hErEYCeME30nwsXAzEtUZwQDgMnOEHFTy1XjHffQty0ZJc96by/4oy32pxwR7b34dPAbtoJP4jCfKd6XY1xHo@lists.sourceforge.net
X-Gm-Message-State: APuU4Z9cNgCo9CF0qAriNU/C452evXaPsXaqgFtmXQTzNSVh6gQfoaD1
 Uej9qS1t2zJrWlFUGz2/oJ1p6Z+vndkISoxdAiCsCT9hAe8e7KvO7DywRlyvL1oF0kMeoUSkTHW
 Ij6ZrrJHVt/Kxe01U5dDWpRN/FiU/OOyi6okSmaBNcLLD0GR4bYqJhLvnVSxmecvZEkKz
X-Gm-Gg: AZFdTZds3O2igLbWRf1Q8R9WcgJ6uRw8BvrWi/iuUNAiBNvxak9HVXLMC8l3nSeUVLd
 sUX0SVbkkyekpUuZV99AvznPAh31E+jm39oi66Ui+aKHsiJEY3xCKlQaX7ULbOw1YALYPfzzogm
 vxCICNkln+jgEkHSphE0IZekqgsB+Sk1pm+6PjwbSF1om87HLoByGOtcoVLzqT8rhl9zBW9JQN3
 ghM0p3oaPQHRsOf9NRwrVaBSofVP0Iu9Ku2jintM97OO+CZatz/ZP8zdJx62BvAmPciIQpkC+a0
 QFqjLor7nnr+3Rr4vBF+RWq56H2PR2vapAaZtEvLsRjWrxVVTtlq4leCgbUINqobI4lyjLY5Gvy
 +cUCSDpgu9RqLdUgBH/Fh9wcnlVvYHXRYucj/Ty7/z0iLDHa3wud6Mt0RgU7wnPAHagFm+0xPed
 /1PGVO7G+8jtKSZbgdt8QHm3b86QDOJ1rnA0SqB9LMbdy/pSZ8+GxYHJTY1kcEVVw9PCwXRwug2
 YUH7zadd0/FsTjGwrB1Qx5V3tR1YOp8zCEH5v7ruYz6pTh4jR1Sfd5SSh8aGA6UTTd45WGMs2Ru
 QQaxnhbalr7DzPWHakViePIKL+U3YDVyAkifWjUjlEmmkeb93CBQ6RBFkEyGh8mlXsl434Ej+W/
 HlPXkB0ZT82TZccYjI7gjKyusIR0F3j4PegEs/Sm5b/FIUtFegXoxpoSIKgUj0zE7MXNEpYTnTl
 hGs7r9p8UVbgqMuA==
X-Received: by 2002:a05:600c:1d15:b0:4bb:875b:3d91 with SMTP id
 5b1f17b1804b1-4bbeb8d0a28mr307434445e9.30.1796749329004; 
 Tue, 08 Dec 2026 09:02:09 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e028671560sm232289f8f.23.2026.12.08.09.02.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 09:02:06 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 8 Dec 2026 17:02:04 +0000
To: Ralf Lici <ralf@mandelbit.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Ic8c83132a4de64f27e6453ddb90ebcf137500db2
X-Gerrit-Change-Number: 1735
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1735?usp=email>
X-Gerrit-Commit: 5a088f96ab0d3b10e6d8c4f1bd3910a049909f1c
X-Gerrit-Comment-Date: Tue, 8 Dec 2026 17:02:04 +0000
In-Reply-To: <gerrit.1782545314000.Ic8c83132a4de64f27e6453ddb90ebcf137500db2@gerrit.openvpn.net>
References: <gerrit.1782545314000.Ic8c83132a4de64f27e6453ddb90ebcf137500db2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyNTQ1MzE0MDAwLkljOGM4MzEzMmE0ZGU2NGYyN2U2NDUzZGRiOTBlYmNmMTM3NTAwZGIyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <7db451afef1bbb6dc81fe303daa2e3fb00df0e34-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xaya0-0000000014K-0K9X
Subject: [Openvpn-devel] [M] Change in openvpn[master]: init: create and
 destroy Linux DCO devices with --mktun/--rmtun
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
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, ralf@mandelbit.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============3438778764133588043=="
X-Spam-Status: No, score=-2.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3438778764133588043==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="2xrHZ3aemwA="; charset=UTF-8

--2xrHZ3aemwA=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Ralf Lici=2E

Gert Doer=
ing has posted comments on this change by Ralf Lici=2E ( https://gerrit=2Eo=
penvpn=2Enet/c/openvpn/+/1735?usp=3Demail )

Change subject: init: create a=
nd destroy Linux DCO devices with --mktun/--rmtun
=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 2: Code-Review-1

(1 comme=
nt)

Patchset:

PS2: 
I do think this is a useful feature addition, but I d=
on't like all the extra code in `init=2Ec` - yes, it had the `#ifdef ENABLE=
_DCO` in there before, but it really should have gone all to `tun=2Ec::tunc=
fg()`=2E

I think we should use the opportunity to also have a single `--rm=
tun` branch that uses `net_iface_del()` for any sort of tun/tap/dco interfa=
ce (if possible?) and do away with that `ioctl(TUNSETPERSIST)` for device r=
emoval?



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/17=
35?usp=3Demail
To unsubscribe, or for help writing mail filters, visit http=
s://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: commen=
t
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ic8c83132=
a4de64f27e6453ddb90ebcf137500db2
Gerrit-Change-Number: 1735
Gerrit-PatchSet=
: 2
Gerrit-Owner: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-Reviewer: Arne Sc=
hwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering <gert@gree=
nie=2Emuc=2Ede>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=
=2Enet>
Gerrit-Attention: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-Attention=
: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Tue, 08 De=
c 2026 17:02:04 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: Yes

--2xrHZ3aemwA=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Ralf Lici=2E </p>
<p>Gert Doering has p=
osted comments on this change by Ralf Lici=2E</p><p>Patch set 2:<span style=
=3D"border-radius: 3px; display: inline-block; margin: 0 2px; padding: 4px;=
background-color: #ffd4d4;">Code-Review -1</span></p><p><a href=3D"https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/1735?usp=3Demail">View Change</a></p><p>=
1 comment:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"marg=
in: 0; padding: 0;"><p>Patchset:</p><ul style=3D"list-style: none; padding:=
 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-botto=
m: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1735?tab=3Dc=
omments&amp;usp=3Demail">Patch Set #2:</a> </p><p class=3D"blocks" style=3D=
"white-space: pre-wrap; word-wrap: break-word;">I do think this is a useful=
 feature addition, but I don&#39;t like all the extra code in `init=2Ec` - =
yes, it had the `#ifdef ENABLE_DCO` in there before, but it really should h=
ave gone all to `tun=2Ec::tuncfg()`=2E</p><p class=3D"blocks" style=3D"whit=
e-space: pre-wrap; word-wrap: break-word;">I think we should use the opport=
unity to also have a single `--rmtun` branch that uses `net_iface_del()` fo=
r any sort of tun/tap/dco interface (if possible?) and do away with that `i=
octl(TUNSETPERSIST)` for device removal?</p></li></ul></li></ul><p>To view,=
 visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1735?usp=3Dema=
il">change 1735</a>=2E To unsubscribe, or for help writing mail filters, vi=
sit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">setting=
s</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><d=
iv itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction=
"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+=
/1735?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div>=
</div>

<div style=3D"display:none"> Gerrit-MessageType: comment </div>
<di=
v style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"disp=
lay:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit=
-Change-Id: Ic8c83132a4de64f27e6453ddb90ebcf137500db2 </div>
<div style=3D"=
display:none"> Gerrit-Change-Number: 1735 </div>
<div style=3D"display:none=
"> Gerrit-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-Owner: Ral=
f Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<div style=3D"display:none"> Ger=
rit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div s=
tyle=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt;gert@greenie=2Emuc=
=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;=
openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:no=
ne"> Gerrit-Attention: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<div s=
tyle=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2=
549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: Tue,=
 08 Dec 2026 17:02:04 +0000 </div>
<div style=3D"display:none"> Gerrit-HasC=
omments: Yes </div>
<div style=3D"display:none"> Gerrit-Has-Labels: Yes </d=
iv>

</body></html>
--2xrHZ3aemwA=--


--===============3438778764133588043==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3438778764133588043==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3438778764133588043==--

