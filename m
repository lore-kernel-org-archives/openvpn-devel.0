Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84E99606A31A
	for <openvpn-devel@archiver.kernel.org>; Sun, 27 Dec 2026 17:30:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=H+aYnsat;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=ILslgVOk;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=VrDZURW9;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=O5HYEGAM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/tIH8Ugh0UCR+iA5KU0NNKPeJ+YRzBljCnqMxG78R+A=; b=H+aYnsatUHrsvrxpuGpSFFaHdd
	+PmznWVbPWMhMXggqVFMb5RcEUY8WErjUcEZKVN0xHFvziAaBNPFSKiRrQoGDAq52Y8g0aZxQdNeN
	hwqzH4LVQWV9eT7mAx7oPYTNyW7X/7KU75s/GLahITsW6Tw3KOI7VZSxyh/sP23+YbeI=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xhs4G-000000000gF-0KsO;
	Sun, 27 Dec 2026 17:30:00 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xhs4F-000000000g4-0xlA
 for openvpn-devel@lists.sourceforge.net;
 Sun, 27 Dec 2026 17:29:59 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=GS+sRIpI062ocUVYWQv6m3tdt45DDfQAIPgUEDRpVzE=; b=ILslgVOkBi6PfGwZFyVmaXbxCv
 2pHwKnsNCqcgpTI+F7pb/WknWTDbDl4jQ61RouNAxMSNFGj4Y7Q0yt1Ces0BU1xowsvXvcvQ/uCIB
 agA3nWLWz6FwCcVflaqmqBWyRza691++wcwnyPZ1jKXOxYLmSVP2PMxIRe2igdMc0b6E=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=GS+sRIpI062ocUVYWQv6m3tdt45DDfQAIPgUEDRpVzE=; b=VrDZURW9CBTK+CqPRhTHD9d7oH
 EYdMGuoraB7E/0JvQp767dAgjgmOqdUjkrJASpVsixv0jFPVcjoS2UxmCyK/2Zt0eqJXhHaCvGt4D
 YqeLBQAUSm04OyQK8jbZ8ltXaUZkP/gOtUz8+lnnKiRtZcWNSRHTs+6NG+yfPFFzhmT0=;
Received: from mail-wm1-f47.google.com ([209.85.128.47])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xhs4E-000000000H5-0Gzv for openvpn-devel@lists.sourceforge.net;
 Sun, 27 Dec 2026 17:29:59 +0000
Received: by mail-wm1-f47.google.com with SMTP id
 5b1f17b1804b1-4bf379eea15so42695e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 27 Dec 2026 09:29:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798392591; x=1798997391; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=GS+sRIpI062ocUVYWQv6m3tdt45DDfQAIPgUEDRpVzE=;
 b=O5HYEGAMiOd7/0H+AVER7IgkuUnwV8sawMlKSEoIGlBbu8dsBKOEoz2Hx59+H9kMks
 MvZQbcmTgwuMZzI+FgTavsc9GZMau54kvFl25PO3NyYtqBSMWMwKSQHFAQbdUIwh6ehJ
 JFrUj6CbZ1+a9zsTXDb8LQ1HU4bsTqdX/4EJ2z3Bgg64ySSlv/Q19/6MQTCLqg+FgnpY
 5wG2587Ky64RAu7iQ6WTjz0juq2+GMTmi1TKRDHVqpPOcR/u9rMwfHWBjnaAkH+0Y1cB
 Ts2FKeNhXmMdSO8u/XN09Kbdl8loopj+DGLrq8iFgK4EfYrTq5ZHFWnGd1Q6a0FsPO94
 2ANQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798392591; x=1798997391;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=GS+sRIpI062ocUVYWQv6m3tdt45DDfQAIPgUEDRpVzE=;
 b=0MFR41fFhbYF0/C49EBs77bDSDJEWvLd7ZQxyT59Pwg49CkQe35al2L85sEBnxLYdM
 6Xpl4Y0nGuU+/XYYTSqbR6agrVir4FF7t5+4vRlKxzISiK85lhaxg8OElSlFvfFLhFAN
 v8f2pn/YQ7tv/02ql9KlqZRCgQwDQmc0CwluG22IIpdBBIsOACWGtmuX+9f5SWjMDbxS
 uY4XLB1IE8jTN6xLyoxDaeIoW4FvTlMgRLjjzukvDJBGXEfMoo/fNE7VSINx46PcVQZz
 XM6d/OQDR0ScJfgJBqMLBBQ3jKjin7Xi68qWH9QKmQzPpUOIILnBFs56RXzqMP2kjxq4
 ARbw==
X-Forwarded-Encrypted: i=1;
 AL+hErH57MTOQhKz5oHJhJz6puzwQ2MKK8ehOdWcTGMBGHOcwmd1AT6sS70NwonFTlsPvCrPAAyKaVyHHERhu1aD@lists.sourceforge.net
X-Gm-Message-State: AB4q+uGM4vF/j2Qb2/CZ6DrOeN+fZWqeXQEg0tU26NEpxZzsCv5Ce6d/
 DoPUxYgL6izbul9Yp+w2bCBK7YJMABkfSNAJV1mYVjuuyo+uMS+sHmTUe15x5mtZdtDggQujbpQ
 CpN6wWf/ZUG9dTekVdWTPaKolFdxonVqOjQz8C/70+h5tBY8zarvqqAJOWs1Su5eRsQd0pr9kES
 Frn4IvxA==
X-Gm-Gg: AZFdTZeSJfxW2BJ3kgygZ7v74i7R1sq6FN8ub6Q1UgwXn4ccfrAYZpBQ11/yHWrXFVQ
 TqJ0BDOZdgsuSMfClvVl4W0dcq3GKz3U4/+1Wf2W4HXbXL0WRggbOd8WGolUhcjQ08HfQv7BHVw
 GXUaRwE4SXx+Zp65WHqnrDyKKnjubDZiT3detXl/tlUfIPxyuW9rCP6z3iO0+UrBe/Je/YzsY2P
 o5zdz6QcJYtgBKoXiCgcg1qOY6tQuz52HW8dgfqVxJHHSyTNbQKtciAzjsmKudHby1O4vrCN+gW
 CEZ0hrzSb/p4bVgfT1SKJgY3erUnRFMGwDJ2bEskVAZ6dLw66cWVstcYGjJLC5yYdoFAyPZPyac
 F3kwCF7ioX9WwVDRerfkVb9OKSQ9h8UW9YPwG6QHIVCqRW/QUTw20TZC99XDOlv76QNnUJicE5R
 eq0IYPcf12vXXDiEctbqBBBg6QKLHhuNEsYT+tpYeRafbT3/Scqr8OzvCbMvy75sUbJnI+F3AgG
 e2CLrTCmXi7ZRJWRVj0SQMqTZkNNmaaTSRTAB40W2iwDAMaMJrrUgMdf7jA3y9dc3rkuehByu1g
 bNYXsERgCq85kZ+laV6xS7fv/SjdThcVcYC/7+bX9oyyb7H2NoxXXHEfTmuR1JqEM5nIk2ehM98
 f+Ug0YRw5doGjJwwssPRTLTkb+JVBE2vSJkLHl+vNOUFrQ6iGKIQYww69IMq3rVsQAHK9K6DMqW
 ZCUV+nJ5jpelwcEoqXuIhglwfxt5E8sKDu+q5WI5hWFFQ4vQpCD4zrrI0/jS8=
X-Received: by 2002:a05:600c:4e86:b0:4bb:741d:ea0 with SMTP id
 5b1f17b1804b1-4bdcf8aa528mr302100275e9.17.1798392591367; 
 Sun, 27 Dec 2026 09:29:51 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb0dd40a5sm577765645e9.1.2026.12.27.09.29.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 09:29:51 -0800 (PST)
X-Google-Original-From: "Marek Zarychta (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 27 Dec 2026 17:29:50 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 5
X-Gerrit-Change-Id: I28d8c43c6c343df6778236e7285826f033f103c2
X-Gerrit-Change-Number: 2474
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2474?usp=email>
X-Gerrit-Commit: 784b1835b2f556697e6d94932f38e5e2af1266f5
X-Gerrit-Comment-Date: Sun, 27 Dec 2026 17:29:50 +0000
In-Reply-To: <gerrit.1798135342000.I28d8c43c6c343df6778236e7285826f033f103c2@gerrit.openvpn.net>
References: <gerrit.1798135342000.I28d8c43c6c343df6778236e7285826f033f103c2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4MTM1MzQyMDAwLkkyOGQ4YzQzYzZjMzQzZGY2Nzc4MjM2ZTcyODU4MjZmMDMzZjEwM2MyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <8fdb07e11fadea8ecd216095fdad5a9d13d9f984-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xhs4E-000000000H5-0Gzv
Subject: [Openvpn-devel] [S] Change in openvpn[master]: Add --ifconfig-table
 option
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Marek Zarychta \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: zarychtam@plan-b.pwste.edu.pl, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, gert@greenie.muc.de
Cc: "Marek Zarychta \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============6467241314108035047=="
X-Spam-Status: No, score=-3.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6467241314108035047==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="exxARZEntPM="; charset=UTF-8

--exxARZEntPM=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Gert Doering=2E

Marek =
Zarychta has posted comments on this change by Marek Zarychta=2E ( https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2474?usp=3Demail )

Change subject: Add =
--ifconfig-table option
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E


Patch Set 5:

(1 comment)

File doc/man-sections/vpn-network-op=
tions=2Erst:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2474/comment/c3a5a=
f52_2cb59df2?usp=3Demail :
PS4, Line 311:   FIB (0), regardless of the FIB =
OpenVPN runs in=2E
> What about such a change to lines 310-311 ? [=E2=80=A6=
]
Thank you for pointing the problem out=2E It was really a mess, so I have=
 rephrased the explanation slightly to make it as descriptive as possible=
=2E
What about this new version? Does it give a sense of how the FIB assign=
ment is carried out?



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c=
/openvpn/+/2474?usp=3Demail
To unsubscribe, or for help writing mail filter=
s, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-Messag=
eType: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-=
Id: I28d8c43c6c343df6778236e7285826f033f103c2
Gerrit-Change-Number: 2474
Ge=
rrit-PatchSet: 5
Gerrit-Owner: Marek Zarychta <zarychtam@plan-b=2Epwste=2Ee=
du=2Epl>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-=
Reviewer: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-Reviewer: Marek Zar=
ychta <zarychtam@plan-b=2Epwste=2Eedu=2Epl>
Gerrit-CC: openvpn-devel <openv=
pn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-op=
envpn@rfc2549=2Eorg>
Gerrit-Attention: Gert Doering <gert@greenie=2Emuc=2Ed=
e>
Gerrit-Comment-Date: Sun, 27 Dec 2026 17:29:50 +0000
Gerrit-HasComments:=
 Yes
Gerrit-Has-Labels: No
Comment-In-Reply-To: Gert Doering <gert@greenie=
=2Emuc=2Ede>
Comment-In-Reply-To: Marek Zarychta <zarychtam@plan-b=2Epwste=
=2Eedu=2Epl>

--exxARZEntPM=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Gert Doering=2E </p>
<p>Marek Zarychta =
has posted comments on this change by Marek Zarychta=2E</p><p><a href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2474?usp=3Demail">View Change</a><=
/p><p>1 comment:</p><ul style=3D"list-style: none; padding: 0;"><li style=
=3D"margin: 0; padding: 0;"><p>File doc/man-sections/vpn-network-options=2E=
rst:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0;=
 padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2474/comment/c3a5af52_2cb59df2?usp=3Dema=
il">Patch Set #4, Line 311:</a> <code style=3D"font-family:monospace,monosp=
ace">  FIB (0), regardless of the FIB OpenVPN runs in=2E</code></p><p><bloc=
kquote style=3D"border-left: 1px solid #aaa; margin: 10px 0; padding: 0 10p=
x;">What about such a change to lines 310-311 ? [=E2=80=A6]</blockquote></p=
><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;=
">Thank you for pointing the problem out=2E It was really a mess, so I have=
 rephrased the explanation slightly to make it as descriptive as possible=
=2E<br>What about this new version? Does it give a sense of how the FIB ass=
ignment is carried out?</p></li></ul></li></ul><p>To view, visit <a href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2474?usp=3Demail">change 2474</=
a>=2E To unsubscribe, or for help writing mail filters, visit <a href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div =
itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope item=
prop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=
=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2474?usp=3Demai=
l"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div sty=
le=3D"display:none"> Gerrit-MessageType: comment </div>
<div style=3D"displ=
ay:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerri=
t-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I28d=
8c43c6c343df6778236e7285826f033f103c2 </div>
<div style=3D"display:none"> G=
errit-Change-Number: 2474 </div>
<div style=3D"display:none"> Gerrit-PatchS=
et: 5 </div>
<div style=3D"display:none"> Gerrit-Owner: Marek Zarychta &lt;=
zarychtam@plan-b=2Epwste=2Eedu=2Epl&gt; </div>
<div style=3D"display:none">=
 Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<d=
iv style=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt;gert@greenie=
=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Marek =
Zarychta &lt;zarychtam@plan-b=2Epwste=2Eedu=2Epl&gt; </div>
<div style=3D"d=
isplay:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforg=
e=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schw=
abe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> =
Gerrit-Attention: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div =
style=3D"display:none"> Gerrit-Comment-Date: Sun, 27 Dec 2026 17:29:50 +000=
0 </div>
<div style=3D"display:none"> Gerrit-HasComments: Yes </div>
<div s=
tyle=3D"display:none"> Gerrit-Has-Labels: No </div>
<div style=3D"display:n=
one"> Comment-In-Reply-To: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </d=
iv>
<div style=3D"display:none"> Comment-In-Reply-To: Marek Zarychta &lt;za=
rychtam@plan-b=2Epwste=2Eedu=2Epl&gt; </div>

</body></html>
--exxARZEntPM=--


--===============6467241314108035047==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6467241314108035047==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6467241314108035047==--

