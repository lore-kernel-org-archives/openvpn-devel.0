Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3A3C606A32A
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 13:51:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=SpM8C/1C;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=DIXUGSZH;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=bZE+LVLa;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=hDMEAF2r
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7H6wnWKn2jIcC1PUeezkcHirweraSLoNIb2bBj9WvC0=; b=SpM8C/1CqC6yL+nocG7awJzVW2
	rZnfjhb/U71uacqqchNerCPgghQ43FhMy9YKTLD3f9oj3K98faExyQCVpBRFly6lio1aE1l+OaavK
	tekt8eQbK7YmZTAzALlxtt1sWtvGCSBdB0B1P3KcD92XFTyK0loH3enMoyU0Rfy8jMrc=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xY1mY-0000000065t-06gq;
	Mon, 30 Nov 2026 13:51:02 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xY1mW-0000000065c-0E5K
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 13:51:00 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=EU3IsIUcuX0+PDoIjCRQjozfdf1wvwBB+CrEFrMnid8=; b=DIXUGSZHWzJUg5247QHyjQ/3bc
 leRr7g/UWD6PQhDvmThNOTa/iYDJLIa5/rRKow0Hn+qY0dAkH+VhO7p/odxZ+LUDJMzfhnZiJa1aA
 K+rEQ52sbUlReQAYZlciOCManSfROodJsn8UTwHNt01Tww8nbS7b6BwPHTM0X2UG5aE0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=EU3IsIUcuX0+PDoIjCRQjozfdf1wvwBB+CrEFrMnid8=; b=bZE+LVLaVC1Wx+RCwRi63IpAZL
 qdruF3Er1L9DEUbcWaCOYO4ak14PE5cBj7mMsiHFCr3ruU4+7ea3iVBX77Lb79azxd2d4fvWu0fjV
 RXWbjFXcJKNTMbEAn1PTUshEQGPsr8a5DIbxvQGVNAQwZWBGExwUhcUIVKjK8sYsotqw=;
Received: from mail-wm1-f44.google.com ([209.85.128.44])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xY1mR-000000007Jj-48Du for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 13:50:59 +0000
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4a1fbd52ab6so72689645e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 05:50:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796046649; x=1796651449; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=EU3IsIUcuX0+PDoIjCRQjozfdf1wvwBB+CrEFrMnid8=;
 b=hDMEAF2rXKCQmZnb5FtTELaxDBScws5ig2rl/bLPhm9iJPln7vJx8fnwVqLvshK6FT
 Mlhk81koGow2nsZY4vSwd4+DRGFKOK7aYQSS00ITJobNaj8SLgXi2DL7gep2I4qMUgQJ
 cUXZxcXjRRUzsSwkx9wcxVCgQdmj64U3ZIKzYiTdXb0qB/QnEYfDkK3l0nWtvgMn+eZ7
 dhonpJNSUrtImCg3y2kV9iESsEa4EVCi8t4wXMNj5OP5bb8z0O9xYOzRd9uKiMeNSWEQ
 QzE57bjsIVymMxxkLSdi0S0gXx9Uy6aJi+Z6oBoMsRUs8CEZjo1zxapm3TUOlP6Gsiyp
 FDPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796046649; x=1796651449;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=EU3IsIUcuX0+PDoIjCRQjozfdf1wvwBB+CrEFrMnid8=;
 b=p8h25ofsor4tER0ObsPndqU7HRNvpPR2YtqdOGC3uWqc893JrXhxDxF/BApPBVdIws
 9HFjd8iS3tC+CBXrpUEyao/VeWvF4gJqqh4G558b0hkCnyc1/wcgbuTKDmFHcqs7CU61
 8Z1AO0mWuLEd/vrfT5rBsr60E9vP7/6XZ7HtvqqZbnG7zoHFqHCEribhVgWbhEQRRnlt
 5lQ4Kj/yTNiH93GZ2lgy3SKqEFjfO4thTGNpdJa7FUMJbq35qjunsdQ7hevQOQHWzVjJ
 KVkfqAIh1YmMIa2OpAvKMUMyQ8vYfx67o9TPtq9sYPdyHPSGqTxpXezo2iYy7pXr/TFs
 i5hA==
X-Forwarded-Encrypted: i=1;
 AL+hErHDxLLBVHfB4FMdxAyKZtRY6Huy7OkklAxs2W510cZDngkRb0CRfR2AGPw5em62niyDPA13Lp+jMEZ2V6xf@lists.sourceforge.net
X-Gm-Message-State: APuU4Z+1qMVor7GZ5mWoEN+ZFbEBfKPPztPjJwW03xObWlw0Bt4sfBhC
 tMcTapqYl/3/magJrnNL9Nb1xCt21ymYMAFBn0mbjsGyH3D9tJtHOZbEDdB2QYg28D+Xcnb+Q4D
 ezZVj/6XDbpfycRn66CmbBN9e1AAxLhRZy7IFuApoIx/EduHf5udbLwumh7mxBaDpdcwG
X-Gm-Gg: AZFdTZclfooJDFZ5YFgijTP6i8p+YNcHR0cyxntkal2799isEgRnoVifFTNcKgo5Lga
 FTF2JP2d1J0ZUQT2ceF39keeC/SQEEiRArpOAj1cStq/78uNfLfu15mg97Hyr0XN3QgsoCglamt
 NlQ/YSmle0skhDu+GUuuQLNDJ8tlPBwoJIZzHAHx/iHDQD7Cc8ryklliFrPco9tpKrE7cf+L6y8
 K0U0mlnyA4LCXKMGbximzKNXtpV61Od9yNY4LdZGFkNPh5/s6/FgbfPE2SN03lSJJ5qI8+R1h6W
 GQz9Xl12FSNVc7AsVQ7h4orA8jU5F3bM1g5vLZV3GyrPoORBjo6e8sn52k8J1QGGdZKWZHCK7Os
 XjZ3XIW2woHY+JiDgcIWgwCZMTF1QTfRSfZVPzqXbMkmyxfR6jHKRLs1kCmtsIaMfXVWYh7D8VY
 BTX/F5p2+J8s5tmle3jl8by9u36PYZeKQTLCBGKgwa7LclnXtELndSnlAHJOxZxwS/pzIOr+uAO
 7g5B5JCknLy61yOHo9czNi+RClYwxjJlhCnT4L/KbSEJml+uOjacwlZ6g4pjExPwSeV2u3hgFxR
 a7KuQv2gJJPRRiRoYYhS9XBNueeT+NCCj+W9LimiPNwKlE4PigOW0F50sOOkSbVCxLkB3EZsnag
 PWRFz5mNeGdyamvqSRJr2toi64sKHT9OGaa3oiHgCHq6VgjSx17OVBGE+yNRmPgOoVVPMx6YyDQ
 4RqQ9ShSN145ugh8w=
X-Received: by 2002:a05:600c:3ba9:b0:4a2:1050:aff with SMTP id
 5b1f17b1804b1-4bb8881c741mr789352655e9.6.1796046649121; 
 Mon, 30 Nov 2026 05:50:49 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb9067a0e6sm494405175e9.4.2026.11.30.05.50.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 05:50:48 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 13:50:46 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I9b0ea680539846b287d5a5b77f981437f7dc7835
X-Gerrit-Change-Number: 2374
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2374?usp=email>
X-Gerrit-Commit: 23a67a145a341b166ca75267d2157f1dee330c14
X-Gerrit-Comment-Date: Mon, 30 Nov 2026 13:50:46 +0000
In-Reply-To: <gerrit.1796040564000.I9b0ea680539846b287d5a5b77f981437f7dc7835@gerrit.openvpn.net>
References: <gerrit.1796040564000.I9b0ea680539846b287d5a5b77f981437f7dc7835@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MDQwNTY0MDAwLkk5YjBlYTY4MDUzOTg0NmIyODdkNWE1Yjc3Zjk4MTQzN2Y3ZGM3ODM1QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <859f266d7c93002b1a2e70659f413f3f8c2b0382-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xY1mR-000000007Jj-48Du
Subject: [Openvpn-devel] [S] Change in openvpn[master]: auth-pam: keep the
 text after the last match in searchandreplace()
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Frank Lichtenheld \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: frank@lichtenheld.com, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Frank Lichtenheld \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============1588910218680807928=="
X-Spam-Status: No, score=-2.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1588910218680807928==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="G8CX4xtNmiU="; charset=UTF-8

--G8CX4xtNmiU=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E=


Frank Lichtenheld has posted comments on this change by R=C4=83zvan Cojoc=
aru=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2374?usp=3Demail )

Cha=
nge subject: auth-pam: keep the text after the last match in searchandrepla=
ce()
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch =
Set 1: Code-Review+2


-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/2374?usp=3Demail
To unsubscribe, or for help writing mail filters=
, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-Message=
Type: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-I=
d: I9b0ea680539846b287d5a5b77f981437f7dc7835
Gerrit-Change-Number: 2374
Ger=
rit-PatchSet: 1
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
=
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer:=
 Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-CC: openvpn-devel <open=
vpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: R=C4=83zvan Cojocaru=
 <razvanc@mailbox=2Eorg>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc25=
49=2Eorg>
Gerrit-Comment-Date: Mon, 30 Nov 2026 13:50:46 +0000
Gerrit-HasCo=
mments: No
Gerrit-Has-Labels: Yes

--G8CX4xtNmiU=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E </p>
<p>Frank L=
ichtenheld has posted comments on this change by R=C4=83zvan Cojocaru=2E</p=
><p>Patch set 1:<span style=3D"border-radius: 3px; display: inline-block; m=
argin: 0 2px; padding: 4px;background-color: #d4ffd4;">Code-Review +2</span=
></p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2374?usp=3Dem=
ail">View Change</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p=
>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2374?=
usp=3Demail">change 2374</a>=2E To unsubscribe, or for help writing mail fi=
lters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail=
">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMe=
ssage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/V=
iewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/2374?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change=
"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment <=
/div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div styl=
e=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none=
"> Gerrit-Change-Id: I9b0ea680539846b287d5a5b77f981437f7dc7835 </div>
<div =
style=3D"display:none"> Gerrit-Change-Number: 2374 </div>
<div style=3D"dis=
play:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-O=
wner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Frank Licht=
enheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> =
Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </=
div>
<div style=3D"display:none"> Gerrit-Attention: R=C4=83zvan Cojocaru &l=
t;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Atte=
ntion: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D=
"display:none"> Gerrit-Comment-Date: Mon, 30 Nov 2026 13:50:46 +0000 </div>=

<div style=3D"display:none"> Gerrit-HasComments: No </div>
<div style=3D"d=
isplay:none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--G8CX4xtNmiU=--


--===============1588910218680807928==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1588910218680807928==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1588910218680807928==--

