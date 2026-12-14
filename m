Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A099606A31D
	for <openvpn-devel@archiver.kernel.org>; Mon, 14 Dec 2026 10:09:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ao07p2Bf;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=QG62IDgl;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=NkOlcvik;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=aLCBNfRk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=00AYftir26KkF7X1VR4kG3sN39lJKD6KV7Ik9QBHK+0=; b=ao07p2BfnaWTB5PL9gIGPq9k7x
	RxxoByYp8Gyy5jYxxcS16v+atzZjV8RwCACXreAlI1VBnAPa544Aa7tsiGxlCUwqN0ouj4ZLtIrsI
	g9y1DAkRuGU53/Ri2nOu1M9ISRnN6n+pUbUjsme15DexW7i8PjoE3+eUDkEsSCb1dTmo=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xd2zj-000000008OW-1NBe;
	Mon, 14 Dec 2026 10:09:23 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xd2zh-000000008OO-3HtX
 for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 10:09:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=kDLX8FH/PG1CE0WyhXlhZbr0Gtmn942JYfi3m9Uh/0s=; b=QG62IDglTn9MKvPIXOpMczwn+/
 p3wfdBxb6dQVIWhxPJ8+7q3NtSxTz9XoD2pKkfZoimL7I6iugMC0ALvoJFoCinqY7Dd8fLSc6b2zU
 v67KE9S2dp6eSe1qjMhnCl4FtU0jOkOkBnGtju3JaKtoHJXn0TlYi6uB3rgD2cJSUFcc=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=kDLX8FH/PG1CE0WyhXlhZbr0Gtmn942JYfi3m9Uh/0s=; b=NkOlcvikmYLbWknGsTueWnAmRS
 AjWUD1LI6MyQhkICraj5asTqdqkpDTUiwuI1ZWateY4VbmvRvX95y9sJWjh+TpoaN4kNXkXdW/XJd
 CdTyUuwFRy6FjNn8cKLoX3VQi5hF4z3ClWizP0UyJJ0tF8htLeP/q6rZG3D2To3rya4E=;
Received: from mail-ed1-f52.google.com ([209.85.208.52])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xd2ze-000000007XA-3o79 for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 10:09:21 +0000
Received: by mail-ed1-f52.google.com with SMTP id
 4fb4d7f45d1cf-6b87a1a2babso4552888a12.0
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 14 Dec 2026 02:09:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797242952; x=1797847752; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=kDLX8FH/PG1CE0WyhXlhZbr0Gtmn942JYfi3m9Uh/0s=;
 b=aLCBNfRkBDj8pfbJz3leGLgY4em9zQh0UYxusGTS/AQEOx0cEp5S5Dy3SKPUbR44cS
 D6d/zL8wgsNtFKLtBMGzk8c43kFGyPZuMeceYqiH+m4ireU2SrmCOok1GAx1YeKJqf6D
 9pQA5r0V8L61ZC5S3AlB2BAu8MIO0BuxmhAd5TliM6WPBkidqkxRy+WaofiOgoyriMVz
 v4WzTdCykbCMV/e+QPOoNValjxoG0xUpDTSBzQdghc0gddaxGcsO7m70HDVtn6g41VjD
 /bwmcVxk5sSKfdCiRqye9zJz2r2GAZNEwS7WqLeNXQM7/H9lHNI2xIsSWuD7WPwQrmX/
 gooA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797242952; x=1797847752;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=kDLX8FH/PG1CE0WyhXlhZbr0Gtmn942JYfi3m9Uh/0s=;
 b=wzo7ByVwx9mK2mgEpjRTQ3cZmo4R2BfPPtarqtIAOQhtIv/GrBjSibfg4TxVZ9TNi2
 vqcSYwCwSR5wTmd4FQSQCoL0tOH7nDoOOEzl40izb0UrlaFI9mYx3/kPyQ0jFRGIFaPL
 mysnomYTtj7ExJ6+DUDyUVypqk5ZIC2rwpc+b5YTKL3v2Bi91QmhiFl9QuiNGOC3BFgD
 nhZkXbaiXtqz7oOah8QSADC1J2NnM6TzXuoMRj2A4SbfVmNi8Cs311EU69OH7yjvYlpf
 HoifV+ExsDmtYLTy9z3qPIwPkeGjp5ZATEJUCWz0lEwOrWqjyosH3ROO95u8tY+npLa0
 9W7g==
X-Forwarded-Encrypted: i=1;
 AL+hErF3Owb4TyY0s6Ht1SfEurK+CekiQS0BPIQvfm6MDDqWqX1K8XJHs9nJ+7kRrHGl6c+GJLmEV/D2tDl92pK9@lists.sourceforge.net
X-Gm-Message-State: AB4q+uG9LyTJpqPraiFM5mZzHA7buOynnTG/hqaF0cHJM/t4PB2Im/gz
 AlhgbSc5ylurySmDV2SmEepseZAsYphBq0Ez+lKyz3rTfT/oZ+8dpHMz3l/tjGdQG1LClM9YInR
 +Am1RS8FWuCiXxCxs5NY5DLk29palg6xPtjE8P8tNL138uhJb+Wv5mmrd/hDDmTfKmsZyOX01YJ
 fJ1irX/Q==
X-Gm-Gg: AZFdTZfyaeAOTukmIA6aeeBjVFyAiCQN8TNXob5qrDRgxLPUnjo0srGGPeTIFVTbV5N
 YaW+/JxBZWITnsSVtWF0hL270to00gtqJkBwd+liGVeXabH3kv9TRcJIAkRKaaWOMGWRN4lAwtj
 rOt2f1flAYPazO/qKoHc0m/7UhPkavB4W/EhH9s9jrMvUhLP2MiPhG/FVAE/acQ0WNcmzeD5LcV
 FJaM3PxQgCENPJ1gGdYSJ3fC0OBcwSehKYeQKpKjtMkJw8zNapm4b0PlyqC64g+d/vmHC/4SQE1
 uPjoDoHA5j4O5/daJ7giYttOQfJB10KjiNcyvFp0eK3WpKwFTIjLDgWO+CPaGeGPjjgIiRrl41W
 IGXAedEVP/QitBCbel4tH+C56KjenpjSRpGLzs6juaIjeyoj9yLo/gaSikSXi5E6Tcx5DvI/CFj
 EL31YfL5+9jr1SWDdwYdoSIV3dgMJ6XfADuN/MszTqoFvYa4LJmL24rQCq7xzjvP3bX9FJ2VvcZ
 PIBcSgRRZwX23UvVoJ2gDT/cZaV+dW9t8V4ZBwzc1Uu+R/8zc0pcdfTkw3IE9W9/Y89NrdvyaSF
 6z48ZI7Yipy+N3S62gjZBCN3weJnSBZ+XWQ4m+pCfXNMP1jzu/92RKGiGG6MGjtmlKfF852ILmm
 AZt1WSRcKDbDVdFCxB4xwlxkWqF+GCHBPjffmvZiuZpKC0t11OZan/sq/iQh5v7TcET/r3AReAG
 nrS/zKJIMLdPb3oBwDvkFXZC4N7VDaGDdTSO59I+SQnxV5xrTEX0nnCdjR/QI=
X-Received: by 2002:a17:906:c102:b0:c55:45b4:e7b1 with SMTP id
 a640c23a62f3a-c55e936c1c0mr401664666b.1.1797242951892; 
 Mon, 14 Dec 2026 02:09:11 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64d261738sm9402212f8f.52.2026.12.14.02.09.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 02:09:11 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 14 Dec 2026 10:09:10 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: If07a7b12da44aadd377cf134579098bd5933e7d9
X-Gerrit-Change-Number: 2413
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2413?usp=email>
X-Gerrit-Commit: ddbcf7ab6d4f69726c753d1d938cb10db302df30
X-Gerrit-Comment-Date: Mon, 14 Dec 2026 10:09:10 +0000
In-Reply-To: <gerrit.1796646740000.If07a7b12da44aadd377cf134579098bd5933e7d9@gerrit.openvpn.net>
References: <gerrit.1796646740000.If07a7b12da44aadd377cf134579098bd5933e7d9@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2NjQ2NzQwMDAwLklmMDdhN2IxMmRhNDRhYWRkMzc3Y2YxMzQ1NzkwOThiZDU5MzNlN2Q5QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <2492ab939803c22b7a61a452335640ff4b618b8d-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xd2ze-000000007XA-3o79
Subject: [Openvpn-devel] [S] Change in openvpn[master]: status: don't stop
 writing after a line that is too long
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
 openvpn-devel@lists.sourceforge.net
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============4383167669343877561=="
X-Spam-Status: No, score=-4.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4383167669343877561==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="mkmIpxo6jF0="; charset=UTF-8

--mkmIpxo6jF0=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E=


Gert Doering has posted comments on this change by R=C4=83zvan Cojocaru=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2413?usp=3Demail )

Change=
 subject: status: don't stop writing after a line that is too long
=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1: Code-=
Review+2


-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/24=
13?usp=3Demail
To unsubscribe, or for help writing mail filters, visit http=
s://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: commen=
t
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: If07a7b12=
da44aadd377cf134579098bd5933e7d9
Gerrit-Change-Number: 2413
Gerrit-PatchSet=
: 1
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Revie=
wer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doerin=
g <gert@greenie=2Emuc=2Ede>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=
=2Esourceforge=2Enet>
Gerrit-Attention: R=C4=83zvan Cojocaru <razvanc@mailb=
ox=2Eorg>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerri=
t-Comment-Date: Mon, 14 Dec 2026 10:09:10 +0000
Gerrit-HasComments: No
Gerr=
it-Has-Labels: Yes

--mkmIpxo6jF0=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E </p>
<p>Gert Do=
ering has posted comments on this change by R=C4=83zvan Cojocaru=2E</p><p>P=
atch set 1:<span style=3D"border-radius: 3px; display: inline-block; margin=
: 0 2px; padding: 4px;background-color: #d4ffd4;">Code-Review +2</span></p>=
<p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2413?usp=3Demail">=
View Change</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p>To v=
iew, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2413?usp=
=3Demail">change 2413</a>=2E To unsubscribe, or for help writing mail filte=
rs, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">s=
ettings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessa=
ge"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/View=
Action"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2413?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/>=
</div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment </di=
v>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=
=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"=
> Gerrit-Change-Id: If07a7b12da44aadd377cf134579098bd5933e7d9 </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Number: 2413 </div>
<div style=3D"disp=
lay:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Ow=
ner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Gert Doerin=
g &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerri=
t-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
=
<div style=3D"display:none"> Gerrit-Attention: R=C4=83zvan Cojocaru &lt;raz=
vanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attention=
: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-Comment-Date: Mon, 14 Dec 2026 10:09:10 +0000 </div>
<div=
 style=3D"display:none"> Gerrit-HasComments: No </div>
<div style=3D"displa=
y:none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--mkmIpxo6jF0=--


--===============4383167669343877561==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4383167669343877561==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4383167669343877561==--

