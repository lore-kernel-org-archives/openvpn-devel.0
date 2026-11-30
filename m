Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8284E606A31C
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 13:46:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=GqvonSLD;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=X3TjefP+;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=XurGGhKS;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Af/Ay8CL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SQTGlEXW0GChCLI+4G8NFNI2vOi4EWbJXQzaztXDcws=; b=GqvonSLDRITWo7HgoeeOyaAAAf
	BEWNJ7ooCiLtxHIWPAC9pEZO1nvCsgF2uTveX1SUHt6fQDojUzCxc+5+EeyC7r0qSDhow5P6eLdf2
	IYWjtUZNJF8AYKzjX3I2mGkCIFbVknFX1fMFYFBcuKJWzt82aPYAALeCtZ4TCzZVzWqA=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xY1hy-000000003qk-0wbm;
	Mon, 30 Nov 2026 13:46:18 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xY1hw-000000003qZ-2lFX
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 13:46:16 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Ddkr6QSNW3d4z1defIPEuZEbBfywzUFHZvkw2MEVhI4=; b=X3TjefP+LAuK63UpWRCF2KP7sN
 c6zaUmIy+3d2d5XZxgpYiW8PUgAUaMk+tmwMGx/aeodyBg3Vv1xL+YX+t56MVhPWSFf+VH7/u0tqL
 jbk4GXmH44dkJC1ZircxaNAHH6OSH2/f81n0ZrfbUbtXHTMFy93K3X53ymszNDVHPgGw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Ddkr6QSNW3d4z1defIPEuZEbBfywzUFHZvkw2MEVhI4=; b=XurGGhKS++0fBpNrp1DiES4RYr
 RupT7dYYdJtXCR7eHnsHdZcrgsP+f3rq5gjH609B+Xhf3H19BKvYIAkex2QC9YYhKx/IxJTWkzMw8
 l94qBoMtFF2TE9AaSr5J4DpeJATP1zvFyVQubuwDFulU175om3EgQeGMqTnCSRfc+ltc=;
Received: from mail-wm1-f47.google.com ([209.85.128.47])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xY1hl-000000004Xz-417i for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 13:46:08 +0000
Received: by mail-wm1-f47.google.com with SMTP id
 5b1f17b1804b1-4a35a60499eso80532135e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 05:46:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796046359; x=1796651159; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Ddkr6QSNW3d4z1defIPEuZEbBfywzUFHZvkw2MEVhI4=;
 b=Af/Ay8CLyaK5ms98dW/WGDs3F5oK39UsaVGZAWALeZ4RZbmi+FRkP2npURSzxF4GJO
 qOyryJ9ocyBBOSTbEsmF3ZMstNMGKShfgzAsheXC5eldwYIoQkrO816RDLa35iRa3C8x
 HWatpkDhBe0AHALntOz7ECMB3eCC/6sprfrntbJOvKcV/jAIs5UQcyJ/FSGkHxLF4d8Y
 oPWKAkfAcv6DKQwh0vXFNuvNpSaY1IgC2AIN9EfXT5hpuuZUc9zY8PmBlwzG8esaDAYr
 5eQAYpMK9L3eJMoonGiFPFY4pWi9kPEkbqzaKaqs0sNW3btz6h3JavfHdj8PXw+Cu57r
 uBDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796046359; x=1796651159;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=Ddkr6QSNW3d4z1defIPEuZEbBfywzUFHZvkw2MEVhI4=;
 b=g8WhcD1/h6N0USEt3fEUaWRDUZfbOMey3af+tPPXrVUUO8rD0iFAkHeiCXWj80kWYP
 GvnZJ5sJ/scX+iK4DbgLYPy8SKsjk4JuJVFHVdKBmEnTqe7H+rOaONbVUUbc1IE3U/zi
 GBki/8tLFxt+KY3FRC0JqA0WizIi+Pcnl8zYO8tbgUg7svoP9aka7/BGSDOkDkNvmDtj
 /ytjxhnMCSjQWjeODRfmF3vUzRf5fcy48/BnTOpk+YnyNh8P0Qv/N33+N1a2nCQMYWax
 gcCuupceEAqiK0kvXDcYikeqiwyVwif5nbvrsIlPJUh9H9JohVtFtZNBTzWd5eBW0ukq
 nHKw==
X-Forwarded-Encrypted: i=1;
 AL+hErFON7Q+xpfGpKNkNpWrI2rAloVOsY3Rz+Ti6uowI/LdIu187w+yporErrLMrTBz8JGIjzmxSBKep8FBhka5@lists.sourceforge.net
X-Gm-Message-State: APuU4Z8VpK0Z4EztmNTsTU9kckHRf1mySpxVJViYgYG0E/abi4zL13/u
 i3Qup1RVk/VuXWODhl0rtH0HlRkr94p0MK3T44yaXT2j5BfjnUHmZ0IsUc7cREo9Ww6YkhZZku7
 XzQ7NS1Eobf5yiz/sMHUMAlf1G0Smivip9gngDj9Ha/LNyRDCKtlIwKFYjRWvz0IoExt6
X-Gm-Gg: AZFdTZcZ1CuVMrM/+BIXEFx0mgsF+0MR6uTpXJzTsCywwyMFr8+h75EgvnjAY2RykGm
 7L2j7x/gLFuxPWR2oB1zx68jRGqZQZqdOS4Q+ch8pt3PavphBJLZQm8lWih+upetPc4hux36Re7
 p9ZR21dv+qhQivK/14izeBpivVchj76wCN1wUjbtm1EiQ3DTAHQBlGsm67stTzk0cyrbCw9Rgva
 4Ndep6hpP3tx3WwMX+MAdeWxLRcJjSlVmlQZKorIM0W9D0fOE8kNTvqAUjYqXdvhXWme6qJ1UxV
 jzPIFnn6ESkBnkJRM/ve2CEYcJPi3kuDp21bynmXPm0UkqJlR8myml5Q1IpiF0lbXb/OaGd3wPO
 +W1/sOZgtNamLW331BZEYHUmHDRZMngZvzYulQw69n4nFVB0mJEPvGvsVgtmGrW086rJBi3t6o0
 xY9xqtpohVxY2NmRMOOL3R9Ow6qyS+ReaCViJ4xDjXwnEpxz2zs5VPSmYLO5L96cmi43ErASXjn
 Y/LX5liVeJTTItXse4YU2Slgi1RQhovDR/u8Im1BoBNedEimwB7zx1nYuIIlTFYln0cmBN43LVw
 lzITmjo37NW00aI0riZcBzwdmBJTAOZTXL4k5FA4bEdCSEwcmVGQgboDAUcryu7DNBh37C8JWUD
 lRTHNWPkFyzEoHp7WSiMgfPA5TOWY0sdWAm6pppJ1bkvKuH08jqhvV8EX/5TDIw7CaGggGJdZYR
 4E+KXRq2jfHYJOc4o=
X-Received: by 2002:a05:600c:b8a:b0:4bb:7007:4a5a with SMTP id
 5b1f17b1804b1-4bb88817772mr691690325e9.23.1796046359192; 
 Mon, 30 Nov 2026 05:45:59 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb906cdcc1sm591872915e9.2.2026.11.30.05.45.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 05:45:58 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 13:45:57 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Ia7a1b164810c9304c72d1fe2ae66b2fa9a5ade2d
X-Gerrit-Change-Number: 2371
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2371?usp=email>
X-Gerrit-Commit: 7e67d8075f38350f928a8d9772adcbd9326db2fd
X-Gerrit-Comment-Date: Mon, 30 Nov 2026 13:45:57 +0000
In-Reply-To: <gerrit.1795978080000.Ia7a1b164810c9304c72d1fe2ae66b2fa9a5ade2d@gerrit.openvpn.net>
References: <gerrit.1795978080000.Ia7a1b164810c9304c72d1fe2ae66b2fa9a5ade2d@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk1OTc4MDgwMDAwLklhN2ExYjE2NDgxMGM5MzA0YzcyZDFmZTJhZTY2YjJmYTlhNWFkZTJkQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <4ab8d09cec1369c09b87778d5eefd19af5b46422-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xY1hl-000000004Xz-417i
Subject: [Openvpn-devel] [M] Change in openvpn[master]: options: share the
 plain --dns server lookup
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
Content-Type: multipart/mixed; boundary="===============1038900032381715598=="
X-Spam-Status: No, score=-2.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1038900032381715598==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="p3yaqfyaGHU="; charset=UTF-8

--p3yaqfyaGHU=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E=


Frank Lichtenheld has posted comments on this change by R=C4=83zvan Cojoc=
aru=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2371?usp=3Demail )

Cha=
nge subject: options: share the plain --dns server lookup
=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1: Code-Review+2
=


-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2371?usp=3D=
email
To unsubscribe, or for help writing mail filters, visit https://gerri=
t=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-=
Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ia7a1b164810c9304c=
72d1fe2ae66b2fa9a5ade2d
Gerrit-Change-Number: 2371
Gerrit-PatchSet: 1
Gerri=
t-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: Arne=
 Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <f=
rank@lichtenheld=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esou=
rceforge=2Enet>
Gerrit-Attention: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eo=
rg>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comm=
ent-Date: Mon, 30 Nov 2026 13:45:57 +0000
Gerrit-HasComments: No
Gerrit-Has=
-Labels: Yes

--p3yaqfyaGHU=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E </p>
<p>Frank L=
ichtenheld has posted comments on this change by R=C4=83zvan Cojocaru=2E</p=
><p>Patch set 1:<span style=3D"border-radius: 3px; display: inline-block; m=
argin: 0 2px; padding: 4px;background-color: #d4ffd4;">Code-Review +2</span=
></p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2371?usp=3Dem=
ail">View Change</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p=
>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2371?=
usp=3Demail">change 2371</a>=2E To unsubscribe, or for help writing mail fi=
lters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail=
">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMe=
ssage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/V=
iewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/2371?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change=
"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment <=
/div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div styl=
e=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none=
"> Gerrit-Change-Id: Ia7a1b164810c9304c72d1fe2ae66b2fa9a5ade2d </div>
<div =
style=3D"display:none"> Gerrit-Change-Number: 2371 </div>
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
"display:none"> Gerrit-Comment-Date: Mon, 30 Nov 2026 13:45:57 +0000 </div>=

<div style=3D"display:none"> Gerrit-HasComments: No </div>
<div style=3D"d=
isplay:none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--p3yaqfyaGHU=--


--===============1038900032381715598==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1038900032381715598==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1038900032381715598==--

