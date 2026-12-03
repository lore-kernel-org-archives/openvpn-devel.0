Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D18D9606A322
	for <openvpn-devel@archiver.kernel.org>; Thu,  3 Dec 2026 14:32:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=hdVOT/h4;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=aMF7EmP/;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=MtmxCdz4;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=TgbqUNVM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QhqtIZSkU0w1WnR60VZLawOBobnUpGdMu2RwxgLL07Y=; b=hdVOT/h4HH/8LtWoWGJpFXmINP
	8k0LM6L5bq7I38kQRT410sPjAGsVgEAayN+lCfYWYyCmtBDE/xREII3e0sD+teBohn5CUkyyf4Agu
	/KjYUIYCgwNHx5uI6Ies5facgahcQnrPdRb0r3LzIy9/OjSYPwFx1UW8QPVHE5FyrdQM=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZ7r8-000000003SI-4ByQ;
	Thu, 03 Dec 2026 14:32:19 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xZ7r7-000000003S4-1Nfh
 for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 14:32:17 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=K9wC/KZaDjHHkUS1JXckWgxjBxQubdsRsp8Ov/D2gtY=; b=aMF7EmP/VXcNcnAJEHbq/RCrOh
 IsJ+Z11gclzZmhQN7aRZmB3WbCZP/uLHtbzJmM1WfNXItfxNCS51WXsUCIsy3Qcf9d0pXSaydOafP
 viEg3NG+0EquIHk4c9MIcfoEk6Hs1DCU+yFYPaqKqlYZmZRKoc8Isic3xvnnxwTLev7k=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=K9wC/KZaDjHHkUS1JXckWgxjBxQubdsRsp8Ov/D2gtY=; b=MtmxCdz4892CzWiFdQoTlI71Lc
 ovVSii8vOieo2y5DmGkgCG2VJc7kIm2SnyBE0CMassw50SUYtgdu893ifBiUMWAjhsnY5hZ8IYwE6
 cgsS06zoijuyc0NlCR5Qb1YtFUO41Hg+E4OSFqsaKSm4sZcB/VG14myL0D9E/VX31plc=;
Received: from mail-wm1-f44.google.com ([209.85.128.44])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZ7r4-000000003aH-3YmM for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 14:32:16 +0000
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4bba5e17728so76329435e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 03 Dec 2026 06:32:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796308328; x=1796913128; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=K9wC/KZaDjHHkUS1JXckWgxjBxQubdsRsp8Ov/D2gtY=;
 b=TgbqUNVMOx7UPdLl0s1P/WPS1Js63NEaaGbPahMbycipBlSa4wDCTGDkjjqWno/9oC
 dP4Jo2Rvqfc5O3foAFKUYAUQbAj9evvynRrqjpKO5D9YW8VkkJveNFuePWbG+a1twXWm
 WUC8p/oaGhrx3ME1+4mWeVhQ6am9z7+iAmwFv/7GiGqXLiIhBD6ypZsZ+MJ0aE0EVBVV
 89FEnCUfMzDvuCTvxWVFvifNHnq4yIDjnMyL4Am29gHdvJ9eiu75OGmZAO3HDtJbVHzn
 xUEGZnOvwaI9CQ+yvkoXr3e5dQutvj2wDOsOovqXngNEdY6iTxxGa8yppnW4EZLAvvsJ
 G++w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796308328; x=1796913128;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=K9wC/KZaDjHHkUS1JXckWgxjBxQubdsRsp8Ov/D2gtY=;
 b=ZrO376w5pybRJ2u0ffke426TjvG7UhX6QGW/Z9nvlBvheOlaMHAWoaSqweTkNXU7/H
 236OGHT45Y6yYVzlXyyHKUWpXolM+79OAaaG/FK15lAbOesDeoYVAC3Vu9+hASaFTWJD
 g48i5OFANgJbtdshKwpxzFspJp95H93/fOZjKcY7P+8dYmxX2vPcqVkQZPbCDhqPJz9B
 ayw6XXZQhM83/SR0MXGmn8Alzv06U9CHoxvZQQuqEooPRErK4HjoJ8jRqePSzYx9kjFb
 +otxmM/+fYrililK/cWfl4AxfsGiQ2rRaJ4FUdtCahZ7El4Lf/8hpl/Heikw47NWOsGM
 aWpA==
X-Gm-Message-State: APuU4Z9tPaFTAe5XzT7vbIiEFKn2VpCC0ZUXaMU/wOkbsn0p9RMBga3b
 A/2zgGxCDNnks14DhJtlqyxzAWPrzd+tRAdtI6FuRuLYlSYYdJyhdGDCGwcfruuRMvzMUxLhth0
 Ddt7sE20j6tL2EEngV0dNJDluH6gPB7e3Y00SrBxZmWpeYrU5y8cO0NajSjLG30E8cktHVfSj54
 +V05CWQQ==
X-Gm-Gg: AZFdTZcHey8HJoE3RJDUliYm2HgnP3wxxdK+3SmEWB9h5jsMfKIZ0mTdxX0GaZmxfeo
 oraIMXXqJZcThd/CtAsRHWxRUe1ZwxZnDVAXSGzRBMyJdCeSkYTY1drlD2Jm9YvcCvKqcFwxG+J
 dr9QTh6EUsC1UxdJpNDYOZdFETQWBKZZPiQUmsRmiFd3qMBX5Q5GRGitTiUrFhfW8niEZlBhl1F
 XSq3tt7b0qD8thnRR7zDAE8Ly4KDc7ITBmKJNB8dbMFXezBhV0wcUsTcs6A2qY7LXncCk+cNmpj
 3f+rohQHl6sxSz5M6pB9xT0e0WyJ7/khg3nMhtJ7Xumj69RAQkR77YbmtEZ05s+hkfmhZ/k8xg1
 Uwha1ypohUn0ad5yPPmY8JCvZ32KnxNawz/oPRnVSJrFqWoqXca6P+2GPyk19MszpbIvsv1ksCS
 fIpwQMok8TByImxnil8JlPTq3FWoTvxfY2Enb7dbbdjP4eA7q+vKdlTuu1UFxid7N+DzY2Wa2TT
 66C679kiDvNPD6qJbqayztmEgQcuuIA8DKUnf42FB0Pb7UJMnCNWn3OOzY4hRFUqck1f713ZY2W
 GLnMXiVgSPqb8CEd97w5o83mT2DM2Q4zkKelOotAqvVENlpU7YF7URT7XIP+ZkktXhvWCrwdR50
 Gx14ObpueFSGXP6u2Aso2x27iOsICF8anCPAgPMNwYyTHt0DWHIR0BPWYRcblRwKsRcMoV00L/s
 hbL8SvGG7t2BEMuhrMwWW6duT59NqlsZZABHo=
X-Received: by 2002:a05:600c:3e0e:b0:4bb:6a5a:783d with SMTP id
 5b1f17b1804b1-4bb88929c63mr782427175e9.18.1796308328112; 
 Thu, 03 Dec 2026 06:32:08 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe00792c9sm82826355e9.3.2026.12.03.06.32.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 06:32:07 -0800 (PST)
X-Google-Original-From: "Arne Schwabe (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 3 Dec 2026 14:32:06 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Idadbfdfc4c1190aa8e6133fc81a7c97e8aee9768
X-Gerrit-Change-Number: 2404
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2404?usp=email>
X-Gerrit-Commit: 84f9a4feb9d83f55a364df99dc1c72295b69bee7
X-Gerrit-Comment-Date: Thu, 3 Dec 2026 14:32:06 +0000
In-Reply-To: <gerrit.1796306907000.Idadbfdfc4c1190aa8e6133fc81a7c97e8aee9768@gerrit.openvpn.net>
References: <gerrit.1796306907000.Idadbfdfc4c1190aa8e6133fc81a7c97e8aee9768@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MzA2OTA3MDAwLklkYWRiZmRmYzRjMTE5MGFhOGU2MTMzZmM4MWE3Yzk3ZThhZWU5NzY4QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <c60d6aa421dcd64609bf6ad9166c742b48036ef5-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xZ7r4-000000003aH-3YmM
Subject: [Openvpn-devel] [S] Change in openvpn[release/2.7]: Changes: Fix
 some typos and syntax issues in 2.7.10 description
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Arne Schwabe \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: arne-openvpn@rfc2549.org, openvpn-devel@lists.sourceforge.net,
 frank@lichtenheld.com, gert@greenie.muc.de
Cc: "Arne Schwabe \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============4999347442759184522=="
X-Spam-Status: No, score=-2.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4999347442759184522==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="AOyijg5fAXY="; charset=UTF-8

--AOyijg5fAXY=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Frank Lichtenheld=2E

Arne Schwabe ha=
s posted comments on this change by Frank Lichtenheld=2E ( https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2404?usp=3Demail )

Change subject: Changes: F=
ix some typos and syntax issues in 2=2E7=2E10 description
=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1: Code-Review+2
=


-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2404?usp=3D=
email
To unsubscribe, or for help writing mail filters, visit https://gerri=
t=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-=
Project: openvpn
Gerrit-Branch: release/2=2E7
Gerrit-Change-Id: Idadbfdfc4c=
1190aa8e6133fc81a7c97e8aee9768
Gerrit-Change-Number: 2404
Gerrit-PatchSet: =
1
Gerrit-Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer=
: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering <=
gert@greenie=2Emuc=2Ede>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Eso=
urceforge=2Enet>
Gerrit-Attention: Frank Lichtenheld <frank@lichtenheld=2Ec=
om>
Gerrit-Comment-Date: Thu, 03 Dec 2026 14:32:06 +0000
Gerrit-HasComments=
: No
Gerrit-Has-Labels: Yes

--AOyijg5fAXY=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Frank Lichtenheld=2E </p>
<p>Arne Schwabe has posted =
comments on this change by Frank Lichtenheld=2E</p><p>Patch set 1:<span sty=
le=3D"border-radius: 3px; display: inline-block; margin: 0 2px; padding: 4p=
x;background-color: #d4ffd4;">Code-Review +2</span></p><p><a href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/2404?usp=3Demail">View Change</a></p><=
ul style=3D"list-style: none; padding: 0;"></ul><p>To view, visit <a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2404?usp=3Demail">change 240=
4</a>=2E To unsubscribe, or for help writing mail filters, visit <a href=3D=
"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><d=
iv itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope i=
temprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itempr=
op=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2404?usp=3Dem=
ail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div s=
tyle=3D"display:none"> Gerrit-MessageType: comment </div>
<div style=3D"dis=
play:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Ger=
rit-Branch: release/2=2E7 </div>
<div style=3D"display:none"> Gerrit-Change=
-Id: Idadbfdfc4c1190aa8e6133fc81a7c97e8aee9768 </div>
<div style=3D"display=
:none"> Gerrit-Change-Number: 2404 </div>
<div style=3D"display:none"> Gerr=
it-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: Frank Lich=
tenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none">=
 Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<d=
iv style=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt;gert@greenie=
=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-deve=
l &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-Attention: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&=
gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: Thu, 03 Dec 20=
26 14:32:06 +0000 </div>
<div style=3D"display:none"> Gerrit-HasComments: N=
o </div>
<div style=3D"display:none"> Gerrit-Has-Labels: Yes </div>

</body=
></html>
--AOyijg5fAXY=--


--===============4999347442759184522==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4999347442759184522==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4999347442759184522==--

