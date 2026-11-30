Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D821A606A32D
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 09:04:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=AFivLJm5;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Tv6lox5G;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=AzLbLvaL;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=g3vDUNdY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=htZ+UmaK8/2eR7OztnDqRz0kJUpVuGYWtc3/4k+f91w=; b=AFivLJm5b9z3kwFk3J4z16gcjP
	hyJfvdLZjwkwuh55G5YYE8ixsdRtYXBGl2q9wgayVBMfza/0wRuEZIwcXLQ36PD2HwzQqNqcXhAtQ
	jTOJn2hP0vdUqaseRni/6ro7KYvtbVtn6F91iycHAQACf9NiH7p+Hw2F7FlvYOLRacU4=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xXxJ6-000000000L6-0zGk;
	Mon, 30 Nov 2026 09:04:20 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xXxJ4-000000000L0-12gw
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 09:04:18 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=iaWQ7v4tGuFbjYJUmNxO7IXXJe4XlVdvdaxtmLJHlU8=; b=Tv6lox5G01bAcuT6aewnMsZQ/W
 vGCulp0mVuzV2nXxsrsy43rJzF7BTMFVLxjFct5YouwN7rHDLIlJJGF6Bav7kVdkEt3qDgkyGk6mD
 AtM5VdD8dWfl2sKAgQo89sSghCfaZJwGKtWoIPciSDUmdwCdcmQdD0hE9+QBo3RqG2kU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=iaWQ7v4tGuFbjYJUmNxO7IXXJe4XlVdvdaxtmLJHlU8=; b=AzLbLvaL9NDdB6D6BBgz2dMD9w
 yj0777/0wf0xE5lo6HLgJI+RNJ+Zkjhw6qtFE/2FS2ZUWHrpEUQWMWf9AU8WT1FC8HhX7K6r+5h7E
 Y669SDvLL9sFy3zVQnUSmOy7ADchDCKghB8UHu4JMfqA/ubfhF63Ic/LSzgrRf2YwkM8=;
Received: from mail-wm1-f45.google.com ([209.85.128.45])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xXxJ2-000000005pd-0v4I for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 09:04:17 +0000
Received: by mail-wm1-f45.google.com with SMTP id
 5b1f17b1804b1-4bb70074ab2so107198075e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 01:04:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796029450; x=1796634250; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=iaWQ7v4tGuFbjYJUmNxO7IXXJe4XlVdvdaxtmLJHlU8=;
 b=g3vDUNdYPBII1ZHZwSygn8snHV5zA3JkQxl5A/vvkMmXZnRcu20lx0r1bk/Jr1r98u
 AdGVKyrxd3X0uSzh21QWiFwlECpXD3V0HaDESpVh3HbPccD4jDriYFZpH7capmnmpqSl
 sCS2VcohJhNYYvUBUMBQmjmyobU7R8RHSI7X8+9sRg5DI+TpHZEkXhb56q67VLFpBXWf
 nkCpk9euhzpzFrgnSFkGugrAIZVRfgbmGq4ANh1aWzVS9b1Ka++NhaLpKkeTHcQLONP9
 3LOJwQOeHa4nloae6vhu6pMLTTSyknqru2SVPuQmRtzrHUGfuqTZ2pa6UfAIR8YsrQC+
 J51A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796029450; x=1796634250;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=iaWQ7v4tGuFbjYJUmNxO7IXXJe4XlVdvdaxtmLJHlU8=;
 b=i48sYrBjmh2wfzNcu4WnHcPwvJctKHjrnsKOPmi5fXpucjXX7XS0wOoEvr5wnTSX6z
 uc6pPonRW0BiLIlf4R4+8mCkBltUc554q4aUFs/8Mi8NfQIKviCGDeIsm53FpJPDtMo1
 +tR5BF5kPLHGBR0sit/ivvY3M9ylqQi7+Pmx1NyR29Jzal0qCDOB7+6HHCPMnumIITdQ
 J6frwTlTwHSWtbDSvRWYGIqaVD1otHDoLGBqCA/jLhIrUjnRDNdcmhSALq0nDK8ie8uv
 oCAqGCxh/85ZiZ7df+g9O77VyXm9bkqHZF+5SV78hvrhkhhvML4vfTK0+Wsl/f9umVUz
 6NYA==
X-Forwarded-Encrypted: i=1;
 AL+hErGs1Vh3mjMt2WCQtM1DKSiKua1lCr+QcnMj3qBjbOOt5vRQvBQXmiKh9OGn3rj9urxEF52l9vXqguJDnC1Q@lists.sourceforge.net
X-Gm-Message-State: APuU4Z96Wm+v6C6xpv/r4cdZt2D0vzlfCHobcztHfOf4LlQXxScbYpW5
 HrfXPsV0W128SMyygSSkz+5idUodepRwnywu1560CN1hIoZ1XD1dNUiXY+Z1EpbomvWqioor7tg
 hHt5InY5nQ0O43QoONxIYJM0IwVKedS5d6UhwHe90nsSp5WYPkc03wr9ZjwqIK1jCbLhW
X-Gm-Gg: AZFdTZeQww/Pb4Riyr8gpBz5wE5p12EllNhiz3hJVvCtnn/QtOBSY0JaRWo+QjtQPyL
 /GvDhXo+4spQqx+VggCJOR60C/+r+YKpBC6UU8yxekO99dnTj09bFBR1J00QYx+2G52q4AebsNX
 dPN2OzUi1YkdmgoS4A44jd8UCThddjcqqfZsqDKIZ+Tpy2mRW7oyd4S7GfLCQ4NAF1oxpTK5Iu8
 KB3Jsg6sPGermJOMU9yNSDg4RzUQc5lAqfGOkp81hnj/jc2NYEsrTIr01Oigh8AQE1aOdoi4ozd
 to4Nvz9cMnp4tov8j4t23P80PNN3b7HkDU6ZVm2/2Wh5YYYQDivg9V2F4Vol2kCtzwIFGBHDzoU
 EhhE/CLwdYJ81cneJAXYEVg+ghYuhvJOxQh8yYnzW6yoxjzCqCZaLfHEmWTuPhj5k9BCHxPVYWG
 Fj911DPMtRaz4FjMxkbW4StNoApFOQvJ5UFOwtVf5+xoVDUCkURt6qXkss8gtCp9bYpV+MEB2De
 mSkFVEhFLqgKF+UpEXVEXAOXHGLvPCrP93fb08tjvbujAPoHoQK6hdOV9N/oflZf0Sj8Hlt704S
 4GD1BCU4GrEc7zTupRm1ydyl8JLt9zBvGMblZvfPkWoAcfofvzT3xDN8eNnt8DF/uVPrK6Dqkop
 U9snJ6LRScDsM1jZg83ajuraXURWrj+hzuZFoh9jtiSg9RdnDYLscQmJBNzxgmbi2DhfZUJ1nut
 rWNjsXPRa/nER2VjfhGmE71pUDrVztTFrlOH1D
X-Received: by 2002:a05:600c:840d:b0:4bb:6814:738c with SMTP id
 5b1f17b1804b1-4bb88820cedmr682159885e9.22.1796029449468; 
 Mon, 30 Nov 2026 01:04:09 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb90660cb4sm899165605e9.2.2026.11.30.01.04.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 01:04:09 -0800 (PST)
X-Google-Original-From: "Ralf Lici (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 09:04:05 +0000
To: Gianmarco De Gregori <gianmarco@mandelbit.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 6
X-Gerrit-Change-Id: I0051effe7f0636e30557d9ce92c50c458002f9e6
X-Gerrit-Change-Number: 1981
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1981?usp=email>
X-Gerrit-Commit: 3903a3627c5e0f3a929ffc83b4cff414c093973e
X-Gerrit-Comment-Date: Mon, 30 Nov 2026 09:04:05 +0000
In-Reply-To: <gerrit.1791286452000.I0051effe7f0636e30557d9ce92c50c458002f9e6@gerrit.openvpn.net>
References: <gerrit.1791286452000.I0051effe7f0636e30557d9ce92c50c458002f9e6@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzkxMjg2NDUyMDAwLkkwMDUxZWZmZTdmMDYzNmUzMDU1N2Q5Y2U5MmM1MGM0NTgwMDJmOWU2QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <67233741a08febdd4f40126e7ceae5ab02af557a-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xXxJ2-000000005pd-0v4I
Subject: [Openvpn-devel] [XL] Change in openvpn[master]: dco: detect local
 kernel capabilities through netlink policies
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
Reply-To: ralf@mandelbit.com, arne-openvpn@rfc2549.org, gianmarco@mandelbit.com,
 openvpn-devel@lists.sourceforge.net, antonio@mandelbit.com
Cc: "Ralf Lici \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============5941220786623398587=="
X-Spam-Status: No, score=-2.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5941220786623398587==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="KCUVmEmZw9w="; charset=UTF-8

--KCUVmEmZw9w=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Antonio Quartulli, Arne Schwabe, Gian=
marco De Gregori=2E

Ralf Lici has posted comments on this change by Gianma=
rco De Gregori=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1981?usp=3De=
mail )

Change subject: dco: detect local kernel capabilities through netli=
nk policies
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


=
Patch Set 6: Code-Review+2


-- 
To view, visit https://gerrit=2Eopenvpn=2E=
net/c/openvpn/+/1981?usp=3Demail
To unsubscribe, or for help writing mail f=
ilters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-M=
essageType: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Ch=
ange-Id: I0051effe7f0636e30557d9ce92c50c458002f9e6
Gerrit-Change-Number: 19=
81
Gerrit-PatchSet: 6
Gerrit-Owner: Gianmarco De Gregori <gianmarco@mandelb=
it=2Ecom>
Gerrit-Reviewer: Antonio Quartulli <antonio@mandelbit=2Ecom>
Gerr=
it-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Ral=
f Lici <ralf@mandelbit=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=
=2Esourceforge=2Enet>
Gerrit-Attention: Antonio Quartulli <antonio@mandelbi=
t=2Ecom>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit=
-Attention: Gianmarco De Gregori <gianmarco@mandelbit=2Ecom>
Gerrit-Comment=
-Date: Mon, 30 Nov 2026 09:04:05 +0000
Gerrit-HasComments: No
Gerrit-Has-La=
bels: Yes

--KCUVmEmZw9w=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Antonio Quartulli, Arne Schwabe, Gianmarco De Gregori=
=2E </p>
<p>Ralf Lici has posted comments on this change by Gianmarco De Gr=
egori=2E</p><p>Patch set 6:<span style=3D"border-radius: 3px; display: inli=
ne-block; margin: 0 2px; padding: 4px;background-color: #d4ffd4;">Code-Revi=
ew +2</span></p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/19=
81?usp=3Demail">View Change</a></p><ul style=3D"list-style: none; padding: =
0;"></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/open=
vpn/+/1981?usp=3Demail">change 1981</a>=2E To unsubscribe, or for help writ=
ing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?=
usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2E=
org/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://sch=
ema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/1981?usp=3Demail"/><meta itemprop=3D"name" content=3D"=
View Change"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType=
: comment </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div=
>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"d=
isplay:none"> Gerrit-Change-Id: I0051effe7f0636e30557d9ce92c50c458002f9e6 <=
/div>
<div style=3D"display:none"> Gerrit-Change-Number: 1981 </div>
<div s=
tyle=3D"display:none"> Gerrit-PatchSet: 6 </div>
<div style=3D"display:none=
"> Gerrit-Owner: Gianmarco De Gregori &lt;gianmarco@mandelbit=2Ecom&gt; </d=
iv>
<div style=3D"display:none"> Gerrit-Reviewer: Antonio Quartulli &lt;ant=
onio@mandelbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewe=
r: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"dis=
play:none"> Gerrit-Reviewer: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
=
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lis=
ts=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Atten=
tion: Antonio Quartulli &lt;antonio@mandelbit=2Ecom&gt; </div>
<div style=
=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Gianmarco =
De Gregori &lt;gianmarco@mandelbit=2Ecom&gt; </div>
<div style=3D"display:n=
one"> Gerrit-Comment-Date: Mon, 30 Nov 2026 09:04:05 +0000 </div>
<div styl=
e=3D"display:none"> Gerrit-HasComments: No </div>
<div style=3D"display:non=
e"> Gerrit-Has-Labels: Yes </div>

</body></html>
--KCUVmEmZw9w=--


--===============5941220786623398587==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5941220786623398587==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5941220786623398587==--

