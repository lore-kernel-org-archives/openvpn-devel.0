Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E7E060A260E
	for <openvpn-devel@archiver.kernel.org>; Mon, 14 Dec 2026 16:42:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=aqcHQlhW;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=EUG6n8eh;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Ej/n40Hb;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=TutWnzx9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2MeTbvvI3B5KJniW7TE2rdO481uVo8ILo1dnicb4D1Q=; b=aqcHQlhWF7URmcTy1XoI78Phb/
	UQyGvsuQB8exkMr3kaIjtQmxxmnjiKQ8UCKGzZ2COHce+B0v857ISkbwbUHAyYhGkxiDE62tBWpUQ
	58eJWDAvYqBk9F+exn2pQA/la/2Teq724hM66bHtzAFOWDTEc9veP22BhL1tSmXSm750=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xd984-0000000011X-08ge;
	Mon, 14 Dec 2026 16:42:24 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xd982-0000000011R-36bS
 for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 16:42:22 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=CNrYhJzeCh2QI4jCWWpCvQhtG5lOpjcpyhexMst2qHQ=; b=EUG6n8ehKIzIzgrukBZsgcE3ez
 ioywSVUOIehrUWkGI0dGGFBUvFvXpoNSDNuKb6RrU3pJmHybG+XzbQ0mNwlOm/0zvG7kbxUaEArp+
 6i267/8f2Blhxubx2SMVx6AyZDJflCQ0bfLUBNID8gz/khIDs7mynNTM1c7OLOarjVTE=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=CNrYhJzeCh2QI4jCWWpCvQhtG5lOpjcpyhexMst2qHQ=; b=Ej/n40Hb/xWPW9JlfaEo+VkUFb
 2qGf6uMoZq3LhS5+RV2JOvlsm6OBhXqt2g4MspdAtKoAh3KBzbsiceyoKTvWq9Y3g1pUm4B9XDxXh
 I6Trdp6IH7bP7sn+DLEld3zZcEP7zTvAefGiEU7LWYqw1V674N0tWgHREHK9Nwiq8guQ=;
Received: from mail-wm1-f53.google.com ([209.85.128.53])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xd981-000000002ez-0jCv for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 16:42:22 +0000
Received: by mail-wm1-f53.google.com with SMTP id
 5b1f17b1804b1-4bd86ee2b3cso6430025e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 14 Dec 2026 08:42:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797266535; x=1797871335; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=CNrYhJzeCh2QI4jCWWpCvQhtG5lOpjcpyhexMst2qHQ=;
 b=TutWnzx9OsYlypi6Nsk8D3vUT26Xwkhr9s5uG12KbyYJ0DR5+KYfZdlpw2ap00sCxr
 y6A2s1dmIsl/ijjAOrxTm6rO3OGGfrxK1HTKQwvRYNYYaTY67ibeAZ/a0Gdg1HgZmNwe
 9zezYXWcFW0wvMLPWQX3lb5Qx2gKu0NV3YNgOlgE0xsT7Uo1KNnSRof4XuL5JcoDKM/S
 Nn4hb+TjHM+rtFcFTDL/+DYXteeKgb3NBodEclIGTCCNdw1Xk8wNUw7Uu1NNABz/+jh3
 iMO5I89/yxfM3ikrKwppG7NK8KYz5ndZdDISEWmuaSFMDP9joe/LmSeQFh0djWwoA//W
 lugA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797266535; x=1797871335;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=CNrYhJzeCh2QI4jCWWpCvQhtG5lOpjcpyhexMst2qHQ=;
 b=HZqshHsRJCV+MNKwq1txziVaFTW1YCTk7kJmiP0V7zBpmudKeGPjMN3WRuFGw1hg/K
 z019m6NCXp/okZcQ2wzDf5cbjuO3j9prMOv4XdiPTCEQR4Ggzp+n/B4yuAT9PMhpYzy5
 FSE+k9DDMr6k6Yq+zQJbf5gQRNjJhuk1PpLJ1yNlqoplHp9GTjv9Op1tfx44e41/UkrP
 qJso6Txt/nHnEqUzgYaydZwDmQIJvfaeFEnXIONEyqJH0KkmXx1ulPaFTd22uPCeHqAm
 gfgxR00hjDBB37sWX2oWtiBEi2Rj+2c1bPGDiYxCKion3nXHLR3BDCIZXrGqPLgBAoWy
 oEdg==
X-Forwarded-Encrypted: i=1;
 AL+hErFMntbK1p2yx61DNVwG4CeAMZLBSn3CK7Nqr/AM6PFlrxnSrDOVho0NbS5YALr9jIvA+OqeqGqKAXhawTI9@lists.sourceforge.net
X-Gm-Message-State: APuU4Z+0gookvGGMEmwNsj6AfI/lSV/w5gqtP6AYilQvBjx1LtMYd3Wd
 uMFkCCw+W8/1RPlwgV4FtRjf8Jmkzk06PptoFzMpGB04jz+CIe0s36gyr6k5R4b7+PBvIKobY3G
 b7I2AxS2tdutC1ECrqACPkr+YgDOhOHpo/GYzndrOHYeuvOnIJs2Rg8fyh9pXzVX64Fp9
X-Gm-Gg: AZFdTZfnRFyVcY4/3Mj1JWA60FC6O0L6gTFtfziqwr6wh6CKHQzMJoeLloMhcF6xnBo
 aH8fwUaY2qnNyZkckowDIkGHZN60TucAk/ImM2Edmtrdu5qXAC6y0xmfJ6Zzb7Ki1qfIwMbk0Zo
 gX44cUqLmuX6Z5SLCofdII3Eu4Nhu/8hEJ95EkoT8X1jvdXYrS/Y+9C6mu8/XTjC3BXDzz5WRDi
 c8NhbEjAdEdBx1L08iHD6D0JJxEz1DJ5Q7qseSxtv5ViQgtRCFfBnaky1eYNA0IChD0E3izxcUY
 LcbfvYyBzIkPuvATSs50Kv0aNldg/lRwWxiToCEO43BHx31eRcBcVvKqNOd1U6A2Xrj5RdD3e3u
 rdGgKJ5J2USuVyeK3/QAM52qWHcrL+FikTwbejiKiCOSKCqyDq33ix9RbGGgGhRg6haBR56Dsj9
 3raEWf74Xb9lRs5zQypZnA9SlVQqzx8x+WELJEXc+iRNdTi7fgHdqH+cg2uS2U+axrIpt8FGyqY
 YpFgx0op8c51LjijfHMfAB5oARmZoClx0ihn2e28AGrup1rzvC5wJQFojm6+7hBcjHo+IlMPcsR
 cbnOc0KfOHVRWJv8HxlKqlD3LFaguuz+yT2pn2/+4/7ThSeLgn4I1FJtb172a8r1fmtdjgMl7rY
 T5/pzP4e6TUHRoxSn/xaBggoyNyEWQPlKANFhtMcb7ggXehYs7mHCX9t1+7X3GtFjjMzEeiJdzV
 E1LDWN6a2Tu2bKFNN5fyP0wL2pp8swEj19SDfG+w==
X-Received: by 2002:a05:600c:e548:20b0:4bc:39f8:eae4 with SMTP id
 5b1f17b1804b1-4bc39f8ebdbmr69332315e9.30.1797266534471; 
 Mon, 14 Dec 2026 08:42:14 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd897297ccsm12939175e9.7.2026.12.14.08.42.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 08:42:14 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 14 Dec 2026 16:42:12 +0000
To: Nexory <NexoryOSS@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Ie0f44579359d735c9a903185024f1cfb1e976dcf
X-Gerrit-Change-Number: 2408
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2408?usp=email>
X-Gerrit-Commit: 197c8fcb83c42bed05437eb0ace1f2dd89a844b5
X-Gerrit-Comment-Date: Mon, 14 Dec 2026 16:42:12 +0000
In-Reply-To: <gerrit.1796340891000.Ie0f44579359d735c9a903185024f1cfb1e976dcf@gerrit.openvpn.net>
References: <gerrit.1796340891000.Ie0f44579359d735c9a903185024f1cfb1e976dcf@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MzQwODkxMDAwLkllMGY0NDU3OTM1OWQ3MzVjOWE5MDMxODUwMjRmMWNmYjFlOTc2ZGNmQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <dbd9cd1607422cafc9617bd85e31224b5cfdb03d-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xd981-000000002ez-0jCv
Subject: [Openvpn-devel] [S] Change in openvpn[master]: ssl_ncp: match
 IV_CIPHERS and IV_COMP_STUBv2 only at the start of a line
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
Reply-To: frank@lichtenheld.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, NexoryOSS@gmail.com
Cc: "Frank Lichtenheld \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============0641905132071765317=="
X-Spam-Status: No, score=-4.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0641905132071765317==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="njC+2F1qTFo="; charset=UTF-8

--njC+2F1qTFo=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Nexory=2E

Frank Lichte=
nheld has posted comments on this change by Nexory=2E ( https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/2408?usp=3Demail )

Change subject: ssl_ncp: match =
IV_CIPHERS and IV_COMP_STUBv2 only at the start of a line
=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 2: Build-Request+=
1


-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2408?usp=
=3Demail
To unsubscribe, or for help writing mail filters, visit https://ge=
rrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerr=
it-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ie0f44579359d73=
5c9a903185024f1cfb1e976dcf
Gerrit-Change-Number: 2408
Gerrit-PatchSet: 2
Ge=
rrit-Owner: Nexory <NexoryOSS@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <a=
rne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <frank@lichte=
nheld=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2E=
net>
Gerrit-Attention: Nexory <NexoryOSS@gmail=2Ecom>
Gerrit-Attention: Arn=
e Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Mon, 14 Dec 202=
6 16:42:12 +0000
Gerrit-HasComments: No
Gerrit-Has-Labels: Yes

--njC+2F1qTFo=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Nexory=2E </p>
<p>Frank Lichtenheld has=
 posted comments on this change by Nexory=2E</p><p>Patch set 2:<span style=
=3D"border-radius: 3px; display: inline-block; margin: 0 2px; padding: 4px;=
background-color: #d4ffd4;">Build-Request +1</span></p><p><a href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/2408?usp=3Demail">View Change</a></p><=
ul style=3D"list-style: none; padding: 0;"></ul><p>To view, visit <a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2408?usp=3Demail">change 240=
8</a>=2E To unsubscribe, or for help writing mail filters, visit <a href=3D=
"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><d=
iv itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope i=
temprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itempr=
op=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2408?usp=3Dem=
ail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div s=
tyle=3D"display:none"> Gerrit-MessageType: comment </div>
<div style=3D"dis=
play:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Ger=
rit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: Ie=
0f44579359d735c9a903185024f1cfb1e976dcf </div>
<div style=3D"display:none">=
 Gerrit-Change-Number: 2408 </div>
<div style=3D"display:none"> Gerrit-Patc=
hSet: 2 </div>
<div style=3D"display:none"> Gerrit-Owner: Nexory &lt;Nexory=
OSS@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Ar=
ne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:=
none"> Gerrit-Reviewer: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; <=
/div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-dev=
el@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit=
-Attention: Nexory &lt;NexoryOSS@gmail=2Ecom&gt; </div>
<div style=3D"displ=
ay:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt;=
 </div>
<div style=3D"display:none"> Gerrit-Comment-Date: Mon, 14 Dec 2026 =
16:42:12 +0000 </div>
<div style=3D"display:none"> Gerrit-HasComments: No <=
/div>
<div style=3D"display:none"> Gerrit-Has-Labels: Yes </div>

</body></=
html>
--njC+2F1qTFo=--


--===============0641905132071765317==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0641905132071765317==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0641905132071765317==--

