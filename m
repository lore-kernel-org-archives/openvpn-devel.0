Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FD03606A31A
	for <openvpn-devel@archiver.kernel.org>; Wed,  2 Dec 2026 14:36:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=AEqAaVwE;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=ZkCcnFuy;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=baSKKsdj;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=bf0VvaPN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/kX0mbo5FV3shEao8C5YilVsHOaB9H9Aou1OQoL/8d0=; b=AEqAaVwEnZSIoJQlOLvFByEhSx
	vRxJzBLnulivLleI/67u6TGe+c7jz2L4kbJmrDksTa+OEv9xMPcGH7a+wyKDt/0hDtqjI0ZBz8Dcd
	yQexHOF0IiRrmQTrMoTDry/oX9XMj81bJEWT6agdMcSjf9OqgatgX0GTYRhOmbxX9DRc=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYlRD-00000000165-2GZ9;
	Wed, 02 Dec 2026 14:36:03 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xYlRB-0000000015z-4A9T
 for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 14:36:02 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=yQqwbuTwHzKjc+MRTm5lEAy+okDgDxOR+XhddWR3Ig4=; b=ZkCcnFuyLRF8mJJaU8yjbB8sty
 0x/JBR3raqL6NZW5GFvwMaJOrifJc1N+9DBlTZpq88sZfpRNp/bbmmvoyHYdUAdupTMgbthOyCIPN
 /g2YkQLWm3q+MIUUSazDV1f597EHUpR7aRk86QMRr9U0LJJlP3s2nysct2IfzYA/RQfc=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=yQqwbuTwHzKjc+MRTm5lEAy+okDgDxOR+XhddWR3Ig4=; b=baSKKsdjWNKORgybN+h/rtg5N2
 jdiFrtjlccq5/b9GxOxww4SA1jXZi88UnafL5bdulv83kpQJzDRhQkIwQRDnAtyoJ0E8XczCzCZYA
 xu4ByvI+p7f1olp8oY1wcp41FC+ijLB49asDONl/7rF9k2MRdFl/FdRxe2WeVH4ZUgUE=;
Received: from mail-wr1-f52.google.com ([209.85.221.52])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYlR8-000000002H6-3HJz for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 14:36:01 +0000
Received: by mail-wr1-f52.google.com with SMTP id
 ffacd0b85a97d-490c3ae81d3so8388231f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 02 Dec 2026 06:35:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796222152; x=1796826952; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=yQqwbuTwHzKjc+MRTm5lEAy+okDgDxOR+XhddWR3Ig4=;
 b=bf0VvaPN4ZxIZRSK/mJHeRw2lHa6CY6sD8HCyaF4LccbRqM/TbQzFvLuTE12oPW3S6
 Dte56X2TGniTcZvyEJ0ChGbroHubB1EcNjgg/nx6HwzRI9QJRVeCqTv7xNiAtlMocQac
 nc0X2VX15uS8hujWA6mP/+c1tVRHZpFxSyDilJVEoUer288WsACku+vj1cxT0jangguU
 UHeTBwjGs00thttsgixVYTrYCbqh4v7vQIuIU3vMTVrteSKaaRq/goBx/6jFe27L7P1Y
 b1CuUS1LrsmFHW51PLYxWD3/Xclxej8nqCaCLhCU+WXLjqjOsqxkcDMwlys3oaqTmYQS
 F2sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796222152; x=1796826952;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=yQqwbuTwHzKjc+MRTm5lEAy+okDgDxOR+XhddWR3Ig4=;
 b=2FULEFygihlx6jJxdeSd87PR2an/fkeSdJo5reJ+Wz7zUkl4iRRWRCLdCPP+Iw0Lrc
 KI92djRI/HeXq+iYpPVPGvsZg7dUCh8W5JyXc4YWRHfy0LxTUYFN8LDrwRAC2bSgEL04
 66ybPs21aZk8wtaTQG7bfeFXclVlLSHCYtTO8rOPPMATkLpVRi1GgbRz8INM+auj6vkH
 XfePEN0wvm0ZSAsdJqys1jEPIJqncivdzBrahFGR4AcmVhi3gTOEkIW8Gf2DkuGeJ6R+
 8eiW9QswY5Zrez7YL2awBO8F0JxuzLFfOk9sYIGNvk+A6+QdBGiV9e/YWoI+V7sp8Yby
 x8xg==
X-Forwarded-Encrypted: i=1;
 AL+hErG29TTCLEExSMDXXFS9UE8kWo0tEwGR+MzFsQT9PSRV7V8uWwpfssEEZ8jASJA8QUe/B49KhXSkg6lpfFkx@lists.sourceforge.net
X-Gm-Message-State: APuU4Z/zWmafvR1bHAw4TdZ+ccOqYOkzdZi9TM1D6D6J6sS51W2Bl4aS
 ZRkUYwDBrSzvzo9BaAl7vhphyU4quyGzD7+349X43WZyn1jacr+I3DReK/L8i1isEaZ95PPWZG8
 rSytLJahI8dOZvz695a8+F7RnAa3Gm+PbTexU+CFnOj7YXPDIJSA9z+YCuLxEED2FfkQi835Ek3
 90njLdMA==
X-Gm-Gg: AZFdTZdkyfK9tY1uz2/T2QBaWwh9O2GMn8mYnKFvs83JtDdRw9RpFXKyuyQwKT4QqQF
 oArcxvvDz6b4QPmpPhKbWywBZzleOYzZtFEJze7+RJ8TnEQPl3oZDI94Gibu+ATs2HvUKV2wcIH
 GhgeLoy7yyAC7MGHWFdb86JS2z6mN0OR4JgqNfKVENJcPjwKSJLYEScwr03oxqHIHBdGH81EK4c
 cR7IpqELa/9I7uOwaAPeq1G3ytJMXb9yWEg5l2sLVL7pdqJPgs6H0tBUsKZpPsRwvWn/x4CVGSi
 EjdUbzV3YXc8wTV+LCJ1rFeNbKxthDknxW1XBy0B+5dwQ3IZV6Co779Ms/HCA4AtrlobD80909O
 fHEFpfWYyAjUWMwUGKqRBbRP/vBm7vx1JHD/y34w5XuMrrFtLUaC3E/LejijdV/t89uhHoKPDAa
 ExRgQdYzM9vkKDer5lvr52T0Rf4oqP83qB57KLl2eCoH73cV+hvinLZFy42a5EkZvhMRyCnziQX
 eRhKbuQz0bm8MPUjaX3FFDjbaqQyuaRSLC0zjJmogGzxWl+I0xVzuAmYh4LHRaSDWfi4xZn5bKB
 bVpZW4SVhmwo5N/DZe4gWFm5h6P6bW5YvMmE0uj9iZV/Kn1s28ZccEOj64E4oalCiXVcNcdnJ6U
 AzfmvlM6NMblUX5KCbDz3kHTOH8ufSbNUgMQphNKDoXulickyphwWILWtGllsOC1KleiMCfgde7
 fQ9iRBYJ16/MMaperrK9pWrGM0pRblr61/dT0=
X-Received: by 2002:a05:6000:454f:b0:4a7:518f:bebc with SMTP id
 ffacd0b85a97d-4abb225e981mr55193924f8f.25.1796222152014; 
 Wed, 02 Dec 2026 06:35:52 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf61e8sm80358041f8f.11.2026.12.02.06.35.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 06:35:51 -0800 (PST)
X-Google-Original-From: "Ralf Lici (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 2 Dec 2026 14:35:48 +0000
To: Lev Stipakov <lstipakov@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 28
X-Gerrit-Change-Id: Iafa9efc1c156974ad9f5752e9de810a8c2f68c30
X-Gerrit-Change-Number: 1742
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1742?usp=email>
X-Gerrit-Commit: 3023cab8d4925deb56179c1f23ec1c8361cfcae4
X-Gerrit-Comment-Date: Wed, 2 Dec 2026 14:35:48 +0000
In-Reply-To: <gerrit.1782719911000.Iafa9efc1c156974ad9f5752e9de810a8c2f68c30@gerrit.openvpn.net>
References: <gerrit.1782719911000.Iafa9efc1c156974ad9f5752e9de810a8c2f68c30@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyNzE5OTExMDAwLklhZmE5ZWZjMWMxNTY5NzRhZDlmNTc1MmU5ZGU4MTBhOGMyZjY4YzMwQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <46b6ce0a7876d4df1b17c0f242d383ace1faf843-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xYlR8-000000002H6-3HJz
Subject: [Openvpn-devel] [L] Change in openvpn[master]: probe: Add probe
 request lookup and the probe-reply decision
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Ralf Lici \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: ralf@mandelbit.com, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com,
 lstipakov@gmail.com
Cc: "Ralf Lici \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============2694490266100272649=="
X-Spam-Status: No, score=-2.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2694490266100272649==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="rWzNsrjuw8Y="; charset=UTF-8

--rWzNsrjuw8Y=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Frank Lichtenheld, Lev Stipakov=2E

R=
alf Lici has posted comments on this change by Lev Stipakov=2E ( https://ge=
rrit=2Eopenvpn=2Enet/c/openvpn/+/1742?usp=3Demail )

Change subject: probe:=
 Add probe request lookup and the probe-reply decision
=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 28: Code-Review+1


=
-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1742?usp=3Dem=
ail
To unsubscribe, or for help writing mail filters, visit https://gerrit=
=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-P=
roject: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Iafa9efc1c156974ad9=
f5752e9de810a8c2f68c30
Gerrit-Change-Number: 1742
Gerrit-PatchSet: 28
Gerri=
t-Owner: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe=
 <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <frank@lic=
htenheld=2Ecom>
Gerrit-Reviewer: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-Re=
viewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-dev=
el <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Lev Stipakov=
 <lstipakov@gmail=2Ecom>
Gerrit-Attention: Frank Lichtenheld <frank@lichten=
held=2Ecom>
Gerrit-Comment-Date: Wed, 02 Dec 2026 14:35:48 +0000
Gerrit-Has=
Comments: No
Gerrit-Has-Labels: Yes

--rWzNsrjuw8Y=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Frank Lichtenheld, Lev Stipakov=2E </p>
<p>Ralf Lici =
has posted comments on this change by Lev Stipakov=2E</p><p>Patch set 28:<s=
pan style=3D"border-radius: 3px; display: inline-block; margin: 0 2px; padd=
ing: 4px;background-color: #d4ffd4;">Code-Review +1</span></p><p><a href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1742?usp=3Demail">View Change</=
a></p><ul style=3D"list-style: none; padding: 0;"></ul><p>To view, visit <a=
 href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1742?usp=3Demail">chang=
e 1742</a>=2E To unsubscribe, or for help writing mail filters, visit <a hr=
ef=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E<=
/p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemsc=
ope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link i=
temprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1742?usp=
=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<=
div style=3D"display:none"> Gerrit-MessageType: comment </div>
<div style=
=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:non=
e"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change=
-Id: Iafa9efc1c156974ad9f5752e9de810a8c2f68c30 </div>
<div style=3D"display=
:none"> Gerrit-Change-Number: 1742 </div>
<div style=3D"display:none"> Gerr=
it-PatchSet: 28 </div>
<div style=3D"display:none"> Gerrit-Owner: Lev Stipa=
kov &lt;lstipakov@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerri=
t-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div sty=
le=3D"display:none"> Gerrit-Reviewer: Frank Lichtenheld &lt;frank@lichtenhe=
ld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Ralf Lici=
 &lt;ralf@mandelbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Re=
viewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div styl=
e=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esour=
ceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Lev=
 Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div>
<div style=3D"display:none">=
 Gerrit-Attention: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>=

<div style=3D"display:none"> Gerrit-Comment-Date: Wed, 02 Dec 2026 14:35:4=
8 +0000 </div>
<div style=3D"display:none"> Gerrit-HasComments: No </div>
<=
div style=3D"display:none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--rWzNsrjuw8Y=--


--===============2694490266100272649==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2694490266100272649==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2694490266100272649==--

