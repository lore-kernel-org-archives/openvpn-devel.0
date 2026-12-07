Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00A94606A33B
	for <openvpn-devel@archiver.kernel.org>; Mon,  7 Dec 2026 17:01:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=PbjYSzZg;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=R/DjZ6BO;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=QWhrcAb5;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=SzU8RcrZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=uMVgO1x7Pl9jYY9WHuUQmGy6oZ5cGD9/ydvOJdrso8c=; b=PbjYSzZgGjtgwh/bs61d0oya/I
	IAJCGYtBAvSH45UQYrLF/b1HvQL2yPboEHS8H4HjEwLjX7IptaHPg+S7zF6VCZYzfu19iCc+WjPCi
	4DwagezQpSiX7vWY/kmzGKlP6zAMpnoXfKbz6o88EkUk/hdlBzozxpunvYPmzcHSvLWs=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xac5j-0000000081z-3pZ2;
	Mon, 07 Dec 2026 17:01:31 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xac5T-000000007uE-14V8
 for openvpn-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 17:01:15 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=tXa9f5Q7L4Ynuyiq645qV+CxrK10CdTLPHn9jw73hbU=; b=R/DjZ6BO0BlvOSoE2ogj9awI1y
 B0EDf0Y2Ic9GWKdGAYoBmMDpj5D1AkS8U7uvOTKsrs7HXyfheg6AYW7upbCqPVIxE6b7o4GHjgp9F
 zFjobXAzKpaKOAVHCO+fRSQ/F3s7jBcnFbLNYxNVJ+hrWrW+OyKAz97Uqmqx5jp2x4Os=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=tXa9f5Q7L4Ynuyiq645qV+CxrK10CdTLPHn9jw73hbU=; b=QWhrcAb5JORJ3b6tz2ZS2HV1CR
 mtamVoNW5NKZpKseTtsn/j9OzPvqWjPiiJVtVinL/gx2jETIwRno9X7MIxVTmsiMCcX13eBhsT/mf
 aOmF/5HEJPn7zsmre5lohUvo7LaxpCV9xrNmT35gwuEABu2bDg2ErmJ8zzoc6iZrLDFw=;
Received: from mail-wm1-f42.google.com ([209.85.128.42])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xac5H-000000001db-0XPt for openvpn-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 17:01:06 +0000
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4bb85e07aadso41376475e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 07 Dec 2026 09:01:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796662856; x=1797267656; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=tXa9f5Q7L4Ynuyiq645qV+CxrK10CdTLPHn9jw73hbU=;
 b=SzU8RcrZ84jTvugrRvDpHuUwwYggb5EEJ2sstJ+Z1HGtJhV6A1uavIKNaqUe5j5I2i
 3T5eHq1H4lzfAAzy+yLRhj0o59nCLTS7tXDg05qHMCh5ftrtrDg3Bm+9Pj63BS/ZuyBF
 TMr25mIxE11i/fGZSMG+03qVNOVvEEMvLnkeZL9giPfVZyMgvpDqlxMkTXI/85HKF4jp
 BSGBaXzzRNLvqMtoE8CLdLYwe/jf2gT2z4oeRFpy2Pftn/03RNgrpvGeDxpDz1estgyy
 m9SLHj5eRvpruLK/ezTQpdAh5BwIKNTtG6DKn0aj5nddjrJKTxrcYxYiM+zP04T6gRgs
 8AwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796662856; x=1797267656;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=tXa9f5Q7L4Ynuyiq645qV+CxrK10CdTLPHn9jw73hbU=;
 b=a6JAq4LkKEpAwhuMlAxmHekIaxY2+RnyM8ZyHvY7zPxMno+YRlTOvpXZ4ZXQsx6ZDs
 kPE6N48RkFGKUqcPM8k22J554dfo9o2nl6G8Acg/wvc/Y2v2tDar6ntXxuYTD+Q7V1A8
 tl6JSfRou7NixRAFI8xDeKj93o90yG5e+dPv/8ALrYh+mlRP+7eJUUom8d33H9nx7beB
 hxIoKJVOtjfDESOEW8oTMDl1OBg54FZomMuS5vy+BBxfoRuwIv+Vw/0LQu96J4jnVwyQ
 LuGGSe+jSmTGpF24sbCnHu2oOFcpLKg9FkRKIXr4nY9LGCAte7Ln1Hj02G96YND9pODS
 JkiQ==
X-Forwarded-Encrypted: i=1;
 AL+hErG7sMGWbQwXaUhwNVe7KwTjouC3+pt5QvGEa7z8tBBdIoeMcp0+5J8tdfzt7IFY5T+cP4P5hPXQZcR/6VVt@lists.sourceforge.net
X-Gm-Message-State: APuU4Z/atRFBKp8Xp9/q3cg2/eUrGVbVLiuALTM/3i5u3GXrG45bp9qJ
 0qR83NhtVVVfXWWnr7/6n21Ex4BJASkJ4VLvX/L/FWqbdVhw+qQvlyFcDBziJZGelQcr1BDC2BJ
 QHJGNLqFkRsAK7MFIBV2Y/cXSVdsAePtnVFNi52HqRnhBZYRVtM9F22hrHJKBess3zgj0gDZSGf
 X31bi6Sw==
X-Gm-Gg: AZFdTZf/dGuTh8KopxgX2ynlK5WSRFHruntWDJZDfxpFmERJnf1aLGl/2O26tRdBjWj
 bfQUgLAH9QemWsHSyoYpQ80WQJLS10oKIXxEULOPoio9HnNdAMArtfQk0wMsMdND5Z/T6zaP6Jd
 Lslfg1h4WEGT4sttUdpYgRL6i9hcq4lzXns2X2UyXKpSJS9psS/nm1anRj6xd0SpiLAGBquid3Q
 2/ZULUf/kXO6AF4WXTbvrfjDfUP7YBeAT6BkJ+30//vGQPcCfGDBJ8Y8TxOrkOhMQALKz1Ni+7K
 NChCGdq/AsHWi+2JxmJ4+xG8OsFBd1iOlBhG6yfVsnBuzVCcQIHBFmAcl0AszzC31eeQE7Q8ZVl
 xUtccy3PVydWKEfdyXcRIuXh28kVqaTJWJlRSDM9SfSnfJm5e68d8OI0R5L2y9EveellGrC1dil
 +VgG/YhOBpyBCR8EU69w7a+IShOXpRsFljGTc4meYJspiOwWoXMx5GvdIx6rWCYm/e2lnWN6C08
 sya/ulocQ55l9rZqAcg8KgDbBzdCNGV6sifYq4cGMBkmqufFOgvm/jAcGmeRs37QMQcV/T3uk3f
 bpeiOm0hWPxb4uotmZv75IZrAoCryBEbmlVi92uio27T8O96JW7rvjnboJJEe32Zf2S1Xx1++nA
 Ql0Irp9pgbd/j+nHNErkW6VsLBgR3qjB+jtb/OZ2McZvNswusWSAfZ4vbgocxW8i/rB0cOansb6
 q5cJGtyGStXeVbGg==
X-Received: by 2002:a05:600c:8707:b0:4a2:1612:637a with SMTP id
 5b1f17b1804b1-4bbeb87a75fmr222258065e9.16.1796662855367; 
 Mon, 07 Dec 2026 09:00:55 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d172e41e06sm25230695f8f.24.2026.12.07.09.00.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 09:00:55 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 7 Dec 2026 17:00:53 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I494fb8f3c95d2654fc6237631e1b1258b20a0936
X-Gerrit-Change-Number: 2384
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2384?usp=email>
X-Gerrit-Commit: 64e7184235d94881195f89b6bdc918ffacfd00b6
X-Gerrit-Comment-Date: Mon, 7 Dec 2026 17:00:53 +0000
In-Reply-To: <gerrit.1796074236000.I494fb8f3c95d2654fc6237631e1b1258b20a0936@gerrit.openvpn.net>
References: <gerrit.1796074236000.I494fb8f3c95d2654fc6237631e1b1258b20a0936@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MDc0MjM2MDAwLkk0OTRmYjhmM2M5NWQyNjU0ZmM2MjM3NjMxZTFiMTI1OGIyMGEwOTM2QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <718a876190e91531e4dfb688f02a50d1485a91dc-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 2.0 (++)
X-Headers-End: 1xac5H-000000001db-0XPt
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: crypto.h: fix
 doxygen warnings for struct key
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
 openvpn-devel@lists.sourceforge.net, heiko@ist.eigentlich.net
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============1405831933002430814=="
X-Spam-Status: No, score=-1.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1405831933002430814==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="tAPVhLqWyoU="; charset=UTF-8

--tAPVhLqWyoU=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Heiko Hund=2E

R=C4=83z=
van Cojocaru has posted comments on this change by Heiko Hund=2E ( https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2384?usp=3Demail )

Change subject: cryp=
to=2Eh: fix doxygen warnings for struct key
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1: Code-Review+2


-- 
To view, =
visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2384?usp=3Demail
To unsubs=
cribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2En=
et/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: openvp=
n
Gerrit-Branch: master
Gerrit-Change-Id: I494fb8f3c95d2654fc6237631e1b1258=
b20a0936
Gerrit-Change-Number: 2384
Gerrit-PatchSet: 1
Gerrit-Owner: Heiko =
Hund <heiko@ist=2Eeigentlich=2Enet>
Gerrit-Reviewer: Arne Schwabe <arne-ope=
nvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=
=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
=
Gerrit-Attention: Heiko Hund <heiko@ist=2Eeigentlich=2Enet>
Gerrit-Attentio=
n: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Mon, 07 D=
ec 2026 17:00:53 +0000
Gerrit-HasComments: No
Gerrit-Has-Labels: Yes

--tAPVhLqWyoU=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Heiko Hund=2E </p>
<p>R=C4=83zvan Cojoc=
aru has posted comments on this change by Heiko Hund=2E</p><p>Patch set 1:<=
span style=3D"border-radius: 3px; display: inline-block; margin: 0 2px; pad=
ding: 4px;background-color: #d4ffd4;">Code-Review +2</span></p><p><a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2384?usp=3Demail">View Chang=
e</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p>To view, visit=
 <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2384?usp=3Demail">ch=
ange 2384</a>=2E To unsubscribe, or for help writing mail filters, visit <a=
 href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=
=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div it=
emscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><li=
nk itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2384=
?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div=
>

<div style=3D"display:none"> Gerrit-MessageType: comment </div>
<div sty=
le=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:n=
one"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Chan=
ge-Id: I494fb8f3c95d2654fc6237631e1b1258b20a0936 </div>
<div style=3D"displ=
ay:none"> Gerrit-Change-Number: 2384 </div>
<div style=3D"display:none"> Ge=
rrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: Heiko Hu=
nd &lt;heiko@ist=2Eeigentlich=2Enet&gt; </div>
<div style=3D"display:none">=
 Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<d=
iv style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvan=
c@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-=
devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"=
display:none"> Gerrit-Attention: Heiko Hund &lt;heiko@ist=2Eeigentlich=2Ene=
t&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &l=
t;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit=
-Comment-Date: Mon, 07 Dec 2026 17:00:53 +0000 </div>
<div style=3D"display=
:none"> Gerrit-HasComments: No </div>
<div style=3D"display:none"> Gerrit-H=
as-Labels: Yes </div>

</body></html>
--tAPVhLqWyoU=--


--===============1405831933002430814==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1405831933002430814==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1405831933002430814==--

