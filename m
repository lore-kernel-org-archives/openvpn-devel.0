Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AE79606A31F
	for <openvpn-devel@archiver.kernel.org>; Sat,  2 Jan 2027 03:58:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=GA1WnjJ+;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=BDPRUXPT;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Urbm0WCI;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Fe1aXOic
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=336x5U6mVe+Ctomeg0bw0nzc8avut+49+FDF5TM/Jq0=; b=GA1WnjJ+HWmPnim2ZYuj1/ZzFH
	zcLPAlbw2r8D6GJPkLDDqlqhg3mWYdP/hGkFrvolac5MDzeqLucbC/00kzxE4FAhynYL0JV91ImcO
	vnrhvSn+BPaY+CxPkVGvNJEXSIB1kH+U6XSVyG4mhvZB1ECMhbDCU4v6NIbrXeNeQrbo=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xjqG9-000000001kS-2ctw;
	Sat, 02 Jan 2027 03:58:25 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xjqG6-000000001k7-1rH2
 for openvpn-devel@lists.sourceforge.net;
 Sat, 02 Jan 2027 03:58:22 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=nMYsGjYJkgVR5kHBF6k4lKYsSrYvoQ6leq+sakCx6k0=; b=BDPRUXPTqesotwzSyAL/bPJawR
 1mhm6bPDKyEZ7d7FIn4O5MZ6l1ZqNi/eS9KU/vUL2S224O1PL3pV3qC9Ei4MD70+wJbmz//+D1kfd
 yh5tPEz/Id+mjCM35SWvUXrGDC4hoRQQLVltj7s1cxNja2f+CP/Op0yCGydrdx/GnYkg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=nMYsGjYJkgVR5kHBF6k4lKYsSrYvoQ6leq+sakCx6k0=; b=Urbm0WCIagrSWj/nPc4CsZ9mvZ
 PJ1AHvs9Q6GMDtZ8Tl5UChcgbAmHqi8CDx598ZTdnRh27Yq2GLCK+fCHCefOlz9n/1tymyssrQCvp
 QquSyH+bo+qDF9tqnnMBEud0IU4K6Bmv0rMCFiynBT1cw3xqkQgBayeT6OXSYBYnY2fs=;
Received: from mail-wm1-f46.google.com ([209.85.128.46])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xjqG5-00000000347-2xGq for openvpn-devel@lists.sourceforge.net;
 Sat, 02 Jan 2027 03:58:22 +0000
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4bdd71a0288so61315235e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 01 Jan 2027 19:58:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798862295; x=1799467095; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=nMYsGjYJkgVR5kHBF6k4lKYsSrYvoQ6leq+sakCx6k0=;
 b=Fe1aXOicDkgqle/ZD3ZhPKzwdY2F8rv4Oxq7IU6K3F4nSbGnvk6T/MwP9uV3Yfsa4R
 bi2erIgGgWpluls3VKaRi4Bw/bXtYm6hWuhbaOXIQY4G23Yl4zhraPUK368fznfokRoS
 RMLoyS51zKeJqq2ThYwhZDEqmbv8N1HfCGuZQOWypbY4I12ZTcHtLjDr6VhBPyaftPlF
 vrTcjY/zdg+8IzYpK0BQljpStsPHB1fHjxNzW0EnYJGE0cIPI+HIe8tR69795lgSEvEu
 KwLs0aRL46QnbeMBq+PL0t8CxMfYK1u3ESR0vzygIxTp0aMJnbUD3Mc/s6oxjyGGxsYL
 b75g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798862295; x=1799467095;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=nMYsGjYJkgVR5kHBF6k4lKYsSrYvoQ6leq+sakCx6k0=;
 b=VtbRBpAyMV3JL1WXd9NeFFvDbv58ha9enWzmdVEn7E3ce+yXb3RGLVmCJTS3l9oSMt
 zxHQKmR9Ea9nzRnjJr0WnAGpT2aOToYNmVlgJqbbteMRv1d8ifYyibuvmxAvZKAKhRcy
 KzRlaOVe9dr7eUMPPT5LT/la+fPOvjUu9PdZlCMeDpYpOGAcgmIJXOmANPsPpukOXK6M
 eeZDiK/KvEbJyB0UhGNKq6Es53lchyVwL1P6MMvjcMcUkXp8X1Fof7f+drAVetqIOo2r
 VOCV+CsWLwppVBLrvL+0OeY37AjNBsqIlOTY2bx4ONuYwP23XakolPLVe8hijYSbByY7
 j3Hg==
X-Forwarded-Encrypted: i=1;
 AL+hErGbZy/2rfMQNIOArBg4eztYp9+40Fg7n93XUSky7bB1K1VOC1XAzBYcYYYzBnKQwfcg8uNTxz62oQAUg+5f@lists.sourceforge.net
X-Gm-Message-State: AB4q+uGAiCu9Ps2dz4PzLZBESnhx+/ZOPfZJEIs+LfaY/9eiSVmXT5ri
 na7ZB8iZnyGK+X3c6ZXYOSs3DH6OPbDcXeq4EBA27OMZekNFNQYuI/S6yT4Zacv/AostrvWlgvF
 NaiDka3Wu4FpQNp+0v40Hrq7fT4xLRV1CkyIuPZtJTiqQC64tigWAPzrPJvEh7Fp61qjd
X-Gm-Gg: AZFdTZcoSuKdzy/vb9LsNpmZ3RWNFZTEELx4BNl/wAAUt8AV6ACqDBI4c6v5chU+h7V
 MDz5ZDKLBPPGt5oJtYaK/Dc4xtj8pZ++2EVtCn2vF82i3X3ESpXSnlHUe6I0s5Mz9tCHHO2KsNp
 oSX3sny9nmB/d7bZaZx4iLscD+O8MXhNbAuaqCkPdc+6bK/uthLm2XTz2DOnzaQn/u+zf9H93dI
 M3k6Br/PubezxOKbLtnYX4QUpiw25dlKboLqVO3ojb0kFB+AUr/6ur966ScX8IsMPpPT3jCX6kb
 ILd4lP2+zIweLTJjLWiT4uxGfQNrNvmBtaUgfiNPjdUXdqoqvJz5VxFhiSvkOaSV1AsDj2w1cc1
 Gq7h23v++eQV+9SE7ZTXSOe3iH9C3U4gV7z2wkFGfuECLnsQ9GxgcfpAQEQvEBUN92YdGEoWVCQ
 awn78eVYoKTJdT8ThzpaBxa0ARMWDRMqTr1EPXXHVBd/UhqjFsGLv9JU7A694eHUkyIlbZAqZOr
 HWUYDENVLFEwv8X9HR6J+OMcUKHF7N01C0uQFj8/liQqZzMufQzuHLP/QZc+eY6qFqYJBzQWfsW
 BjDgOI8b/3fnhgac50r8yZqWOMV9eg0+3Dtfc5+cZXiJOtBhAlgwREPcB4t5xNDAwjAgsLwjEXa
 TN2Helt9pw1NIdKOXxd7vM21KWdSLbGI2LNRlfWvow0Mb/B/LsvTSSDcphOzzTDU5uJ5/mZyzgl
 +In2RPN1HNq1BMyOD22wMIqUEYB65+c3gHxdXkmVS43APdEqAacOEJHJVhVQ==
X-Received: by 2002:a05:600c:8b17:b0:4bd:7fd6:e23d with SMTP id
 5b1f17b1804b1-4bdcf88fadamr553108045e9.4.1798862295024; 
 Fri, 01 Jan 2027 19:58:15 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb4d445bdsm1068487875e9.4.2027.01.01.19.58.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 19:58:14 -0800 (PST)
X-Google-Original-From: "Hansaem Wi (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sat, 2 Jan 2027 03:58:14 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: abandon
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: If7c43f55a8eafceacbad79e7b073b30624a46afe
X-Gerrit-Change-Number: 2523
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2523?usp=email>
X-Gerrit-Commit: 276fc029f96ad317c2330c6c331249afbc154477
In-Reply-To: <gerrit.1798810322000.If7c43f55a8eafceacbad79e7b073b30624a46afe@gerrit.openvpn.net>
References: <gerrit.1798810322000.If7c43f55a8eafceacbad79e7b073b30624a46afe@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4ODEwMzIyMDAwLklmN2M0M2Y1NWE4ZWFmY2VhY2JhZDc5ZTdiMDczYjMwNjI0YTQ2YWZlQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <db732e7cc56fbb88e25e8bb08d4a17884c11d749-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xjqG5-00000000347-2xGq
Subject: [Openvpn-devel] [M] Change in openvpn[master]: buffer: keep
 gc_malloc() and gc_realloc() within ALLOC_SIZE_MAX
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Hansaem Wi \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: hansaemw@gmail.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, gert@greenie.muc.de
Cc: "Hansaem Wi \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============2350166626226481311=="
X-Spam-Status: No, score=-3.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2350166626226481311==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="A4OepVcLjhU="; charset=UTF-8

--A4OepVcLjhU=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hansaem Wi has abandoned this change=2E ( https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/2523?usp=3Demail )

Change subject: buffer: keep gc_malloc() and =
gc_realloc() within ALLOC_SIZE_MAX
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E


Abandoned

Abandoning per review; thanks for the ex=
planation=2E
-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/=
2523?usp=3Demail
To unsubscribe, or for help writing mail filters, visit ht=
tps://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: aban=
don
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: If7c43f=
55a8eafceacbad79e7b073b30624a46afe
Gerrit-Change-Number: 2523
Gerrit-PatchS=
et: 1
Gerrit-Owner: Hansaem Wi <hansaemw@gmail=2Ecom>
Gerrit-Reviewer: Arne=
 Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering <gert@g=
reenie=2Emuc=2Ede>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourcefo=
rge=2Enet>

--A4OepVcLjhU=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Hansaem Wi <stron=
g>abandoned</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/2523?usp=3Demail">View Change</a></p><div style=3D"whi=
te-space:pre-wrap">Abandoned

Abandoning per review; thanks for the explana=
tion=2E</div><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/2523?usp=3Demail">change 2523</a>=2E To unsubscribe, or for help =
writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/setti=
ngs?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schem=
a=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http:/=
/schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eo=
penvpn=2Enet/c/openvpn/+/2523?usp=3Demail"/><meta itemprop=3D"name" content=
=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Message=
Type: abandon </div>
<div style=3D"display:none"> Gerrit-Project: openvpn <=
/div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=
=3D"display:none"> Gerrit-Change-Id: If7c43f55a8eafceacbad79e7b073b30624a46=
afe </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2523 </div>
<=
div style=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display=
:none"> Gerrit-Owner: Hansaem Wi &lt;hansaemw@gmail=2Ecom&gt; </div>
<div s=
tyle=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc25=
49=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Gert Doer=
ing &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Ger=
rit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div=
>

</body></html>
--A4OepVcLjhU=--


--===============2350166626226481311==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2350166626226481311==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2350166626226481311==--

