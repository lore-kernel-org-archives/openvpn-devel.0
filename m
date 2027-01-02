Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 875D8606A31F
	for <openvpn-devel@archiver.kernel.org>; Sat,  2 Jan 2027 15:46:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=cdKZynf0;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=OZAWHtvq;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=V/FLxAD6;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=cF7opn3s
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NCHO8ATOFrPCv2/VW8LdV8+jqKtN9YweSSMR0JEm0dw=; b=cdKZynf0R3q1efD0pZp0/1g7wz
	zMyRs/1TRp+c0C9ymbvQT8gdipxQB4tWQGU98Tfv35PDpnwwyDHYNUpMkFwv4HZLMInt7SBGsHcuU
	89Qc4kXk6n/+l8CvfOR2rVS/5+ccBpCbCaY3wKrQnf3ezDXoABIcJRPcjvn67SGoujgs=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xk1J4-000000005Cu-0TKY;
	Sat, 02 Jan 2027 15:46:10 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xk1J3-000000005Co-1h9z
 for openvpn-devel@lists.sourceforge.net;
 Sat, 02 Jan 2027 15:46:09 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=kvWO6IHF621frgSY1/kEAvdf7o6e0X9HOhg8T1rxzi8=; b=OZAWHtvqsgLG1Jp2xE5VaAYENi
 5hYsiNb69FRAM9BohJ1Ehjm2FRG9PKP1TMIcNK2G/R5rKH7N0M7o2UgPrtpqJthhW/WgYGOuB4Av2
 bOTl1ENi3H51wTJOfwVT0tkQc7UZ5JPgatMGwPqNfX5HZePi43nJgr1mzTrLYjq8BG3U=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=kvWO6IHF621frgSY1/kEAvdf7o6e0X9HOhg8T1rxzi8=; b=V/FLxAD6E85YspnmnZ6FkezhWg
 Q53QG0b5cDctw5CpneUcKqY1u+t5PIt1F22hS9ZFr00sHhGwZwBynXXODlpa55rw6/DRQeils3qcQ
 jhixaHluMrEKKcSY/9lhVMpMjCERImL/jJeEiBkeAGBmljJ30lAbgBnWrWreSN+8lhuk=;
Received: from mail-wm1-f52.google.com ([209.85.128.52])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xk1J2-000000001MG-2NZM for openvpn-devel@lists.sourceforge.net;
 Sat, 02 Jan 2027 15:46:09 +0000
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bdb38d83adso67357665e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Sat, 02 Jan 2027 07:46:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798904762; x=1799509562; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=kvWO6IHF621frgSY1/kEAvdf7o6e0X9HOhg8T1rxzi8=;
 b=cF7opn3shjHX8xp50gd92ueWHWVI0apG8P/De9VVMtvGtbPtV1AlRe8bF2P0D2Py8M
 z+5NbpEB2eweCujO8YEHyxbV5qFhw3VZO6WzteR2rwAmuds0kn1EwD1/nETFOva00gQj
 fIpM/zfv1GQItvnanF5+yiDL6CfOQKFgWz5oih6M8sfkBUhefGxz1klDANXBUOMZuRMg
 kpdpTTpJnOdekJ7lwnJIaQWOpYxBnYMx/G5frsx56cISC/mmhQlMDIqDrApFv5ASj7OX
 mqoQ/0DFxTT34WGiAhzUVOmPkjzm3RDP5xTkzrTt9XV7P1xLUp6jRXeWcXeS09qzycxq
 8HLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798904762; x=1799509562;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=kvWO6IHF621frgSY1/kEAvdf7o6e0X9HOhg8T1rxzi8=;
 b=EC13zEqfSebaqhjIsDvyGWS9R9xBBlPjYiL3eNESmlQ7lPCrdkLrntc5U2b6iw3/27
 NBqKjmcwngllF9YWGnH+TsKsByqMTdUKqwOMzK911Ymcgld1IRO9W+Idm+z0kfF+ju+l
 iSkCanFg01zVDMtDSB7HweOpfZkFnYpWeAoX1C5LNVrIdiw77wN/HzymJTKJbBTEC39L
 0/Ooo9rmD4fL4xtXZYG/Rw6t7BaGDlUjZ+nOIwA/rtU+4rpUwXvUlkK5jISrOG9LeAn6
 dcy48ZFclYm/YUtuq0eW+y5zXbvnZTHf5vRkci4JwoSXWVXpK8x5/wl0qrDjpOdJQd6u
 PI/w==
X-Gm-Message-State: AB4q+uEFT8inniJ6hqBnkZVGpTTYrY8o012zBrXLgQ2x3wxlwzyxLCYO
 AgSFp2ilyCCvyi2McZqyZwkUfcmg2fBoHQU88cLhFp/Zf+LF05B+lG+Wo6IAXPDgFAJHd+ZsqAG
 4EjOTdBaJL74rqbWBfBIJhvtV8944y5W90jFkrqR3VuVT7K93NBGApRT/m2LnCAnYJh1UKkVp0u
 o01uULDQ==
X-Gm-Gg: AZFdTZccOSJpZT1RZHuDkJR4gkVRDC02o1F20G34vRdszL6j+vhtA/xSgG0hFPBO122
 0hYqnSevfGf9ZUymPWhccDRijRXAFIuY2K3Ad5X4SngFgxhLXMg4OouM2QC5x1KvHRjWiIaXJk3
 6awjlLJdf/emjBwT1v41bIkuEU+opuQ5u4X1QNPDdETVSskVWsyTQ1YgSCpq//rt+JkORs7wb2A
 OPITHOqW6fBgDKr9qrNWFvvvUao0cuKAxYU/bIdSto3Cif9NOtaZ0IQWTRF8HVZLQqm8rd/TFmf
 ujWL9E67SZboiIEmLlJxzTwELiGMoVxhjnD+zpTWRc5/OdRwYcRDQo1zw60KZCQ1IOWUryf7zAV
 c2LUa4ecG0W+xQcSZBNsXQwwFX5hY7TbslQL+aP+A2nQ4Zi9odYqlFf8D6qxJF8l8I1No240Sfe
 +Isfe6o7MKPvc//jQWoRVcMJEdJ7QLiiLxDdBBLpP3oR+TVRLQXdU9NLTnFMHEeZYdtVy2oRGyc
 wIkJUVxgVFLxG2aQlz4e7SUJl3ftR7mOBA+2fxSsnjUeyyGAcWMGkqeaJNzs8RPsSyShas2d3YZ
 OSPOq0SV32AfQcCljqcH3T45yEO9gPssm/gy/ckASN122YAzkzWKxwT0Tpquzmogws1Gl3HffVb
 nxLdyChfTwNoZldl+yvBQURTiBpHh33rSHtaM3GsLcrVEElV4UeBUuLudLnO3H/0poBhpdXbV/g
 Yd/xOm9xUgCEOvF5jET3zuoqkppVBImQND+aU2
X-Received: by 2002:a05:600d:82e4:b0:4bd:a1a5:ec5e with SMTP id
 5b1f17b1804b1-4bdcf8de21cmr559895425e9.29.1798904761686; 
 Sat, 02 Jan 2027 07:46:01 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb101d0a1sm1104262105e9.5.2027.01.02.07.46.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 07:46:00 -0800 (PST)
X-Google-Original-From: "Fabio Carletti (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sat, 2 Jan 2027 15:46:00 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 5
X-Gerrit-Change-Id: I71c881694bceb118e43ac1722e4455f3dabac2ca
X-Gerrit-Change-Number: 2466
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2466?usp=email>
X-Gerrit-Commit: af42a05e43b8f575ff7c7fa1b899cc8d66441f20
X-Gerrit-Comment-Date: Sat, 2 Jan 2027 15:46:00 +0000
In-Reply-To: <gerrit.1797971852000.I71c881694bceb118e43ac1722e4455f3dabac2ca@gerrit.openvpn.net>
References: <gerrit.1797971852000.I71c881694bceb118e43ac1722e4455f3dabac2ca@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3OTcxODUyMDAwLkk3MWM4ODE2OTRiY2ViMTE4ZTQzYWMxNzIyZTQ0NTVmM2RhYmFjMmNhQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <262fc0b12818ed9350378817238dab99cc2b0fa3-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xk1J2-000000001MG-2NZM
Subject: [Openvpn-devel] [L] Change in openvpn[master]: Add variables for
 the tls parameters to environment
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Fabio Carletti \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: arne-openvpn@rfc2549.org, openvpn-devel@lists.sourceforge.net
Cc: "Fabio Carletti \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============3818247169104851632=="
X-Spam-Status: No, score=-4.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3818247169104851632==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="aKGYzKaF1WM="; charset=UTF-8

--aKGYzKaF1WM=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Fabio Carletti has p=
osted comments on this change by Arne Schwabe=2E ( https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2466?usp=3Demail )

Change subject: Add variables for th=
e tls parameters to environment
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E


Patch Set 5:

(1 comment)

Patchset:

PS5: 
I tested p=
atch set 5 on Ubuntu 26=2E04=2E1 (x86_64, OpenSSL 3=2E5=2E5)=2E The unit
te=
st passes, and a client-connect script on a server gets the right values
fo=
r X25519MLKEM768, x25519 and TLS 1=2E2 clients=2E

I found one problem in p=
oint-to-point mode: tls_group can keep the value of
the previous peer=2E I =
kept the server running and connected two clients, one
after the other=2E T=
he second one used TLS 1=2E2 with a DHE cipher, so there is
no group=2E Thi=
s is what the --ipchange script of the server saw:

    tls_version=3DTLSv1=
=2E3 tls_group=3DX25519MLKEM768
    tls_version=3DTLSv1=2E2 tls_group=3DX25=
519MLKEM768

So a script would log the second connection as post-quantum=2E=
 It is a rare
case, but this is what the variable is meant to show=2E

expo=
rt_tls_session_parameters() skips setenv_str() if the value is NULL, so
the=
 old value stays=2E setenv_str() deletes the variable if the value is NULL,=

so removing the three "if" checks is enough=2E With that change, tls_group=
 is
not set for the second connection=2E

A small idea for the man page: it=
 could say that tls_group is not always
set, and when the variables are ava=
ilable=2E In this test --up and --route-up
ran before the TLS handshake, so=
 only --ipchange had them=2E

AI disclosure: Claude (Anthropic) found this,=
 wrote the test script and
drafted this comment=2E I ran the tests on my ow=
n machine=2E



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn=
/+/2466?usp=3Demail
To unsubscribe, or for help writing mail filters, visit=
 https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: c=
omment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I71c=
881694bceb118e43ac1722e4455f3dabac2ca
Gerrit-Change-Number: 2466
Gerrit-Pat=
chSet: 5
Gerrit-Owner: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC:=
 Fabio Carletti
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=
=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-=
Comment-Date: Sat, 02 Jan 2027 15:46:00 +0000
Gerrit-HasComments: Yes
Gerri=
t-Has-Labels: No

--aKGYzKaF1WM=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Fabio Carletti has posted com=
ments on this change by Arne Schwabe=2E</p><p><a href=3D"https://gerrit=2Eo=
penvpn=2Enet/c/openvpn/+/2466?usp=3Demail">View Change</a></p><p>1 comment:=
</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; pad=
ding: 0;"><p>Patchset:</p><ul style=3D"list-style: none; padding: 0;"><li s=
tyle=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><=
a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2466?tab=3Dcomments&am=
p;usp=3Demail">Patch Set #5:</a> </p><p class=3D"blocks" style=3D"white-spa=
ce: pre-wrap; word-wrap: break-word;">I tested patch set 5 on Ubuntu 26=2E0=
4=2E1 (x86_64, OpenSSL 3=2E5=2E5)=2E The unit<br>test passes, and a client-=
connect script on a server gets the right values<br>for X25519MLKEM768, x25=
519 and TLS 1=2E2 clients=2E</p><p class=3D"blocks" style=3D"white-space: p=
re-wrap; word-wrap: break-word;">I found one problem in point-to-point mode=
: tls_group can keep the value of<br>the previous peer=2E I kept the server=
 running and connected two clients, one<br>after the other=2E The second on=
e used TLS 1=2E2 with a DHE cipher, so there is<br>no group=2E This is what=
 the --ipchange script of the server saw:</p><pre class=3D"blocks" style=3D=
"font-family: monospace,monospace; white-space: pre-wrap;">    tls_version=
=3DTLSv1=2E3 tls_group=3DX25519MLKEM768<br>    tls_version=3DTLSv1=2E2 tls_=
group=3DX25519MLKEM768</pre><p class=3D"blocks" style=3D"white-space: pre-w=
rap; word-wrap: break-word;">So a script would log the second connection as=
 post-quantum=2E It is a rare<br>case, but this is what the variable is mea=
nt to show=2E</p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-w=
rap: break-word;">export_tls_session_parameters() skips setenv_str() if the=
 value is NULL, so<br>the old value stays=2E setenv_str() deletes the varia=
ble if the value is NULL,<br>so removing the three &quot;if&quot; checks is=
 enough=2E With that change, tls_group is<br>not set for the second connect=
ion=2E</p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: br=
eak-word;">A small idea for the man page: it could say that tls_group is no=
t always<br>set, and when the variables are available=2E In this test --up =
and --route-up<br>ran before the TLS handshake, so only --ipchange had them=
=2E</p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break=
-word;">AI disclosure: Claude (Anthropic) found this, wrote the test script=
 and<br>drafted this comment=2E I ran the tests on my own machine=2E</p></l=
i></ul></li></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Ene=
t/c/openvpn/+/2466?usp=3Demail">change 2466</a>=2E To unsubscribe, or for h=
elp writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/s=
ettings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://s=
chema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"ht=
tp://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2466?usp=3Demail"/><meta itemprop=3D"name" con=
tent=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Mes=
sageType: comment </div>
<div style=3D"display:none"> Gerrit-Project: openv=
pn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div st=
yle=3D"display:none"> Gerrit-Change-Id: I71c881694bceb118e43ac1722e4455f3da=
bac2ca </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2466 </div=
>
<div style=3D"display:none"> Gerrit-PatchSet: 5 </div>
<div style=3D"disp=
lay:none"> Gerrit-Owner: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </=
div>
<div style=3D"display:none"> Gerrit-CC: Fabio Carletti </div>
<div sty=
le=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esou=
rceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Ar=
ne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:=
none"> Gerrit-Comment-Date: Sat, 02 Jan 2027 15:46:00 +0000 </div>
<div sty=
le=3D"display:none"> Gerrit-HasComments: Yes </div>
<div style=3D"display:n=
one"> Gerrit-Has-Labels: No </div>

</body></html>
--aKGYzKaF1WM=--


--===============3818247169104851632==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3818247169104851632==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3818247169104851632==--

