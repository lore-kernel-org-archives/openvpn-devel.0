Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3DDE606A686
	for <openvpn-devel@archiver.kernel.org>; Tue,  8 Dec 2026 08:36:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=YVXaK6oV;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=S+EMobgV;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Fy6o/h7i;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=MJKeRm25
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1Rs/7y0SRHWJrekqaNa1Zq4h1eiCZ7fmNuIERmpSqtc=; b=YVXaK6oVNE9JLKKG+e4BWseBWc
	AHPzyJtzD31zNQgyj3tVqdhg20Ey6A7mE26YMbVIXuAihzz11SJpZ+m1LItPDxDgmLfmvabCHTOtF
	ir7M3paOdw4h6Xu1jaYxieNsOkesj9QpKENg79k2Rs001M+NvDAqD1qS3w3fWqNQHkRg=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xaqgY-000000002Pv-0TGH;
	Tue, 08 Dec 2026 08:36:30 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xaqgR-000000002Pk-1Wvu
 for openvpn-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 08:36:23 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=rXJ31HUF8js/A9O4p7h4K1y8Qoeoj2AagcLVsFMoMuE=; b=S+EMobgV+aSNXIcD05mfEJxSYD
 I0WtD1aRHvQDjATX0yILAv08Ethv2cXgUE7H/MmFo6aTSoqW4vUdr2VN/F2G5YsQGKLJHL+LyjIvx
 fIwvCpz5joRDvMEwMLgSUNp36+s1dXE4DzvD/n/zuYtBk7MzBWqC3Z3EM5UVxcsH00Xo=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=rXJ31HUF8js/A9O4p7h4K1y8Qoeoj2AagcLVsFMoMuE=; b=Fy6o/h7io7uU5Xm37w+9sOCU7t
 M+eP9iV6kmXavtXo9aTq2comVhxtMc+/ygyqkwmxm5TLoOuaTat4hLxo86+jh6q2nG6cfWPe16z5H
 IARE5GfU/pPmQHVOzIwxfcS4Ox76qWB0ZRGjYp6CwURZvlyUqLDAW67GppboX9H9doOQ=;
Received: from mail-wm1-f52.google.com ([209.85.128.52])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xaqgP-000000003aJ-2TrS for openvpn-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 08:36:23 +0000
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bb6057b333so2392165e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 08 Dec 2026 00:36:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796718975; x=1797323775; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=rXJ31HUF8js/A9O4p7h4K1y8Qoeoj2AagcLVsFMoMuE=;
 b=MJKeRm25pM4u1fSNqiW9swttTMdaeoYCNwnQxKM61O2P/cmgKs5s3Z4rV5Dum2nKWN
 AjNOQbb0rDwSWpfyEu9Kn46Zu8JoeR05BsgZpBIe02D66z8lbX7dHcKba0fnL2bZdMWM
 lrQTp4vkaZCiQdZYx1hIsn090t3VSp/5QL7c0BT0WMKk8HscfN4IqilJaKKli2yJE/2I
 ZObefAw0DhAxepFfkvl0W8YXXrlBlCFUtd2VRhX7ffhvFA3yRzAeK6SFMrwgmjMnqlqr
 JgyoTbnyqr1DmqlcG150xzSoA1i2ROjeXwaFU6kD1y7HQIv4rY3oh4z4YM4mURHkTvm/
 uxsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796718975; x=1797323775;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=rXJ31HUF8js/A9O4p7h4K1y8Qoeoj2AagcLVsFMoMuE=;
 b=XV5ZS45RZAOnZ0/+e0GxE5ysIR7yo4pXQM/UQX6VULSU6jWyFZ31GZnVDL4xSK/Je4
 SPWiTccdPkSDrr47/EgrARe8MT0ZTtz03myimcTJYwr7zDLd2NQwNF0kSkAtpBzPU/bL
 ZZZlQU8KxkjY1itzUj48omPEALFmIuOWIKk49MFJHJ5U8Dof/yCaPR+RtPB25hFWlIRb
 Wlkg8TTW836YgYa2fuPY9oDgXV4codWl4ACMKsE1T+coES54Ug/vjMas5EIquB/motxC
 cg/ySEUYPwVOOLmT1aNiVJywgCppE1uqELJs67XmiVLrfVq9AvP681sSrl/aT7KrdT3i
 vZsw==
X-Forwarded-Encrypted: i=1;
 AL+hErH8A3zt7g2V9MGwGr4LvxNm2VRqYFWwbgPUuGBjJbPzc2fAqljLqZmuAnJJBXTveVGOD1ceVoKaUmPG/eJt@lists.sourceforge.net
X-Gm-Message-State: APuU4Z/gE2AqSo1gRj6AXW0559HAX0Skgj/gx5V43LY6bYiiVTbZMozG
 Q13OKgeLqljFsf383u6mwqUD3sxhxHG6TitukXE/b45m4hlEvhhnBu3qjmPD76ZhnnrYzTeu3VS
 hEhqb2gefHmtjjis3fp6/na0saaHc42I/MKTQ1eQJ7fJlx94uKWolco8ePipM5Z+L3FkRXr1OBM
 W63wop8Q==
X-Gm-Gg: AZFdTZcwh0IA9x+deTOzbGseAteYRVhMwR/IzzMMvh+Ft7eSz+h3EHg58IeJb95XdUW
 cjGH+lKz+kkvGfHpBxEXVlJavr1WahSqH/hxf7TaZInBlnkIKRnsxWL4R/hZ7WtyXaoGUXjgLVQ
 w+UWasfbruN+a+0DBeAoaizwuzV0AVmGLtXVFBB0RPAF45BrIpo9SHNitIcsVfyWbRmxlRAg50V
 mgEbPcAqLBSHcg/Ir812c5tm1ydvrfj2akH6PU3kKbJ8EMUmJW1VFt3W+TWmmwwTWEvfXSs1+OX
 LsyXnSDKnMCSoLUVr6ry1ErKb+PnfmgetsaVMjLU2zW6WD+YWw7H0k4BT74xonVR0hCYeqm12vt
 TbkZnKtPo5W6PbGoMuP0F1p76pFP4hXPszkutO41EZ+RCf7ancTz+5jNguPtGWM/GiU3KLJXw2A
 duI++BNRnlyIrgvINRkhf6zom+RadSM7LDfKWRbkM0QoaeK2VKIZwm04hp72zTZtA8MuD9Ebr/L
 FKVDsZbW5M+68UO26S8tCQsEVQiTsNZjN/U0HtReTBgSJWqz86B7Z1M7OTw3DLDw2mwfOMF/bpe
 HYIkPnJfWSNnlxfPpXnUc/WSEovOCFhWHej55s8NeVjD19OlsmeogJ+9sQL5nEK2TpVw0J+UGVe
 sK+l3vymN4ki8P4zjuFoBesaNUyCU8an78gcCS4xO8m1mSFtjNgmaa4ZVs2ft3audTBg/RMHDAS
 Eb2ldw5PlrMd6TDg==
X-Received: by 2002:a05:600c:8719:b0:4a1:88de:9e8b with SMTP id
 5b1f17b1804b1-4bbeb877160mr266163005e9.5.1796718974791; 
 Tue, 08 Dec 2026 00:36:14 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc07e63626sm40818055e9.3.2026.12.08.00.36.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 00:36:14 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 8 Dec 2026 08:36:12 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Ia99aacf7ad7b6863b2f2a7297d0229faae529d9f
X-Gerrit-Change-Number: 2174
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2174?usp=email>
X-Gerrit-Commit: d03d45e235cc417983829e81c8a5d3ef98ff380d
X-Gerrit-Comment-Date: Tue, 8 Dec 2026 08:36:12 +0000
In-Reply-To: <gerrit.1794388129000.Ia99aacf7ad7b6863b2f2a7297d0229faae529d9f@gerrit.openvpn.net>
References: <gerrit.1794388129000.Ia99aacf7ad7b6863b2f2a7297d0229faae529d9f@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk0Mzg4MTI5MDAwLklhOTlhYWNmN2FkN2I2ODYzYjJmMmE3Mjk3ZDAyMjlmYWFlNTI5ZDlmQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <2d7ec20f41ab98e816f8548a0a7b4c23403013ba-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 2.0 (++)
X-Headers-End: 1xaqgP-000000003aJ-2TrS
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: openvpnserv: don't
 leave stale domains in unused NRPT exclude slot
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
 openvpn-devel@lists.sourceforge.net, antonio@mandelbit.com
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============3911323830308780758=="
X-Spam-Status: No, score=-1.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3911323830308780758==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="1zn6yKdXSiI="; charset=UTF-8

--1zn6yKdXSiI=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Antonio Quartulli, Arne Schwabe=2E

R=
=C4=83zvan Cojocaru has posted comments on this change by Antonio Quartulli=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2174?usp=3Demail )

Change=
 subject: openvpnserv: don't leave stale domains in unused NRPT exclude slo=
t
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set=
 1: Code-Review+2


-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2174?usp=3Demail
To unsubscribe, or for help writing mail filters, v=
isit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageTyp=
e: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: =
Ia99aacf7ad7b6863b2f2a7297d0229faae529d9f
Gerrit-Change-Number: 2174
Gerrit=
-PatchSet: 1
Gerrit-Owner: Antonio Quartulli <antonio@mandelbit=2Ecom>
Gerr=
it-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=
=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openv=
pn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Antonio Quartulli <an=
tonio@mandelbit=2Ecom>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=
=2Eorg>
Gerrit-Comment-Date: Tue, 08 Dec 2026 08:36:12 +0000
Gerrit-HasComm=
ents: No
Gerrit-Has-Labels: Yes

--1zn6yKdXSiI=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Antonio Quartulli, Arne Schwabe=2E </p>
<p>R=C4=83zva=
n Cojocaru has posted comments on this change by Antonio Quartulli=2E</p><p=
>Patch set 1:<span style=3D"border-radius: 3px; display: inline-block; marg=
in: 0 2px; padding: 4px;background-color: #d4ffd4;">Code-Review +2</span></=
p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2174?usp=3Demail=
">View Change</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p>To=
 view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2174?usp=
=3Demail">change 2174</a>=2E To unsubscribe, or for help writing mail filte=
rs, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">s=
ettings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessa=
ge"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/View=
Action"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2174?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/>=
</div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment </di=
v>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=
=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"=
> Gerrit-Change-Id: Ia99aacf7ad7b6863b2f2a7297d0229faae529d9f </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Number: 2174 </div>
<div style=3D"disp=
lay:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Ow=
ner: Antonio Quartulli &lt;antonio@mandelbit=2Ecom&gt; </div>
<div style=3D=
"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eor=
g&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojo=
caru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerr=
it-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>=

<div style=3D"display:none"> Gerrit-Attention: Antonio Quartulli &lt;anton=
io@mandelbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Attention=
: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-Comment-Date: Tue, 08 Dec 2026 08:36:12 +0000 </div>
<div=
 style=3D"display:none"> Gerrit-HasComments: No </div>
<div style=3D"displa=
y:none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--1zn6yKdXSiI=--


--===============3911323830308780758==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3911323830308780758==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3911323830308780758==--

