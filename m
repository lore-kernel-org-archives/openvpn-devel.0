Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4595606A31A
	for <openvpn-devel@archiver.kernel.org>; Wed, 23 Dec 2026 15:47:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=EnfcnyLd;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=iag7XkaQ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=lNVniGIb;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=aXwylzXf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7BTt/rfWZHcOFa8zcwg00aRCRa7TEJP2W+x44CWeYXk=; b=EnfcnyLdSpzBinmGTi20CtB9IE
	CLQTdHJ+pH6Mf0g1ixOVJygy1+k3RovhqCOCom56QcP8bSUWnQA/4z4NifEeGZS4rpjKmccCROv4L
	nsYGHwNS574mLiV5WYijnnC5BXd+m9gcXzjuyELpCnQ16zuSJKySNV6t3Lsaq+xocCko=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xgOYZ-000000001sc-15e9;
	Wed, 23 Dec 2026 15:47:11 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xgOYX-000000001sQ-3Cyj
 for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 15:47:09 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=P7OlgSnKtgUTDUUtEVSuxvepT1v0hrIGCFUdqbE3+04=; b=iag7XkaQfKvBzjo13Fq3OYN5dN
 jvBDUx+NdOlKLjSFbIPScofv58sZkms0eOWVQhTkH+4FkSs8Lt7F5Q/3GHrsfVWoIWUInSjX3Ga7C
 Rp+Uvyx0NlSXfFHfqwwKCaLdPjHICVmATH1xf3hlUCSMSk0tFxK2wCAk057sLSa6fGg0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=P7OlgSnKtgUTDUUtEVSuxvepT1v0hrIGCFUdqbE3+04=; b=lNVniGIbpZ6VaawLNzI51Y/rTj
 KK6YXrxjJ6x/aQBH/CP7BrLI2c9+L5ssBtYCoGh/AtkdSE3VCAMa1vsdhiSe9URktIq2TasWKdX/2
 fN/k+8CkOK8KqpCWTDKBVtcOEgcujCTzwiVj6sUvT0L2nZ/I74sx0fv8RzC1Oz1y4Ip0=;
Received: from mail-wm1-f41.google.com ([209.85.128.41])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xgOYW-000000002rs-0ayk for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 15:47:09 +0000
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4bce42696e3so18684105e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 23 Dec 2026 07:47:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798040821; x=1798645621; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=P7OlgSnKtgUTDUUtEVSuxvepT1v0hrIGCFUdqbE3+04=;
 b=aXwylzXfUgU9X8I/5Egi4tSS2MtWafsGuSjX1IXRzfYE24NzvApALPizPHG1lHT0os
 CDLVsXN5D69FxC4/IjwzMr49XtkL3vobK5ceFrH2aZdRKJqWVpJsbebqfn8FC5lg58wr
 LCAdp0zG6TGdYTe1sq0muSnYe8jPdaDmsSd6OR5oRzBGs6YIroJxYoqQ+CyQytr/FgC1
 lbSmX8N1UtbhPcR+UHlch1lIsa66mQb1SsCiq6Z0Z0jDJKliJn4trst+tA6/NT8lq2eW
 rGhQVtdZWX7GvB/eoUU3jAUkJxIDxe1sbThSvyOopP2SxA3wf/RxF3rYzXb9PxabOnT8
 tOHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798040821; x=1798645621;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=P7OlgSnKtgUTDUUtEVSuxvepT1v0hrIGCFUdqbE3+04=;
 b=lPEy3LCEHBC/C/lXwTQ00PswF6kDiQjm5jw5WoBCoUoLbNPxvbM9flkeVEfGVuPBBm
 gLVbfqfcPF+d10InkN/IfdY5yxXmRPHsCI/86/Qoi3ekFoQCjAiKBrCH3hvAGGWeYldh
 xborU7O5kyuKC+G3gJn8h1ZiRBy9HrilJ7iJSI8NlEEzeyfIphuy0fN/mO21YNCZn6ro
 1CvMP9JKy7Nc56JdVgGSk8iaQHhwpdPD8avMR7xWxwmWbGnADF+t4oJ+fziuNQpZvOJM
 B0lLfNECDWJmv6oHY9Lde37nqvymBTjCXfIhZKSRX/R3x+uYjp9AYTwldPrr3yudu2yZ
 KxgA==
X-Gm-Message-State: AB4q+uF+Uc6wfsRDkBOgLI7lW6PjnTw//Vhgs8oSY79A/o2mYUTaqsp5
 fg3EWWxoJuZ6U96mwgdO+ByH78h/KCL13OD8eQBLKsR3jkzKjB+YVkDzuY+P9PSSTc2emuXssh/
 qjKr1tdD3p7UHjYmKzQiVuJacXLAXYrHgMRrcBHjtn8GfGuNB5G/zi0vMNIx5B4rkPs3nMpAyIh
 EdClwYmQ==
X-Gm-Gg: AZFdTZc53FoAJ6zaGn0xtJHPd9odSVF9cGHTUPfh8ctpI4dNXSF3WvY/Lz4ONTGZD9W
 cbBgihlTa/b4/tse5TOAsMuHRX4UoH3dYQFK/oR//AUG7k0eBo1kYkO6yKj79xX39IxJJ7NOzyE
 HQSlVbdgVaijXeEuYEiUyPFjJo3a5ph6/QrZZ7ZQ2BCKw78dm/t/ZU/1TgbtENtyWnsQXkA2ZyB
 OnLGsHbnzu2llgPFiuWGBDlPPBh2ztE6K/3LMlHIaT7RUxZ4gtpyoV7YHD+MTgu2xlXhaEMM371
 J8GPvl+FfMuIgZcT/BqZzPOnlxTyfft4aQ3HWgIGeQ+2A3puWZQFK7Ez/qdGVuQNz1EXqCs212z
 nvbHFqCsVNgUuUAVQcFE+i7BagvwuceZICsEdCPbpWAsp+1XAMYrjRMKSwgK66xVAq/YmyB0FVB
 9V3ENDcY97DXW/82P1EyhO9gEw8G5QvIKMTkXVAesR1mYCbl8Wu7csWmG8gTZl2gO0vmZ90XadU
 rwhNExWj1y0hJw+8rzZRF8O5DAtM9on58kTdbkEDpU7Pr8wn7W/4hQ7MSlOkaskN4jvO99TNaX2
 UOOb0iZylMjsPwohbdT9JQl8hKjBnHaf6fvc+vPZhxn/B76ik68IXtz1pXxM3lWwS8jlINGk2cJ
 jnPH2oai1jXm51Vt9xl00eMxaUWo0BxoMSeTgT9Dp0zjDVCfGVPjy3y2uC8b+s+pZJ97JOf5+3e
 DTSleAlYpkDbxw3pU6eSo5tUyvTp2/+VvYC8fURFk=
X-Received: by 2002:a05:600c:6287:b0:4bd:9759:e14 with SMTP id
 5b1f17b1804b1-4bdcf85c5cdmr107638255e9.4.1798040821374; 
 Wed, 23 Dec 2026 07:47:01 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eff8187493sm13746292f8f.33.2026.12.23.07.47.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 07:47:01 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 23 Dec 2026 15:47:00 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 4
X-Gerrit-Change-Id: I3d668246c908d3fac645da3ba3a69d5c612a1ea4
X-Gerrit-Change-Number: 2472
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2472?usp=email>
X-Gerrit-Commit: 6786b2dd759ca5ff073ba8d2c277df30f32df9bc
X-Gerrit-Comment-Date: Wed, 23 Dec 2026 15:47:00 +0000
In-Reply-To: <gerrit.1798034210000.I3d668246c908d3fac645da3ba3a69d5c612a1ea4@gerrit.openvpn.net>
References: <gerrit.1798034210000.I3d668246c908d3fac645da3ba3a69d5c612a1ea4@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4MDM0MjEwMDAwLkkzZDY2ODI0NmM5MDhkM2ZhYzY0NWRhM2JhM2E2OWQ1YzYxMmExZWE0QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <9497a95ffb7d430c8508e5cfe67bb807eac7ddb9-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xgOYW-000000002rs-0ayk
Subject: [Openvpn-devel] [S] Change in openvpn[master]: Fix argv_printf
 parameters to correctly use unsigned for netbits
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
 openvpn-devel@lists.sourceforge.net, gert@greenie.muc.de
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============1838235293110541546=="
X-Spam-Status: No, score=-4.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1838235293110541546==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="NON/oJSPGCg="; charset=UTF-8

--NON/oJSPGCg=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Gert Doering=2E

R=C4=
=83zvan Cojocaru has posted comments on this change by Arne Schwabe=2E ( ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2472?usp=3Demail )

Change subject=
: Fix argv_printf parameters to correctly use unsigned for netbits
=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 4: Code-=
Review+2


-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/24=
72?usp=3Demail
To unsubscribe, or for help writing mail filters, visit http=
s://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: commen=
t
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I3d668246=
c908d3fac645da3ba3a69d5c612a1ea4
Gerrit-Change-Number: 2472
Gerrit-PatchSet=
: 4
Gerrit-Owner: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer=
: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-Reviewer: R=C4=83zvan Cojoc=
aru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=
=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=
=2Eorg>
Gerrit-Attention: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-Com=
ment-Date: Wed, 23 Dec 2026 15:47:00 +0000
Gerrit-HasComments: No
Gerrit-Ha=
s-Labels: Yes

--NON/oJSPGCg=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Gert Doering=2E </p>
<p>R=C4=83zvan Coj=
ocaru has posted comments on this change by Arne Schwabe=2E</p><p>Patch set=
 4:<span style=3D"border-radius: 3px; display: inline-block; margin: 0 2px;=
 padding: 4px;background-color: #d4ffd4;">Code-Review +2</span></p><p><a hr=
ef=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2472?usp=3Demail">View Cha=
nge</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p>To view, vis=
it <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2472?usp=3Demail">=
change 2472</a>=2E To unsubscribe, or for help writing mail filters, visit =
<a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a=
>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div i=
temscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><l=
ink itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/247=
2?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></di=
v>

<div style=3D"display:none"> Gerrit-MessageType: comment </div>
<div st=
yle=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:=
none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Cha=
nge-Id: I3d668246c908d3fac645da3ba3a69d5c612a1ea4 </div>
<div style=3D"disp=
lay:none"> Gerrit-Change-Number: 2472 </div>
<div style=3D"display:none"> G=
errit-PatchSet: 4 </div>
<div style=3D"display:none"> Gerrit-Owner: Arne Sc=
hwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"=
> Gerrit-Reviewer: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div=
 style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@=
mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-de=
vel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"di=
splay:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&=
gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Gert Doering &lt;=
gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-Comm=
ent-Date: Wed, 23 Dec 2026 15:47:00 +0000 </div>
<div style=3D"display:none=
"> Gerrit-HasComments: No </div>
<div style=3D"display:none"> Gerrit-Has-La=
bels: Yes </div>

</body></html>
--NON/oJSPGCg=--


--===============1838235293110541546==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1838235293110541546==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1838235293110541546==--

