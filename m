Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4CA3606A686
	for <openvpn-devel@archiver.kernel.org>; Fri,  4 Dec 2026 13:56:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=h+nKaXDY;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Ein2Rv+A;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=E3fA3VY8;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=dBIeUHbJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=piHWJulruA1HS2/TMN67ets7IYNOeSSi8b9MT5BT5Jo=; b=h+nKaXDYHl2qY5OB1pNUp2x7x7
	tLzdkcTyKSYAJcWcmnjxaToUn+Baa1/PvnZ/zS8FcIYgwLMH5cW5iikbfJPchq6okVBhhD/aTqqlm
	CGSGhQkWBSHCKcOQDpKJAi5NWsTBsKjD40Irgr0AXQeQSUYilS6yvX4NC6D27X7dS7O8=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZTm2-000000000Xz-22j6;
	Fri, 04 Dec 2026 13:56:30 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xZTm0-000000000Xq-2YjS
 for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 13:56:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=yeZc79WQlRAbF8NeBbJWL0f9giul5ejxPFnqH9qMOA0=; b=Ein2Rv+A/8cvhIqZFoR2x6GE3o
 /jL6ay5vcDfE0B1M11HUY9Fp/YQBwQmpzIr1nSc5WIH7ypQsnEQLgTwJeLiCKT8juZLoRhNWdjU0k
 x1hvRPjI41oBk2yzrkAdvq/Cyd5zbksKidaYUCPjrpGgMAWFtSMQFf9DDhJLDLUH0KdE=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=yeZc79WQlRAbF8NeBbJWL0f9giul5ejxPFnqH9qMOA0=; b=E3fA3VY8xUkoarMQgv3invFAWP
 buargUwKf/RtXygqcsVxgV/XjDOdhUYGb7umNduRCVlsWE7TsIm1DTcmxHySJgnGO83jWq2xDSjN0
 WTeMs7u4O0ltxVqC6SJe3Rh5G+nE+NyAa+awCdiW6TbkhmxnNCy6HVptQbCRlyKMjetw=;
Received: from mail-wm1-f50.google.com ([209.85.128.50])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZTly-000000002rn-3UiR for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 13:56:28 +0000
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-4bba5e17728so6681665e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 04 Dec 2026 05:56:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796392580; x=1796997380; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=yeZc79WQlRAbF8NeBbJWL0f9giul5ejxPFnqH9qMOA0=;
 b=dBIeUHbJAaj4+Y2s5pNl/Nj7cLCxV3lICJlALWlRdP/BUfaQFoAXzu84WaJKcgfx29
 Xd+ytPshltBesbqbEiZ4/S3pvNcIUuHmH4x5UOP2686T8jSVygqlUCUgH57xIPFIJT6l
 LEk2aixuh8pJFIxiyi+iXzM4EGmDFFDZ/Fx2Jo9LzEpAPDPPvPMa6l2Tde29fQHxS8LL
 zYjuFQYEJrRYU+oH4ikOx6WtYkgMWi1+tVeJtc+stOfjkouhP+dtdqAbypkzRT2yVic8
 7/zhZK2zIDCYd9qAZFi0+JMEbA6gWM7yWcP5Wo5jX6lSLW/Tu2wivT+aedmbzquV0m38
 GboQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796392580; x=1796997380;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=yeZc79WQlRAbF8NeBbJWL0f9giul5ejxPFnqH9qMOA0=;
 b=mnXPczPiC1xJf72SEFhHXNCffsTdckPuXXHrBwXgWIo211mq/FkFVVn06uZ9Govx4l
 gXtMD/kf6Bo4lwe3AAEOozSeBA+QCKDB5+IK8mZqwrWGw0YRhxa9y85dCuXfYsF5Dbdf
 VdMcdyGLwtDDuCqfnP/loQmf9ot8+CQzmfnMmpoI+zqMawg/ZyNWpJCxqCQRCkeQbrPx
 hj60Nw1eiyflrkVuq09Or0qmTkjSzuCvdenqQxAQrV1R8xZBparyV7psRatbFGNt52yg
 l+ZjX1kVzHuFUmErSWxkhSIHKLrDkpr+RA30BHbiQtAfuZjxqNS+7siqxsUU1/NNGTw9
 JOpw==
X-Forwarded-Encrypted: i=1;
 AL+hErHStGOqlxNeFu0gSf1Q4erBavwv3LS3TbF8VnCoTy6SOC1EdFH8lUHMjXxXNY6fdgNXc0I1E9WGQRrmjFlN@lists.sourceforge.net
X-Gm-Message-State: APuU4Z94Qaw+CpUEgEuxc5OQ+DIG3xjSVzoqjqL43wwvXYEnEl77PC68
 +aHjNproJJPnePFp5fJBAus/K8CkRwA4HJOUMOZO0BsCas9P1IuSJPFf5SXUD4lD3Q4oK7tuVEY
 RgR/JRIj/6+lyS6YjtMPrrxuALXBss3G+G97JyBFxhUcLnkv+rbGmrMQn0xNat/CxqxyODNTF1Q
 geT5lFRA==
X-Gm-Gg: AZFdTZdzMxyE/2ZyxCjvS2KktqV+1Ma1CFLw/h+FTif52pcj1K18hzyxM3jppHniLaJ
 Gl8TaPu72BjLqN8Z1HifREMVR2sfcpP30BiWutGhgh+2uIiNTrSDoT48F5FT1cA/GzTKWK4qZlN
 7rwmy2/F/97OH6WmN/B1BlsTsMONFBjVn63kuNCUcngbHXBJHjuPAghe2DduMpXAWmNDeI2Sj0Y
 PVrFopKqOU/2idMwR4MGDe/1XnsI9JBdMZPCT5KZeKDd0d3SWpi5MH3dxJhmCYm5Iue4vG4ED03
 TbLM4Mnqep6bczIBo9OPiilkpq19aipV9//yrVDHF0MxBZavy1FdMCIjtL1q3YoeY6Sj1raPWU2
 NFsOZ3NJ+27ytyH5rY2qqu3tSp5T/2raCEIcvn+cieoi0phNLhpbK6u3UrKYgajSA3UN8sfxB+f
 7Nkohs08nnWpC2SL8q92Ro0J9ny5Mwgl6VDCviNsyRaU47BxBbsxCngeHO0imNLzMiJkWChlWKW
 rHtjwbzHqvMW/ezAJKf2hLdBOe1rwoo1ov5rQPCDPKqiJu+MmzY7OzlJQEBpK6tGHTkU8ocfWSv
 0J7NJKceHkVCvRw7Py6SRzEsAacfU/rCbe05g9EHHJokrtLvcIszoueXb1LQXXRiDGnQzXXsB8V
 STIzkK0RKyKHhV8IHDStdiwrVvFpeUuclcivjR6YVHHOJqs4hWVTAUbYWlwi3HYuBCQIeokWgLJ
 89DeLFxmhH3POaZcq1V24jN8UVQmpWIZiusrc=
X-Received: by 2002:a05:600c:828e:b0:4bb:d8f0:2088 with SMTP id
 5b1f17b1804b1-4bbeb6fd2c9mr38116685e9.4.1796392580054; 
 Fri, 04 Dec 2026 05:56:20 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d17435e021sm5236962f8f.50.2026.12.04.05.56.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 05:56:19 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 4 Dec 2026 13:56:18 +0000
To: Aravind O R <aravindor@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 5
X-Gerrit-Change-Id: I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2
X-Gerrit-Change-Number: 2213
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2213?usp=email>
X-Gerrit-Commit: 3335c4043ec484bfb80908799045afde7b3bc80d
X-Gerrit-Comment-Date: Fri, 4 Dec 2026 13:56:18 +0000
In-Reply-To: <gerrit.1794933726000.I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2@gerrit.openvpn.net>
References: <gerrit.1794933726000.I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk0OTMzNzI2MDAwLkk4ZmUyY2JlYWRkZTNiYWQyMTg1YzRjZWU4MjRlZDJmZTMwN2UyOWUyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <7d69085e2dd6adbda6d9a6c65919d83269c2e20d-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xZTly-000000002rn-3UiR
Subject: [Openvpn-devel] [M] Change in openvpn[master]: configure: add
 compiler and linker hardening flags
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
Reply-To: frank@lichtenheld.com, aravindor@gmail.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Frank Lichtenheld \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============3335564786123813880=="
X-Spam-Status: No, score=-2.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3335564786123813880==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="s5SErs553qM="; charset=UTF-8

--s5SErs553qM=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Aravind O R, Arne Schwabe=2E

Frank L=
ichtenheld has posted comments on this change by Aravind O R=2E ( https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/2213?usp=3Demail )

Change subject: confi=
gure: add compiler and linker hardening flags
=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 5: Code-Review+2


-- 
To vie=
w, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2213?usp=3Demail
To uns=
ubscribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=
=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: op=
envpn
Gerrit-Branch: master
Gerrit-Change-Id: I8fe2cbeadde3bad2185c4cee824e=
d2fe307e29e2
Gerrit-Change-Number: 2213
Gerrit-PatchSet: 5
Gerrit-Owner: Ar=
avind O R <aravindor@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openv=
pn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <frank@lichtenheld=2Ec=
om>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerr=
it-Attention: Aravind O R <aravindor@gmail=2Ecom>
Gerrit-Attention: Arne Sc=
hwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Fri, 04 Dec 2026 13=
:56:18 +0000
Gerrit-HasComments: No
Gerrit-Has-Labels: Yes

--s5SErs553qM=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Aravind O R, Arne Schwabe=2E </p>
<p>Frank Lichtenhel=
d has posted comments on this change by Aravind O R=2E</p><p>Patch set 5:<s=
pan style=3D"border-radius: 3px; display: inline-block; margin: 0 2px; padd=
ing: 4px;background-color: #d4ffd4;">Code-Review +2</span></p><p><a href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2213?usp=3Demail">View Change</=
a></p><ul style=3D"list-style: none; padding: 0;"></ul><p>To view, visit <a=
 href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2213?usp=3Demail">chang=
e 2213</a>=2E To unsubscribe, or for help writing mail filters, visit <a hr=
ef=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E<=
/p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemsc=
ope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link i=
temprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2213?usp=
=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<=
div style=3D"display:none"> Gerrit-MessageType: comment </div>
<div style=
=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:non=
e"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change=
-Id: I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2 </div>
<div style=3D"display=
:none"> Gerrit-Change-Number: 2213 </div>
<div style=3D"display:none"> Gerr=
it-PatchSet: 5 </div>
<div style=3D"display:none"> Gerrit-Owner: Aravind O =
R &lt;aravindor@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-=
Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Frank Lichtenheld &lt;frank@lichtenheld=
=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt=
;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:n=
one"> Gerrit-Attention: Aravind O R &lt;aravindor@gmail=2Ecom&gt; </div>
<d=
iv style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@=
rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: =
Fri, 04 Dec 2026 13:56:18 +0000 </div>
<div style=3D"display:none"> Gerrit-=
HasComments: No </div>
<div style=3D"display:none"> Gerrit-Has-Labels: Yes =
</div>

</body></html>
--s5SErs553qM=--


--===============3335564786123813880==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3335564786123813880==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3335564786123813880==--

